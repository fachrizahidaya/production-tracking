import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:textile_tracking/helpers/service/base_service.dart';
import 'package:http/http.dart' as http;

class OrderBeam {
  final int? id;
  final String? obNo;
  final String? beamCode;
  final String? beamName;
  final String? design;
  final String? qty;
  final String? weight;
  final String? currentProcess;
  final String? status;

  OrderBeam(
      {this.id,
      this.obNo,
      this.beamCode,
      this.beamName,
      this.design,
      this.currentProcess,
      this.qty,
      this.status,
      this.weight});

  factory OrderBeam.fromJson(Map<String, dynamic> json) {
    return OrderBeam(
        id: json['id'] as int,
        obNo: json['ob_no'] ?? '',
        status: json['status'] ?? '',
        qty: json['qty']?.toString(),
        weight: json['weight']?.toString(),
        beamCode: json['beam_code'] ?? '',
        beamName: json['beam_name'] ?? '',
        design: json['design_name']?.toString(),
        currentProcess: json['current_process'] ?? '');
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ob_no': obNo,
      'status': status,
      'qty': qty,
      'weight': weight,
      'beam_code': beamCode,
      'beam_name': beamName,
      'design_name': design,
      'current_process': currentProcess
    };
  }
}

class OrderBeamService extends BaseService<OrderBeam> {
  final String baseUrl = '${dotenv.env['API_URL']}/order-beams';

  bool _isLoading = false;
  bool _hasMoreData = true;
  int _currentPage = 1;
  final int _itemsPerPage = 20;
  List<dynamic> _dataList = [];
  Map<String, dynamic> _dataView = {};

  bool get isLoading => _isLoading;
  bool get hasMoreData => _hasMoreData;
  List<dynamic> get dataList => _dataList;
  Map<String, dynamic> get dataView => _dataView;

  @override
  Future<void> fetchItems({
    bool isInitialLoad = false,
    String? searchQuery = '',
  }) async {
    if (isLoading || (!hasMoreData && !isInitialLoad)) return;

    if (isInitialLoad) {
      _currentPage = 1;
      hasMoreData = true;
      items.clear();
      notifyListeners();
    }

    isLoading = true;
    notifyListeners();

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('access_token');

      final response = await http.get(
        Uri.parse('$baseUrl?page=$_currentPage&search=$searchQuery'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        final List<dynamic> dataList = responseData['data'];

        List<OrderBeam> newItems =
            dataList.map((item) => OrderBeam.fromJson(item)).toList();

        if (newItems.length < _itemsPerPage) {
          hasMoreData = false;
        }

        final existingIds = items.map((e) => e.id).toSet();
        for (var newItem in newItems) {
          if (!existingIds.contains(newItem.id)) {
            items.add(newItem);
          }
        }

        if (newItems.isNotEmpty) {
          _currentPage++;
        } else {
          hasMoreData = false;
        }
      } else {
        throw Exception('Failed to load orders');
      }
    } catch (e) {
      throw Exception("Error fetching orders: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getDataView(id) async {
    final url = Uri.parse('$baseUrl/$id');
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = prefs.getString('access_token').toString();

    try {
      _dataView = {};
      notifyListeners();

      final response = await http.get(
        url,
        headers: {'Authorization': 'Bearer $token'},
      );

      final responseData = json.decode(response.body);
      switch (response.statusCode) {
        case 200:
          if (responseData != null) {
            _dataView = responseData as Map<String, dynamic>;
          }
          notifyListeners();
          break;
        default:
          throw responseData['message'];
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> getDataList(Map<String, dynamic> params) async {
    final url = Uri.parse(baseUrl).replace(queryParameters: params);
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String token = prefs.getString('access_token').toString();

    try {
      _dataList.clear();
      notifyListeners();

      final response = await http.get(
        url,
        headers: {'Authorization': 'Bearer $token'},
      );
      final responseData = jsonDecode(response.body);
      switch (response.statusCode) {
        case 200:
          if (responseData['data'] != null) {
            _dataList = responseData['data'];
          }
          notifyListeners();
          break;
        default:
          throw responseData['message'];
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> refetchItems() async {
    hasMoreData = true;
    await fetchItems(isInitialLoad: true);
  }

  @override
  Future<void> addItem(OrderBeam item, ValueNotifier<bool> isSubmitting) async {
    try {
      isSubmitting.value = true;

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('access_token');

      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(item.toJson()),
      );

      if (response.statusCode == 200) {
        await refetchItems();
        notifyListeners();
        final responseData = jsonDecode(response.body);
        return responseData['message'];
      } else {
        final errorData = jsonDecode(response.body);
        throw Exception(errorData['message'] ?? 'Failed to add orders');
      }
    } catch (e) {
      throw Exception('Error adding orders: $e');
    } finally {
      isSubmitting.value = false;
    }
  }

  @override
  Future<void> updateItem(
    String id,
    OrderBeam item,
    ValueNotifier<bool> isSubmitting,
  ) async {
    try {
      isSubmitting.value = true;

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('access_token');

      final response = await http.patch(
        Uri.parse('$baseUrl/$id'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(item.toJson()),
      );

      if (response.statusCode == 200) {
        await refetchItems();
        notifyListeners();
        final responseData = jsonDecode(response.body);
        return responseData['message'];
      } else {
        final errorData = jsonDecode(response.body);
        throw Exception(errorData['message'] ?? 'Failed to update order');
      }
    } catch (e) {
      throw Exception("Error updating order: $e");
    } finally {
      isSubmitting.value = false;
    }
  }

  @override
  Future<void> deleteItem(String id, ValueNotifier<bool> isSubmitting) async {
    try {
      isSubmitting.value = true;

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('access_token');

      final response = await http.delete(
        Uri.parse('$baseUrl/$id'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        await refetchItems();
        notifyListeners();
        final responseData = jsonDecode(response.body);
        return responseData['message'];
      } else {
        final errorData = jsonDecode(response.body);
        throw Exception(errorData['message'] ?? 'Failed to delete order');
      }
    } catch (e) {
      throw Exception("Error deleting order: $e");
    } finally {
      isSubmitting.value = false;
    }
  }
}
