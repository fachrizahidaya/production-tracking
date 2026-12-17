// ignore_for_file: use_build_context_synchronously

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/result/show_alert_dialog.dart';
import 'package:textile_tracking/helpers/result/show_confirmation_dialog.dart';
import 'package:textile_tracking/providers/user_provider.dart';
import 'package:textile_tracking/screens/auth/user_menu.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:textile_tracking/helpers/layout/app_layout.dart';
import 'package:textile_tracking/screens/home/home_layout.dart';
import 'package:textile_tracking/screens/home/item/menu.dart';
import 'package:textile_tracking/screens/home/options/evaluation.dart';
import 'package:textile_tracking/screens/home/options/notification.dart';
import 'package:textile_tracking/services/fcm_service.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final ValueNotifier<bool> _isLoading = ValueNotifier(false);
  String user = '';
  String name = '';
  int _reworkNotificationCount = 0;
  int _bsNotificationCount = 0;
  int _gsmNotificationCount = 0;
  bool _canViewReworkEvaluation = false;
  bool _canViewBsEvaluation = false;
  bool _canViewGsmEvaluation = false;
  bool _canViewNotifications = false;
  int _anomalyNotificationCount = 0;
  int _bsRateAnomalyCount = 0;
  int _packingGsmAnomalyCount = 0;
  int _processInputAnomalyCount = 0;
  int _stockPackingAnomalyCount = 0;
  late Future<String?> _tokenFuture;

  @override
  void initState() {
    final loggedInUser = Provider.of<UserProvider>(context, listen: false).user;
    super.initState();
    _tokenFuture = SharedPreferences.getInstance().then(
      (prefs) => prefs.getString('access_token'),
    );

    setState(() {
      user = loggedInUser?.username ?? '';
      name = loggedInUser?.name ?? '';
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initializeMenuAccess();
    });
  }

  Future<void> _initializeMenuAccess() async {
    final userMenu = UserMenu();
    await userMenu.handleLoadMenu();

    final canViewReworkEvaluation = _hasMobileMenu(
      userMenu.menus,
      'Evaluasi Rework',
    );
    final canViewBsEvaluation = _hasMobileMenu(userMenu.menus, 'Evaluasi BS');
    final canViewGsmEvaluation = _hasMobileMenu(userMenu.menus, 'Evaluasi GSM');
    final canViewNotifications = _hasMobileMenu(userMenu.menus, 'Notifikasi');

    if (!mounted) return;

    setState(() {
      _canViewReworkEvaluation = canViewReworkEvaluation;
      _canViewBsEvaluation = canViewBsEvaluation;
      _canViewGsmEvaluation = canViewGsmEvaluation;
      _canViewNotifications = canViewNotifications;
    });

    await _refreshEvaluationNotifications();
    if (_canViewNotifications) {
      await _refreshAnomalyNotifications();
    }
  }

  bool _hasMobileMenu(List<dynamic> menus, String targetName) {
    for (final menu in menus) {
      final name = menu['name']?.toString().toLowerCase();
      if (name == targetName.toLowerCase()) {
        return menu['allow_mobile'] == true;
      }

      final children = menu['children'];
      if (children is List && _hasMobileMenu(children, targetName)) {
        return true;
      }
    }

    return false;
  }

  Future<void> _fetchReworkNotificationCount() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token');
      final baseUrl = dotenv.env['API_URL_DEV'] ?? '';
      final response = await http.get(
        Uri.parse('$baseUrl/dyeing-rework-evaluations/notifications'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode != 200 || !mounted) return;

      final responseData = jsonDecode(response.body);
      final count = responseData['data']?['count'];
      setState(() {
        _reworkNotificationCount = int.tryParse(count?.toString() ?? '') ?? 0;
      });
    } catch (_) {
      // Badge tetap tersembunyi jika endpoint notifikasi tidak tersedia.
    }
  }

  Future<void> _fetchBsNotificationCount() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token');
      final baseUrl = dotenv.env['API_URL_DEV'] ?? '';
      final response = await http.get(
        Uri.parse('$baseUrl/bs-evaluations/notifications'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode != 200 || !mounted) return;

      final responseData = jsonDecode(response.body);
      final count = responseData['data']?['count'];
      setState(() {
        _bsNotificationCount = int.tryParse(count?.toString() ?? '') ?? 0;
      });
    } catch (_) {
      // Badge tetap tersembunyi jika endpoint notifikasi tidak tersedia.
    }
  }

  Future<void> _fetchGsmNotificationCount() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token');
      final baseUrl = dotenv.env['API_URL_DEV'] ?? '';
      final response = await http.get(
        Uri.parse('$baseUrl/gsm-evaluations/notifications'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode != 200 || !mounted) return;

      final responseData = jsonDecode(response.body);
      final count = responseData['data']?['count'];
      setState(() {
        _gsmNotificationCount = int.tryParse(count?.toString() ?? '') ?? 0;
      });
    } catch (_) {
      // Badge tetap tersembunyi jika endpoint notifikasi tidak tersedia.
    }
  }

  Future<void> _refreshEvaluationNotifications() async {
    final futures = <Future>[];
    if (_canViewReworkEvaluation) {
      futures.add(_fetchReworkNotificationCount());
    }
    if (_canViewBsEvaluation) {
      futures.add(_fetchBsNotificationCount());
    }
    if (_canViewGsmEvaluation) {
      futures.add(_fetchGsmNotificationCount());
    }
    if (futures.isNotEmpty) {
      await Future.wait(futures);
    }
  }

  Future<void> _refreshAnomalyNotifications() async {
    await Future.wait([
      _fetchAnomalyNotificationCount(),
      _fetchAnomalySummary(),
    ]);
  }

  Future<Map<String, String>> _authorizedHeaders() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    return {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    };
  }

  Future<void> _fetchAnomalyNotificationCount() async {
    try {
      final baseUrl = dotenv.env['API_URL_DEV'] ?? '';
      final response = await http.get(
        Uri.parse('$baseUrl/anomalies/count'),
        headers: await _authorizedHeaders(),
      );

      if (response.statusCode != 200 || !mounted) return;

      final responseData = jsonDecode(response.body);
      final total = responseData['total'];
      setState(() {
        _anomalyNotificationCount = int.tryParse(total?.toString() ?? '') ?? 0;
      });
    } catch (_) {
      // Badge tetap tersembunyi jika endpoint anomaly tidak tersedia.
    }
  }

  Future<void> _fetchAnomalySummary() async {
    try {
      final baseUrl = dotenv.env['API_URL_DEV'] ?? '';
      final response = await http.get(
        Uri.parse('$baseUrl/anomalies/summary'),
        headers: await _authorizedHeaders(),
      );

      if (response.statusCode != 200 || !mounted) return;

      final responseData = jsonDecode(response.body);
      setState(() {
        _bsRateAnomalyCount =
            int.tryParse(responseData['bs_rate']?.toString() ?? '') ?? 0;
        _packingGsmAnomalyCount =
            int.tryParse(responseData['packing_gsm']?.toString() ?? '') ?? 0;
        _processInputAnomalyCount =
            int.tryParse(responseData['process_input']?.toString() ?? '') ?? 0;
        _stockPackingAnomalyCount = int.tryParse(
                responseData['packing_grade_a_usage']?.toString() ?? '') ??
            0;
      });
    } catch (_) {
      // Ringkasan tetap kosong jika endpoint anomaly tidak tersedia.
    }
  }

  int get _authorizedEvaluationCount {
    var count = 0;
    if (_canViewReworkEvaluation) count++;
    if (_canViewBsEvaluation) count++;
    if (_canViewGsmEvaluation) count++;
    return count;
  }

  bool get _hasEvaluationAccess => _authorizedEvaluationCount > 0;

  bool get _hasMultipleEvaluationAccess => _authorizedEvaluationCount > 1;

  int get _evaluationNotificationCount {
    var total = 0;
    if (_canViewReworkEvaluation) total += _reworkNotificationCount;
    if (_canViewBsEvaluation) total += _bsNotificationCount;
    if (_canViewGsmEvaluation) total += _gsmNotificationCount;
    return total;
  }

  String get _singleEvaluationTooltip {
    if (_hasMultipleEvaluationAccess) return 'Evaluasi';
    if (_canViewReworkEvaluation) return 'Evaluasi Rework';
    if (_canViewBsEvaluation) return 'Evaluasi BS';
    if (_canViewGsmEvaluation) return 'Evaluasi GSM';
    return 'Evaluasi';
  }

  void _openSingleEvaluation() {
    if (_canViewReworkEvaluation) {
      Navigator.pushNamed(context, '/dyeing-rework-evaluations');
      return;
    }
    if (_canViewBsEvaluation) {
      Navigator.pushNamed(context, '/bs-evaluations');
      return;
    }
    if (_canViewGsmEvaluation) {
      Navigator.pushNamed(context, '/gsm-evaluations');
    }
  }

  Future<void> _onEvaluationNotificationsTap() async {
    if (_hasMultipleEvaluationAccess) {
      await _showEvaluationChooser();
      return;
    }
    _openSingleEvaluation();
  }

  Future<void> _showNotificationChooser() async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (_) => NotificationOption(
        bsRateAnomalyCount: _bsRateAnomalyCount,
        packingGsmAnomalyCount: _packingGsmAnomalyCount,
        processInputAnomalyCount: _processInputAnomalyCount,
        stockPackingAnomalyCount: _stockPackingAnomalyCount,
      ),
    );

    if (!mounted || selected == null) return;
    Navigator.pushNamed(context, selected);
  }

  Future<void> _showEvaluationChooser() async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (_) {
        return SafeArea(
          child: Evaluation(
            bsNotificationCount: _bsNotificationCount,
            canViewBsEvaluation: _canViewBsEvaluation,
            canViewGsmEvaluation: _canViewGsmEvaluation,
            canViewReworkEvaluation: _canViewReworkEvaluation,
            gsmNotificationCount: _gsmNotificationCount,
            reworkNotificationCount: _reworkNotificationCount,
          ),
        );
      },
    );

    if (!mounted || selected == null) return;
    Navigator.pushNamed(context, selected);
  }

  Future<void> _handleExit(
    BuildContext context,
    ValueNotifier<bool> isLoading,
  ) async {
    String url = '${dotenv.env['API_URL_DEV']}/logout';

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('access_token');

    if (token != null) {
      try {
        isLoading.value = true;
        final deviceData = await FcmService.instance.getCurrentDeviceData();

        final res = await http.post(
          Uri.parse(url),
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
          body: jsonEncode(deviceData),
        );

        if (res.statusCode == 200) {
          await FcmService.instance.clearCurrentDeviceData();
          if (context.mounted) {
            await Provider.of<UserProvider>(
              context,
              listen: false,
            ).handleLogout();

            await Future.delayed(Duration(milliseconds: 200));
            Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
          } else {
            if (context.mounted) {
              showAlertDialog(
                context: context,
                title: 'Error',
                message: 'Logout failed',
              );
            }
          }
        }
      } catch (e) {
        if (context.mounted) {
          showAlertDialog(
            context: context,
            title: 'Error',
            message: 'Logout failed',
          );
        }
      } finally {
        isLoading.value = false;
      }
    } else {
      showAlertDialog(
        context: context,
        title: 'Error',
        message: 'Logout failed',
      );
    }
  }

  Future<void> _handleLogout(BuildContext context) async {
    if (context.mounted) {
      showConfirmationDialog(
        context: context,
        isLoading: _isLoading,
        onConfirm: () {
          _handleExit(context, _isLoading);
        },
        title: 'Log Out',
        message: 'Anda yakin ingin keluar aplikasi?',
        buttonBackground: CustomTheme().buttonColor('danger'),
      );
    }
  }

  Future<List<MenuItem>> _handleFetchMenu() async {
    UserMenu userMenu = UserMenu();
    await userMenu.handleLoadMenu();

    try {
      List<dynamic> menuData = userMenu.menus;

      final filteredData = menuData
          .where(
            (menu) =>
                menu['name'] != 'SPK & Work Order' &&
                menu['name'] != 'Pelanggan' &&
                menu['name'] != 'Mesin' &&
                menu['name'] != 'Barang' &&
                menu['name'] != 'Satuan' &&
                menu['name'] != 'Grade Barang' &&
                menu['name'] != 'Material' &&
                menu['name'] != 'Grade Material' &&
                menu['name'] != 'Master Data' &&
                menu['name'] != 'User Management' &&
                menu['name'] != 'Persiapan Dyeing',
          )
          .toList();

      return filteredData
          .map<MenuItem>((item) => MenuItem.fromJson(item))
          .toList();
    } catch (e) {
      throw Exception(e);
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: _tokenFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError || !snapshot.hasData) {
          return Center(child: Text('Error fetch token'));
        }

        final isMobile = AppLayout.resolveIsMobile(context);

        return HomeLayout(
          anomalyNotificationCount: _anomalyNotificationCount,
          canViewNotifications: _canViewNotifications,
          evaluationNotificationCount: _evaluationNotificationCount,
          handleFetchMenu: _handleFetchMenu,
          handleLogout: _handleLogout,
          hasEvaluationAccess: _hasEvaluationAccess,
          isMobile: isMobile,
          name: name,
          onEvaluationNotificationsTap: _onEvaluationNotificationsTap,
          refreshEvaluationNotifications: _refreshEvaluationNotifications,
          showNotificationChooser: _showNotificationChooser,
          singleEvaluationTooltip: _singleEvaluationTooltip,
          user: user,
        );
      },
    );
  }
}
