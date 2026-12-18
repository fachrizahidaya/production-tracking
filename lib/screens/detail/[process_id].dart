// ignore_for_file: use_build_context_synchronously, file_names, empty_catches

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:textile_tracking/screens/detail/detail.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/result/show_alert_dialog.dart';
import 'package:textile_tracking/helpers/result/show_confirmation_dialog.dart';
import 'package:textile_tracking/services/work_order.dart';
import 'package:textile_tracking/screens/dyeing/model/dyeing.dart';
import 'package:textile_tracking/screens/update/%5Bupdate_process_id%5D.dart';

class ProcessDetail<T> extends StatefulWidget {
  final String id;
  final String no;
  final bool canDelete;
  final bool canUpdate;
  final dynamic service;
  final Future<String> Function(
    BuildContext context,
    String id,
    T item,
    ValueNotifier<bool> isLoading,
  ) handleUpdateService;
  final Future<String> Function(
    BuildContext context,
    String id,
    ValueNotifier<bool> isLoading,
  ) handleDeleteService;
  final T Function(Map<String, dynamic> form, Map<String, dynamic> data)
      modelBuilder;
  final Future<void> Function(
      BuildContext context,
      dynamic id,
      Map<String, dynamic> form,
      ValueNotifier<bool> isLoading)? handleSubmitToService;
  final label;
  final route;
  final fetchMachine;
  final getMachineOptions;
  final withItemGrade;
  final withQtyAndWeight;
  final withMaklon;
  final onlySewing;
  final forDyeing;
  final idProcess;
  final processService;
  final forPacking;
  final fetchFinish;
  final fetchItemGrade;
  final getItemGradeOptions;
  final getWorkOrderOptions;
  final forSewing;
  final forHemming;
  final isMultiMachine;
  final prefix;
  final bool openUpdateOnStart;

  const ProcessDetail(
      {super.key,
      required this.id,
      required this.no,
      required this.service,
      required this.handleUpdateService,
      required this.handleDeleteService,
      required this.modelBuilder,
      this.canDelete = false,
      this.canUpdate = false,
      this.label,
      this.route,
      this.fetchMachine,
      this.getMachineOptions,
      this.withItemGrade,
      this.withQtyAndWeight,
      this.withMaklon,
      this.onlySewing,
      this.forDyeing,
      this.idProcess,
      this.processService,
      this.forPacking,
      this.fetchFinish,
      this.handleSubmitToService,
      this.fetchItemGrade,
      this.getItemGradeOptions,
      this.getWorkOrderOptions,
      this.forHemming,
      this.forSewing,
      this.isMultiMachine = false,
      this.prefix,
      this.openUpdateOnStart = false});

  @override
  State<ProcessDetail<T>> createState() => _ProcessDetailState<T>();
}

class _ProcessDetailState<T> extends State<ProcessDetail<T>> {
  bool _firstLoading = true;

  final WorkOrderService _workOrderService = WorkOrderService();
  final ValueNotifier<bool> _processLoading = ValueNotifier(false);
  final ValueNotifier<bool> _isLoading = ValueNotifier(false);
  final ValueNotifier<bool> _isSubmitting = ValueNotifier(false);

  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _lengthController = TextEditingController();
  final TextEditingController _widthController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  final TextEditingController _maklonNameController = TextEditingController();
  final TextEditingController _qtyItemController = TextEditingController();
  final TextEditingController _packingQtyController = TextEditingController();
  final TextEditingController _goodWeightController = TextEditingController();
  final TextEditingController _defectWeightController = TextEditingController();
  final TextEditingController _reworkLongHemmingController =
      TextEditingController();
  final TextEditingController _combingController = TextEditingController();
  final TextEditingController _sprayingController = TextEditingController();
  final TextEditingController _weightDozenController = TextEditingController();
  final TextEditingController _gsmController = TextEditingController();
  final TextEditingController _totalWeightController = TextEditingController();
  final TextEditingController _weightGradeAController = TextEditingController();

  late List<dynamic> itemGradeOption = [];
  late List<dynamic> itemTypeOption = [];
  late List<dynamic> finishedItemGrb = [];
  late List<dynamic> finishedItemGood = [];
  late List<dynamic> reworkCategoryOption = [];

  late List<dynamic> _grades;
  late List<Map<String, dynamic>> _defects;

  Map<String, dynamic> woData = {};
  Map<String, dynamic> data = {};

  final Map<String, dynamic> _form = {
    'wo_id': null,
    'machine_id': null,
    'weight_unit_id': 2,
    'item_unit_id': 1,
    'unit_id': 1,
    'item_qty': '0',
    'greige_item_id': null,
    'qty': '0',
    'weight': '0',
    'good_weight': '0',
    'bs_weight': '0',
    'notes': '',
    'attachments': [],
    'grades': [],
    'defects': [],
    'nama_mesin': '',
    'nama_satuan_panjang': '',
    'nama_satuan_lebar': '',
    'nama_satuan_berat': '',
    'nama_satuan': '',
    'start_time': DateFormat('yyyy-MM-dd').format(DateTime.now()),
    'end_time': DateFormat('yyyy-MM-dd').format(DateTime.now()),
    'maklon': false,
    'maklon_name': '',
    'machine_ids': [],
    'machines': [],
    'rework_long_hemming': '0',
    'combing': '0',
    'spraying': '0',
    'weight_per_dozen': '0',
    'gsm': '0',
    'total_weight': '0',
    'weight_grade_a': '0',
    'total_sorting': '0',
    'semifinished_products': [],
    'items': [],
    'rework_category': null,
    'rework_type': [],
    'rework_method': [],
  };

  @override
  void initState() {
    super.initState();
    _grades = (_form['grades'] ?? [])
        .map<Map<String, dynamic>>((e) => Map<String, dynamic>.from(e))
        .toList();
    _defects = (_form['defects'] ?? [])
        .map<Map<String, dynamic>>((e) => Map<String, dynamic>.from(e))
        .toList();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _getDataView();
    });
  }

  void _handleChangeInput(String fieldName, dynamic value) {
    setState(() {
      _form[fieldName] = value;
    });
  }

  Future<void> _getDataView() async {
    setState(() => _firstLoading = true);

    await widget.service.getDataView(context, widget.id);
    final fetched = widget.service.dataView;

    setState(() {
      data = fetched;
      _applyDataToControllers(fetched);
    });

    final woId = fetched?['wo_id'];
    if (woId != null) {
      await _getWoView(woId);
    }

    setState(() => _firstLoading = false);
  }

  Future<void> _getWoView(dynamic id) async {
    await _workOrderService.getDataView(id);

    setState(() {
      woData = _workOrderService.dataView;
    });
  }

  void _applyDataToControllers(Map<String, dynamic> d) {
    _qtyItemController.text = d['item_qty']?.toString() ?? '';
    _weightController.text = d['weight']?.toString() ?? '';
    _goodWeightController.text = d['good_weight']?.toString() ?? '';
    _defectWeightController.text = d['bs_weight']?.toString() ?? '';
    _lengthController.text = d['length']?.toString() ?? '';
    _widthController.text = d['width']?.toString() ?? '';
    _packingQtyController.text = d['qty']?.toString() ?? '';
    _weightDozenController.text = d['weight_per_dozen']?.toString() ?? '';
    _noteController.text = d['notes']?.toString() ?? '';
    _maklonNameController.text = d['maklon_name']?.toString() ?? '';
    _reworkLongHemmingController.text =
        d['rework_long_hemming']?.toString() ?? '';
    _combingController.text = d['combing']?.toString() ?? '';
    _sprayingController.text = d['spraying']?.toString() ?? '';

    _form['item_qty'] = d['item_qty']?.toString() ?? '';
    _form['weight'] = d['weight']?.toString() ?? '';

    _form['qty'] = d['qty']?.toString() ?? '';
    _form['weight_per_dozen'] = d['weight_per_dozen']?.toString() ?? '';
    _form['maklon_name'] = d['maklon_name'];
    _form['maklon'] = d['maklon'];
    _form['notes'] = d['notes'];
    _form['rework_long_hemming'] = d['rework_long_hemming'];
    _form['combing'] = d['combing'];
    _form['spraying'] = d['spraying'];
    _form['attachments'] = List.from(d['attachments'] ?? []);
    _form['machines'] = List.from(d['machines'] ?? []);
    _form['machine_ids'] = List.from(d['machine_ids'] ?? []);

    _form['semifinished_products'] =
        List.from(d['semifinished_products'] ?? []);
    _form['items'] = List.from(d['items'] ?? []);
    _form['grades'] = List.from(d['grades'] ?? []);

    final rawDefects = List.from(d['defects'] ?? []);
    _form['defects'] = rawDefects.map<Map<String, dynamic>>((defect) {
      return {
        'defect_type_id':
            defect['type']?['id'] ?? defect['defect_type_id'] ?? defect['id'],
        'qty': defect['qty'] ?? '0',
      };
    }).toList();

    if (d['item_unit'] != null) {
      _form['item_unit_id'] = d['item_unit']['id'].toString();
      _form['nama_satuan'] = d['item_unit']['name'].toString();
    }
    if (d['unit'] != null) {
      _form['unit_id'] = d['unit']['id'].toString();
      _form['nama_satuan'] = d['unit']['name'].toString();
    }
    if (d['weight_unit'] != null) {
      _form['weight_unit_id'] = d['weight_unit']['id'].toString();
      _form['nama_satuan_berat'] = d['weight_unit']['name'].toString();
    }
    if (d['machine'] != null) {
      _form['machine_id'] = d['machine']['id'].toString();
      _form['nama_mesin'] = d['machine']['name'].toString();
    }
    if (d['greige_item'] != null) {
      _form['greige_item_id'] = d['greige_item']['id'].toString();
      _form['nama_greige'] = d['greige_item']['name'].toString();
    }

    _grades = (_form['grades'] ?? [])
        .map<Map<String, dynamic>>((e) => Map<String, dynamic>.from(e))
        .toList();

    _defects = (_form['defects'] ?? [])
        .map<Map<String, dynamic>>((e) => Map<String, dynamic>.from(e))
        .toList();
  }

  Future<void> _handleUpdate(String id) async {
    try {
      final isDyeingRework = widget.label == 'Dyeing' && data['rework'] == true;

      if (isDyeingRework) {
        await Provider.of<DyeingService>(
          context,
          listen: false,
        ).updateItemReworkDyeing(
          context,
          id,
          _form,
          _isSubmitting,
        );
      } else {
        final item = widget.modelBuilder(_form, data);
        await widget.handleUpdateService(context, id, item, _isLoading);
      }

      if (!mounted) return;
      if (widget.openUpdateOnStart) {
        final navigator = Navigator.of(context);
        if (navigator.canPop()) {
          navigator.pop();
        }
        if (navigator.canPop()) {
          navigator.pop(true);
        }
        return;
      }

      Navigator.pushNamedAndRemoveUntil(context, widget.route, (_) => false);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> _handleNavigateToUpdate() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => UpdateProcess(
          id: widget.id,
          label: widget.label,
          form: _form,
          data: data,
          handleUpdate: _handleUpdate,
          service: widget.service,
          fetchMachine: widget.fetchMachine,
          getMachineOptions: widget.getMachineOptions,
          withMaklon: widget.withMaklon,
          maklon: _maklonNameController,
          handleChangeInput: _handleChangeInput,
          withQtyAndWeight: widget.withQtyAndWeight,
          length: _lengthController,
          width: _widthController,
          weight: _weightController,
          isSubmitting: _isSubmitting,
          grades: _grades,
          note: _noteController,
          itemGradeOption: itemGradeOption,
          itemTypeOption: itemTypeOption,
          defects: _defects,
          reworkLongHemming: _reworkLongHemmingController,
          combing: _combingController,
          spraying: _sprayingController,
          woData: woData,
          cuttingSewingQty: _qtyItemController,
          packingQty: _packingQtyController,
          weightPerDozen: _weightDozenController,
          gsm: _gsmController,
          totalWeight: _totalWeightController,
          weightGradeA: _weightGradeAController,
          finishedItemGrb: finishedItemGrb,
          finishedItemGood: finishedItemGood,
          reworkCategoryOption: reworkCategoryOption,
        ),
      ),
    );

    if (!mounted) return;

    if (widget.openUpdateOnStart) {
      final navigator = Navigator.of(context);
      if (navigator.canPop()) {
        navigator.pop(result == true);
      }
      return;
    }

    await _getDataView();
  }

  Future<void> _handleDelete(String id) async {
    showConfirmationDialog(
      context: context,
      title: 'Hapus Data',
      message: 'Apakah Anda yakin ingin menghapus proses?',
      isLoading: _processLoading,
      buttonBackground: CustomTheme().buttonColor('danger'),
      onConfirm: () async {
        try {
          final message =
              await widget.handleDeleteService(context, id, _processLoading);

          showAlertDialog(
              context: context, title: 'Dyeing Deleted', message: message);
          Navigator.pushNamedAndRemoveUntil(
              context, widget.route, (_) => false);
        } catch (e) {
          await showAlertDialog(
            context: context,
            title: 'Error',
            message: e.toString(),
          );
        }
      },
    );
  }

  @override
  void dispose() {
    _form.clear();
    _weightController.dispose();
    _lengthController.dispose();
    _widthController.dispose();
    _noteController.dispose();
    _maklonNameController.dispose();
    _qtyItemController.dispose();
    _reworkLongHemmingController.dispose();
    _combingController.dispose();
    _sprayingController.dispose();
    _packingQtyController.dispose();
    _goodWeightController.dispose();
    _defectWeightController.dispose();
    _weightDozenController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.openUpdateOnStart) {
      return Scaffold(
        backgroundColor: Color(0xFFf9fafc),
        body: SafeArea(
          child: Center(
            child: CircularProgressIndicator(),
          ),
        ),
      );
    }

    return Detail(
      data: data,
      isLoading: _firstLoading,
      form: _form,
      refetch: _getDataView,
      no: widget.no,
      withItemGrade: widget.withItemGrade,
      withQtyAndWeight: widget.withQtyAndWeight,
      maklon: _maklonNameController,
      label: widget.label,
      forDyeing: widget.forDyeing,
      canDelete: widget.canDelete,
      handleDelete: _handleDelete,
      handleNavigateToUpdate: _handleNavigateToUpdate,
      handleRefetch: _getDataView,
      idProcess: widget.idProcess,
      processService: widget.processService,
      forPacking: widget.forPacking,
      fetchFinish: widget.fetchFinish,
      itemGradeOption: itemGradeOption,
      fetchItemGrade: widget.fetchItemGrade,
      getItemGradeOptions: widget.getItemGradeOptions,
    );
  }
}
