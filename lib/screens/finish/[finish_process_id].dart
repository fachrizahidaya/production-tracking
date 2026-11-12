// ignore_for_file: use_build_context_synchronously, unused_field, prefer_final_fields, file_names, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:textile_tracking/components/master/button/process_button.dart';
import 'package:textile_tracking/components/process/finish/work_order_info_tab.dart';
import 'package:textile_tracking/components/process/finish/finish_form_tab.dart';
import 'package:textile_tracking/components/master/appbar/custom_app_bar.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/components/spk/tab/note_attachment_spk.dart';
import 'package:textile_tracking/helpers/result/safe_to_api.dart';
import 'package:textile_tracking/helpers/result/show_alert_dialog.dart';
import 'package:textile_tracking/helpers/result/show_confirmation_dialog.dart';
import 'package:textile_tracking/helpers/result/show_select_dialog.dart';
import 'package:textile_tracking/helpers/result/to_double.dart';
import 'package:textile_tracking/helpers/util/extract_semi_finished.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/models/master/spk.dart';
import 'package:textile_tracking/models/master/work_order.dart';
import 'package:textile_tracking/models/option/option_item.dart';
import 'package:textile_tracking/models/option/option_item_grade.dart';
import 'package:textile_tracking/models/option/option_item_semi_finished.dart';
import 'package:textile_tracking/models/option/option_item_type.dart';
import 'package:textile_tracking/models/option/option_unit.dart';
import 'package:textile_tracking/models/process/dyeing.dart';
import 'package:textile_tracking/components/process/finish/functions/fetch_function.dart';

class FinishProcessManual extends StatefulWidget {
  final title;
  final dynamic id;
  final Map<String, dynamic>? data;
  final Map<String, dynamic>? form;
  final void Function(String fieldName, dynamic value)? handleChangeInput;
  final handleSubmit;
  final fetchWorkOrder;
  final fetchFinishItem;
  final getWorkOrderOptions;
  final getFinishedItemOptions;
  final label;
  final forDyeing;
  final processService;
  final idProcess;
  final withItemGrade;
  final withQtyAndWeight;
  final itemGradeOption;
  final fetchItemGrade;
  final getItemGradeOptions;
  final processId;
  final woId;
  final forPacking;
  final forHemming;
  final forSewing;
  final finishedItemOptions;
  final finishedItemOptionGrb;

  const FinishProcessManual(
      {super.key,
      this.title,
      this.id,
      this.data,
      this.form,
      this.handleSubmit,
      this.fetchWorkOrder,
      this.getWorkOrderOptions,
      this.handleChangeInput,
      this.label,
      this.processService,
      this.idProcess,
      this.withItemGrade,
      this.itemGradeOption,
      this.fetchItemGrade,
      this.getItemGradeOptions,
      this.withQtyAndWeight,
      this.processId,
      this.forDyeing,
      this.forPacking,
      this.forHemming,
      this.forSewing,
      this.fetchFinishItem,
      this.getFinishedItemOptions,
      this.woId,
      this.finishedItemOptions,
      this.finishedItemOptionGrb});

  @override
  State<FinishProcessManual> createState() => _FinishProcessManualState();
}

class _FinishProcessManualState extends State<FinishProcessManual> {
  final WorkOrderService _workOrderService = WorkOrderService();
  final SpkService _spkService = SpkService();
  bool _firstLoading = false;
  bool _isFetchingWorkOrder = false;
  bool _isFetchingFinishedMaterial = false;
  bool _isFetchingUnit = false;
  bool _isFetchingGrade = false;
  bool _isFetchingItemType = false;
  bool _isInitializingSorting = false;
  final ValueNotifier<bool> _isSubmitting = ValueNotifier(false);
  final ValueNotifier<bool> _isLoading = ValueNotifier(false);
  final ValueNotifier<bool> _hasAttachment = ValueNotifier(false);

  final GlobalKey<FormState> _formKey = GlobalKey();
  final GlobalKey<FormState> _listFormKey = GlobalKey();
  final TextEditingController _noteController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _lengthController = TextEditingController();
  final TextEditingController _widthController = TextEditingController();
  final TextEditingController _qtyController = TextEditingController();
  final TextEditingController _packingQtyController = TextEditingController();
  final TextEditingController _weightDozenController = TextEditingController();
  final TextEditingController _weightGradeAController = TextEditingController();
  final TextEditingController _gsmController = TextEditingController();
  final TextEditingController _totalWeightController = TextEditingController();
  final TextEditingController _qtyItemController = TextEditingController();
  final TextEditingController _dyeingLotNoController = TextEditingController();
  final TextEditingController _weightGoodController = TextEditingController();
  final TextEditingController _weightDefectController = TextEditingController();
  final TextEditingController _combingController = TextEditingController();
  final TextEditingController _sprayingController = TextEditingController();
  final TextEditingController _reworkLongHemmingController =
      TextEditingController();
  final List<TextEditingController> _qtyControllers = [];
  final List<TextEditingController> _notesControllers = [];
  final List<TextEditingController> _defectQtyControllers = [];

  List<Map<String, dynamic>> _selectedUnits = [];

  late List<dynamic> workOrderOption = [];
  late List<dynamic> finishedItemOption = [];
  late List<dynamic> itemGradeOption = [];
  late List<dynamic> itemTypeOption = [];
  late List<dynamic> unitOption = [];
  late List<dynamic> finishedItemGrb = [];
  late List<dynamic> finishedItemGood = [];
  late List<dynamic> reworkCategoryOption = [];
  List<Map<String, dynamic>> spkDocuments = [];

  Map<String, dynamic> woData = {};
  Map<String, dynamic> data = {};

  String? _weightWarningValidationMessage;
  String? _itemWarningValidationMessage;

  late List<Map<String, dynamic>> _defects;

  final FetchFunction _fetcher = FetchFunction();

  var processId = '';

  bool _hasItemQtyWarning = false;

<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> b69cbd78 (fix: finish packing ambil stok)
  bool get _hasPackingGradeAStocks {
    final stocks = woData['packing_grade_a_stocks'] ??
        data['packing_grade_a_stocks'] ??
        data['work_orders']?['packing_grade_a_stocks'];
    return widget.label == 'Packing' && stocks is List && stocks.isNotEmpty;
  }

<<<<<<< HEAD
=======
>>>>>>> 0ea83b69 (fix: warning cross cutting, sewing)
=======
>>>>>>> b69cbd78 (fix: finish packing ambil stok)
  @override
  void initState() {
    super.initState();
    if (widget.label == 'Sorting') {
      _hasItemQtyWarning = true;
    }

    spkDocuments = List<Map<String, dynamic>>.from(
      widget.form?['spk_documents'] ?? [],
    );

    _packingQtyController.text = widget.form?['qty']?.toString() ?? '';
    _qtyController.text = widget.form?['qty']?.toString() ?? '';
    _qtyItemController.text = widget.form?['item_qty']?.toString() ?? '';
    _weightController.text = widget.form?['weight']?.toString() ?? '';
    _noteController.text = widget.form?['notes']?.toString() ?? '';
    _dyeingLotNoController.text =
        widget.form?['lot_celup_no']?.toString() ?? '';
    _weightDozenController.text =
        widget.form?['weight_per_dozen']?.toString() ?? '';
    _weightGradeAController.text =
        widget.form?['weight_grade_a']?.toString() ?? '';
    _gsmController.text = widget.form?['gsm']?.toString() ?? '';
    _totalWeightController.text =
        widget.form?['total_weight']?.toString() ?? '';
    _weightDefectController.text = widget.form?['bs_weight']?.toString() ?? '';
    _weightGoodController.text = widget.form?['good_weight']?.toString() ?? '';
    _combingController.text = widget.form?['combing']?.toString() ?? '';
    _sprayingController.text = widget.form?['spraying']?.toString() ?? '';
    _reworkLongHemmingController.text =
        widget.form?['rework_long_hemming']?.toString() ?? '';

    _defects = (widget.form?['defects'] ?? [])
        .map<Map<String, dynamic>>((e) => Map<String, dynamic>.from(e))
        .toList();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _postInit();
    });
  }

  Future<void> _postInit() async {
    setState(() {
      _firstLoading = true;
    });

    if (widget.processId != null) {
      await _getProcessView(widget.processId);
    }

    if (widget.woId != null) {
      await _getDataView(widget.woId);
    }

    await _handleFetchWorkOrder();
    await _handleFetchItemGrade();
    await _handleFetchUnit();
    await _handleFetchItemType();

    if (widget.label == 'Dyeing' && data['rework'] == true) {
      await _handleFetchReworkCategory();

      if (!mounted) return;

      setState(() {
        _mapExistingDyeingRework(data);
      });
    }

    if ((widget.finishedItemOptions ?? []).isEmpty) {
      await _handleFetchFinishedMaterial();
    } else {
      finishedItemOption = widget.finishedItemOptions!;
    }

    if ((widget.finishedItemOptionGrb ?? []).isEmpty) {
      await _handleFetchFinishedMaterialGrb();
    } else {
      finishedItemGrb = widget.finishedItemOptionGrb!;
    }

    setState(() {
      _firstLoading = false;
    });
  }

  void updateDefect(int index, String key, dynamic value) {
    setState(() {
      _defects[index][key] = value;
    });

    _handleChangeInput('defects', _defects);
  }

  void _updateAttachmentStatus() {
    final attachments = widget.form?['attachments'];

    _hasAttachment.value = attachments is List && attachments.isNotEmpty;
  }

  Future<void> _handleFetchWorkOrder() async {
    setState(() => _isFetchingWorkOrder = true);

    try {
      final result = await _fetcher.fetchWorkOrder(
        context,
        customFetch: widget.fetchWorkOrder,
        customGetter: widget.getWorkOrderOptions,
      );

      setState(() {
        workOrderOption = result;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$e")));
    } finally {
      setState(() => _isFetchingWorkOrder = false);
    }
  }

  String formatProcessLabel(String label) {
    final trimmed = label.trim().toLowerCase();

    if (trimmed.contains(' ')) {
      return trimmed.replaceAll(RegExp(r'\s+'), '_');
    }

    return trimmed;
  }

  Future<void> _handleFetchFinishedMaterial() async {
    setState(() {
      _isFetchingFinishedMaterial = true;
    });

    final service = Provider.of<OptionItemService>(context, listen: false);

    try {
      String baseCode = '';
      String colorCode = '';

      final itemCode = woData['items']?[0]?['item_code'] ?? '';

      if (itemCode.isNotEmpty) {
        final parts = itemCode.split('-');
        baseCode = parts.first;
        colorCode = parts.last;
      }

      await service.fetchOptions(
        process: formatProcessLabel(widget.label),
        baseCode: baseCode,
        colorCode: colorCode,
      );

      final data = widget.getFinishedItemOptions != null
          ? widget.getFinishedItemOptions!(service)
          : service.dataListOption;

      setState(() {
        finishedItemOption = data;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("$e")),
      );
    } finally {
      setState(() {
        _isFetchingFinishedMaterial = false;
      });
    }
  }

  Future<void> _handleFetchFinishedMaterialGrb() async {
    final service = Provider.of<OptionItemService>(context, listen: false);

    try {
      String baseCode = '';
      String colorCode = '';

      final itemCode = woData['items']?[0]?['item_code'] ?? '';

      if (itemCode.isNotEmpty) {
        final parts = itemCode.split('-');
        baseCode = parts.first;
        colorCode = parts.last;
      }

      await service.fetchOptions(
        process: formatProcessLabel(widget.label),
        baseCode: baseCode,
        colorCode: widget.label == 'Sorting' ? 'grb' : colorCode,
      );

      final grbData = service.dataListOption;

      setState(() {
        finishedItemGrb = grbData;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("$e")),
      );
    }
  }

  Map<String, dynamic>? get firstWoItem {
    final items = woData['items'];

    if (items == null || items is! List || items.isEmpty) {
      return null;
    }

    return items.first;
  }

  Future<void> _handleFetchItemGrade() async {
    setState(() {
      _isFetchingGrade = true;
    });

    final service = Provider.of<OptionItemGradeService>(context, listen: false);

    try {
      if (widget.fetchItemGrade != null) {
        await widget.fetchItemGrade!(service);
      } else {
        await service.fetchOptions();
      }

      final data = widget.getItemGradeOptions != null
          ? widget.getItemGradeOptions!(service)
          : service.dataListOption;

      setState(() {
        itemGradeOption = data;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("$e")),
      );
    } finally {
      setState(() {
        _isFetchingGrade = false;
      });
    }
  }

  Future<void> _handleFetchItemType({String search = ''}) async {
    final service = context.read<OptionItemTypeService>();

    setState(() {
      _isFetchingItemType = true;
    });

    try {
      await service.fetchOptions(
        isInitialLoad: true,
        searchQuery: search,
      );

      setState(() {
        itemTypeOption = service.dataListOption;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("$e")),
      );
    } finally {
      setState(() {
        _isFetchingItemType = false;
      });
    }
  }

  Future<void> _handleFetchUnit() async {
    setState(() {
      _isFetchingUnit = true;
    });

    try {
      await Provider.of<OptionUnitService>(context, listen: false)
          .getDataListOption();
      final result =
          Provider.of<OptionUnitService>(context, listen: false).dataListOption;

      setState(() {
        unitOption = result;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("$e")),
      );
    } finally {
      setState(() {
        _isFetchingUnit = false;
      });
    }
  }

<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 492187ba (fix: rework dyeing)
  Future<void> _handleFetchReworkCategory() async {
    if (widget.label != 'Dyeing') return;

    try {
      final dyeingService = DyeingService();

      final result = await dyeingService.fetchReworkCategoryOptions(context);

      if (!mounted) return;

      setState(() {
        reworkCategoryOption = result;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$e')),
      );
    }
  }

<<<<<<< HEAD
=======
>>>>>>> e28148e9 (fix:)
=======
>>>>>>> 492187ba (fix: rework dyeing)
  void _setNumberControllerText(
    TextEditingController controller,
    dynamic value,
  ) {
    controller.text = formatNumber(value);
  }

  Future<void> _getDataView(id) async {
    setState(() => _firstLoading = true);

    await _workOrderService.getDataView(id);

    setState(() {
      woData = _workOrderService.dataView;

      final greigeQty = woData['greige_qty'];

      if (widget.label == 'Dyeing') {
        final totalWeight = getTotalItemWeight();

        _setNumberControllerText(_qtyController, totalWeight);
        widget.form?['qty'] = totalWeight;
      } else if ([
        'Press',
        'Tumbler',
        'Stenter',
        'Long Slitting',
      ].contains(widget.label)) {
        final totalWeight = getTotalItemWeight();

        _setNumberControllerText(_weightController, totalWeight);
        widget.form?['weight'] = totalWeight;
      } else if (greigeQty != null) {
        _setNumberControllerText(_weightController, greigeQty);
        widget.form?['weight'] = greigeQty.toString();
      }

      _firstLoading = false;
    });

    await _handleFetchFinishedMaterial();
    await _handleFetchFinishedMaterialGrb();
  }

  Future<void> _getProcessView(id) async {
    if (widget.label == 'Sorting') {
      setState(() {
        _isInitializingSorting = true;
      });
    }

    await widget.processService.getDataView(context, id);

    setState(() {
      data = widget.processService.dataView;

      if (data['weight'] != null) {
        if ([
          'Press',
          'Tumbler',
          'Stenter',
          'Long Slitting',
        ].contains(widget.label)) {
          _setNumberControllerText(_weightController, data['weight']);
          widget.form?['weight'] = data['weight'];
        } else if (widget.label != 'Sewing' &&
            widget.label != 'Long Hemming' &&
            widget.label != 'Cross Cutting') {
          _setNumberControllerText(_weightController, woData['greige_qty']);
          widget.form?['weight'] = woData['greige_qty'];
        }
      }
      if (data['good_weight'] != null) {
        _setNumberControllerText(_weightGoodController, data['good_weight']);
        widget.form?['good_weight'] = data['good_weight'];
      }
      if (data['bs_weight'] != null) {
        _setNumberControllerText(_weightDefectController, data['bs_weight']);
        widget.form?['bs_weight'] = data['bs_weight'];
      }

      if (data['combing'] != null) {
        _setNumberControllerText(_combingController, data['combing']);
        widget.form?['combing'] = data['combing'];
      }
      if (data['spraying'] != null) {
        _setNumberControllerText(_sprayingController, data['spraying']);
        widget.form?['spraying'] = data['spraying'];
      }
      if (data['rework_long_hemming'] != null) {
        _setNumberControllerText(
          _reworkLongHemmingController,
          data['rework_long_hemming'],
        );
        widget.form?['rework_long_hemming'] = data['rework_long_hemming'];
      }

      if (data['weight_per_dozen'] != null) {
        _setNumberControllerText(
          _weightDozenController,
          data['weight_per_dozen'],
        );
        widget.form?['weight_per_dozen'] = data['weight_per_dozen'];
      }
      if (data['weight_grade_a'] != null) {
        _weightGradeAController.text = data['weight_grade_a'].toString();
        widget.form?['weight_grade_a'] = data['weight_grade_a'];
      }
      if (data['gsm'] != null) {
        _gsmController.text = data['gsm'].toString();
        widget.form?['gsm'] = data['gsm'];
      }
      if (data['total_weight'] != null) {
        _setNumberControllerText(_totalWeightController, data['total_weight']);
        widget.form?['total_weight'] = data['total_weight'];
      }
      if (data['item_qty'] != null) {
        _setNumberControllerText(_qtyItemController, data['item_qty']);
        widget.form?['item_qty'] = data['item_qty'].toString();
      }
      if (data['qty'] != null) {
        _setNumberControllerText(_packingQtyController, data['qty']);
        widget.form?['qty'] = data['qty'];
      }
      if (data['qty'] != null) {
        if (widget.label == 'Dyeing') {
          _setNumberControllerText(_qtyController, data['qty']);
          widget.form?['qty'] = data['qty'];
        } else {
          _setNumberControllerText(_qtyController, woData['greige_qty']);
          widget.form?['qty'] = woData['greige_qty'];
        }
      }
      if (data['notes'] != null) {
        _noteController.text = data['notes'].toString();
        widget.form?['notes'] = data['notes'];
      }
      if (data['lot_celup_no'] != null) {
        _dyeingLotNoController.text = data['lot_celup_no'].toString();
        widget.form?['lot_celup_no'] = data['lot_celup_no'];
      }
      if (data['machine'] != null) {
        widget.form?['machine_id'] = data['machine']['id'].toString();
        widget.form?['nama_mesin'] = data['machine']['name'].toString();
      } else if (data['machine_id'] != null) {
        widget.form?['machine_id'] = data['machine_id'].toString();
      }
      if (data['unit'] != null) {
        widget.form?['unit_id'] = data['unit']['id'].toString();
        widget.form?['nama_satuan'] = data['unit']['name'].toString();
      } else if (data['unit_id'] != null) {
        widget.form?['unit_id'] = data['unit_id'].toString();
      }
      if (data['item_unit'] != null) {
        widget.form?['item_unit_id'] = data['item_unit']['id'].toString();
        widget.form?['nama_satuan'] = data['item_unit']['name'].toString();
      }
      if (data['weight_unit'] != null) {
        widget.form?['weight_unit_id'] = data['weight_unit']['id'].toString();
        widget.form?['nama_satuan_berat'] =
            data['weight_unit']['name'].toString();
      }
      if (data['good_weight_unit'] != null) {
        widget.form?['good_weight_unit_id'] =
            data['good_weight_unit']['id'].toString();
        widget.form?['nama_satuan_berat_good'] =
            data['good_weight_unit']['name'].toString();
      }
      if (data['bs_weight_unit'] != null) {
        widget.form?['bs_weight_unit_id'] =
            data['bs_weight_unit']['id'].toString();
        widget.form?['nama_satuan_berat_bs'] =
            data['bs_weight_unit']['name'].toString();
      }

      if (data['greige_item'] != null) {
        widget.form?['greige_item_id'] = data['greige_item']['id'].toString();
        widget.form?['nama_greige_item'] =
            data['greige_item']['name'].toString();
        widget.form?['sku_greige_item'] =
            data['greige_item']['code'].toString();
      }
      if (data['attachments'] != null) {
        widget.form?['attachments'] = List.from(data['attachments']);
        _updateAttachmentStatus();
      }
      if (data['items'] != null) {
        widget.form?['items'] = List.from(data['items']);
      }

      _mapExistingDyeingRework(data);

      if (data['grades'] != null) {
        widget.form?['grades'] = List.from(data['grades']);
      }

      final rawDefects = List.from(data['defects'] ?? []);
      widget.form?['defects'] = rawDefects.map<Map<String, dynamic>>((defect) {
        return {
          'defect_type_id':
              defect['type']?['id'] ?? defect['defect_type_id'] ?? defect['id'],
          'qty': defect['qty'] ?? '0',
        };
      }).toList();

      _defects = (widget.form?['defects'] ?? [])
          .map<Map<String, dynamic>>((e) => Map<String, dynamic>.from(e))
          .toList();

      if (data['maklon'] != null) {
        widget.form?['maklon'] = data['maklon'];
        widget.form?['maklon'] = data['maklon'];
      }

      if (data['maklon_name'] != null) {
        widget.form?['maklon_name'] = data['maklon_name'].toString();
        widget.form?['maklon_name'] = data['maklon_name'].toString();
      }

      for (var controller in _defectQtyControllers) {
        controller.dispose();
      }
      _defectQtyControllers.clear();
      for (var defect in _defects) {
        _defectQtyControllers.add(
          TextEditingController(text: defect['qty']?.toString() ?? '0'),
        );
      }

      if (widget.label == 'Sorting') {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            setState(() {
              _isInitializingSorting = false;
            });
          }
        });
      }
    });
  }

  Future<void> _handleCancel(BuildContext context) async {
    Widget buildBoldMessage(String woNo) {
      return RichText(
        text: TextSpan(
          style: TextStyle(
              fontSize: CustomTheme().fontSize('xl'),
              color: Colors.black,
              height: 1.5),
          children: [
            TextSpan(
              text: 'Anda yakin ingin kembali? ',
            ),
            TextSpan(
              text: woNo,
              style: TextStyle(
                fontWeight: CustomTheme().fontWeight('bold'),
              ),
            ),
            TextSpan(
              text: ' tidak diselesaikan dan semua perubahan tidak disimpan!',
            ),
          ],
        ),
      );
    }

    if (context.mounted) {
      if (widget.form?['wo_id'] != null) {
        showConfirmationDialog(
            context: context,
            isLoading: _isLoading,
            onConfirm: () async {
              await Future.delayed(Duration(milliseconds: 200));
              Navigator.pop(context);
              Navigator.pop(context);
              Navigator.pop(context);
            },
            title: 'Batal Selesai ${widget.label}',
            buttonBackground: CustomTheme().buttonColor('danger'),
            child: buildBoldMessage(widget.form?['no_wo']));
      } else {
        Navigator.pop(context);
        Navigator.pop(context);
      }
    }
  }

  Future<void> _handleSubmit(BuildContext context) async {
    Widget buildBoldMessage(String woNo) {
      return RichText(
        text: TextSpan(
          style: TextStyle(
              fontSize: CustomTheme().fontSize('xl'),
              color: Colors.black,
              height: 1.5),
          children: [
            TextSpan(
              text:
                  'Anda yakin ingin menyelesaikan proses ${widget.label} untuk ',
            ),
            TextSpan(
              text: woNo,
              style: TextStyle(
                fontWeight: CustomTheme().fontWeight('bold'),
              ),
            ),
            TextSpan(
              text: '? Pastikan semua data sudah benar!',
            ),
          ],
        ),
      );
    }

    if (context.mounted) {
      final attachments = widget.form?['attachments'];
      final hasAttachment = attachments is List &&
          attachments.any(
            (attachment) =>
                attachment is Map && attachment['is_add_button'] != true,
          );

      if (widget.label == 'Packing' && !hasAttachment) {
        await showAlertDialog(
          context: context,
          title: 'Peringatan',
          message: 'Lampiran wajib diisi.',
        );
        return;
      }

      widget.form?['good_weight'] = safeToApi(_weightGoodController.text);
      widget.form?['bs_weight'] = safeToApi(_weightDefectController.text);
      widget.form?['combing'] = safeToApi(_combingController.text);
      widget.form?['spraying'] = safeToApi(_sprayingController.text);
      widget.form?['rework_long_hemming'] =
          safeToApi(_reworkLongHemmingController.text);
      widget.form?['weight'] = safeToApi(_weightController.text);
      widget.form?['item_qty'] = safeToApi(_qtyItemController.text);
      widget.form?['qty'] = safeToApi(
        widget.label == 'Packing'
            ? _packingQtyController.text
            : _qtyController.text,
      );
      widget.form?['weight_per_dozen'] = safeToApi(_weightDozenController.text);
      widget.form?['weight_grade_a'] = _weightGradeAController.text;
      widget.form?['gsm'] = _gsmController.text;
      widget.form?['total_weight'] = safeToApi(_totalWeightController.text);
      if (widget.label == 'Sorting') {
        widget.form?['items'] = List<Map<String, dynamic>>.from(
          widget.form?['items'] ?? [],
        );

        widget.form?['grades'] = buildGradesPayload();
        widget.form?['grade_a_transfers'] = _buildGradeATransfers();
      }

      widget.form?['attachments'] ??= [];
      widget.form?['defects'] ??= [];
      widget.form?['grades'] ??= [];
      widget.form?['semifinished_products'] ??= [];
      widget.form?['items'] ??= [];

      if (widget.label == 'Dyeing' && data['rework'] == true) {
        _sanitizeDyeingReworkForm();
      }

      widget.form?['defects'] = _defects
          .map((e) => {
                'defect_type_id': e['defect_type_id'],
                'qty': e['qty'],
              })
          .toList();

      if (widget.form?['wo_id'] != null) {
        showConfirmationDialog(
            context: context,
            isLoading: _isSubmitting,
            onConfirm: () async {
              await Future.delayed(Duration(milliseconds: 200));
              _isSubmitting.value = true;
              try {
                await widget.handleSubmit(
                  data['id']?.toString() ?? processId,
                );
              } finally {
                _isSubmitting.value = false;
              }
            },
            title: 'Selesai Proses ${widget.label}',
            buttonBackground: CustomTheme().buttonColor('primary'),
            child: buildBoldMessage(widget.form?['no_wo']));
      } else {
        Navigator.pop(context);
      }
    }
  }

  void _sanitizeDyeingReworkForm() {
    final reworkCategory = widget.form?['rework_category']?.toString();
    final reworkTypes = List<String>.from(
      widget.form?['rework_type'] ?? [],
    );

    widget.form?['rework_type'] ??= [];
    widget.form?['rework_method'] ??= [];

    if (reworkCategory != 'perbaikan') {
      widget.form?['rework_type'] = [];
      widget.form?['rework_method'] = [];
    } else if (!reworkTypes.contains('perbaikan_warna')) {
      widget.form?['rework_method'] = [];
    }
  }

  void _mapExistingDyeingRework(Map<String, dynamic> d) {
    if (widget.label != 'Dyeing' || d['rework'] != true) {
      return;
    }

    final categories = List<Map<String, dynamic>>.from(
      d['rework_categories'] ?? [],
    );

    widget.form?['rework'] = true;

    final categoryTypes = categories
        .map((e) => e['type']?.toString())
        .whereType<String>()
        .toList();
    final existingParentCategory = d['rework_category']?.toString();
    final inferredParentCategory =
        existingParentCategory != null && existingParentCategory.isNotEmpty
            ? existingParentCategory
            : _findReworkCategoryFromResponseTypes(categoryTypes);
    final isParentCategoryFromResponse = inferredParentCategory != null &&
        categoryTypes.contains(inferredParentCategory);
    final existingTypes =
        isParentCategoryFromResponse ? <String>[] : categoryTypes;

    final existingMethods = categories
        .expand(
          (e) => List<dynamic>.from(e['methods'] ?? []),
        )
        .map((e) => e is Map ? e['value']?.toString() : e.toString())
        .whereType<String>()
        .toList();

    widget.form?['rework_type'] = existingTypes.isNotEmpty
        ? existingTypes
        : List<String>.from(d['rework_type'] ?? []);

    widget.form?['rework_method'] = existingMethods.isNotEmpty
        ? existingMethods
        : List<String>.from(d['rework_method'] ?? []);

    widget.form?['rework_category'] = inferredParentCategory;

    if (widget.form?['rework_category'] == null &&
        (widget.form?['rework_type'] as List).isNotEmpty) {
      widget.form?['rework_category'] = _findParentReworkCategory(
        widget.form?['rework_type'],
      );
    }

    if (widget.form?['rework_category'] == null && categories.isNotEmpty) {
      widget.form?['rework_category'] = 'perbaikan';
    }

    _sanitizeDyeingReworkForm();
  }

  String? _findReworkCategoryFromResponseTypes(List<String> types) {
    if (types.isEmpty) {
      return null;
    }

    final options = List<Map<String, dynamic>>.from(
      reworkCategoryOption,
    );

    for (final option in options) {
      final value = option['value']?.toString();

      if (value != null && types.contains(value)) {
        return value;
      }
    }

    if (types.contains('toping')) {
      return 'toping';
    }

    if (types.contains('perbaikan')) {
      return 'perbaikan';
    }

    return null;
  }

  String? _findParentReworkCategory(List<String> types) {
    final options = List<Map<String, dynamic>>.from(
      reworkCategoryOption,
    );

    for (final category in options) {
      final children = List<Map<String, dynamic>>.from(
        category['children'] ?? [],
      );

      final found = children.any(
        (child) => types.contains(
          child['value']?.toString(),
        ),
      );

      if (found) {
        return category['value']?.toString();
      }
    }

    return null;
  }

  Future<void> _handleFetchSemiFinishedItems() async {
    final semiFinishedService = Provider.of<OptionItemSemiFinishedService>(
      context,
      listen: false,
    );

    final params = extractSemiFinishedParams(
      woData['items'] ?? [],
    );

    final processName =
        widget.label.toString().trim().toLowerCase().replaceAll(' ', '_');

    await semiFinishedService.fetchOptions(
      isInitialLoad: true,
      process: processName,
      baseCodes: params['base_codes'] ?? [],
      colorCodes: params['color_codes'] ?? [],
      variantCodes: params['variant_codes'] ?? [],
    );

    final semiFinishedItems = semiFinishedService.dataListOption;

    if (widget.label == 'Dyeing' ||
        widget.label == 'Press' ||
        widget.label == 'Tumbler' ||
        widget.label == 'Stenter' ||
        widget.label == 'Long Slitting') {
      widget.form?['semifinished_products'] = List.generate(
        semiFinishedItems.length,
        (index) => {
          'item_id': semiFinishedItems[index]['value'],
        },
      );
    } else {
      widget.form?['items'] = List.generate(
        semiFinishedItems.length,
        (index) => {
          'semifinished_product_id': semiFinishedItems[index]['value'],
        },
      );
    }
  }

  Future<void> _fetchSpkDocuments() async {
    final items = List<Map<String, dynamic>>.from(
      woData['items'] ?? [],
    );

    final Map<String, Map<String, dynamic>> docs = {};

    for (final item in items) {
      final spkId = item['spk_id']?.toString();

      if (spkId == null || docs.containsKey(spkId)) {
        continue;
      }

      try {
        final result = await _spkService.getDocuments(spkId);

        docs[spkId] = {
          'spk_id': item['spk_id'],
          'spk_no': result['spk_no'] ?? item['spk_no'],
          'notes': result['notes'] ?? '',
          'attachments': List<Map<String, dynamic>>.from(
            result['attachments'] ?? [],
          ),
        };
      } catch (_) {}
    }

    setState(() {
      spkDocuments = docs.values.toList();
    });
  }

  _selectWorkOrder() {
    showSelectDialog(
      context: context,
      title: 'Work Order',
      isLoading: null,
      isFetching: _isFetchingWorkOrder,
      handleChangeValue: (e) async {
        setState(() {
          widget.form?['wo_id'] = e['value'].toString();
          widget.form?['no_wo'] = e['label'].toString();
          processId = e[widget.idProcess].toString();

          // reset agar tidak baca data lama
          data = {};
          widget.form?['items'] = [];
          widget.form?['grades'] = [];
        });

        /*
      |--------------------------------------------------------------------------
      | LOAD PROCESS DULU
      |--------------------------------------------------------------------------
      */

        await _getProcessView(
          e[widget.idProcess].toString(),
        );

        if (widget.label == 'Dyeing' && data['rework'] == true) {
          await _handleFetchReworkCategory();

          if (!mounted) return;

          setState(() {
            _mapExistingDyeingRework(data);
          });
        }

        /*
      |--------------------------------------------------------------------------
      | BARU WO
      |--------------------------------------------------------------------------
      */

        await _getDataView(
          e['value'].toString(),
        );

        final processKey =
            widget.label.toString().trim().toLowerCase().replaceAll(' ', '_');

        final canContinue = canStartCurrentProcess(
          woData['processes'] ?? [],
          processKey,
        );

        if (!canContinue) {
          showAlertDialog(
            context: context,
            title: 'Proses Sebelumnya Belum Selesai',
            message: 'Proses sebelumnya masih berstatus Diproses. '
                'Silakan selesaikan terlebih dahulu sebelum melakukan proses ${widget.label}.',
          );

          return;
        }

        await _fetchSpkDocuments();

        /*
      |--------------------------------------------------------------------------
      | FALLBACK JIKA PROCESS BELUM ADA
      |--------------------------------------------------------------------------
      */

        if ((data['items'] ?? []).isEmpty) {
          await _handleFetchSemiFinishedItems();
        }

        if (mounted) {
          setState(() {});
        }
      },
      option: workOrderOption,
      selected: widget.form?['wo_id'].toString() ?? '',
    );
  }

<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> e28148e9 (fix:)
  bool canStartCurrentProcess(
    List<dynamic> processes,
    String currentProcess,
  ) {
    final currentIndex = processes.indexWhere(
      (e) => e['key'] == currentProcess,
    );

    if (currentIndex <= 0) return true;

    for (int i = 0; i < currentIndex; i++) {
      final process = processes[i];

      final data = process['data'] as List? ?? [];

      if (data.isEmpty) {
        continue;
      }

      final status = data.first['status']?.toString();

      if (status == 'Diproses') {
        return false;
      }
    }

    return true;
  }

=======
>>>>>>> e98896ba (fix: finish)
  double _getTotalItemQty() {
    final workOrders = data['work_orders'];
    if (workOrders == null) return 0;

    final List<dynamic>? items = workOrders['items'];

    if (items == null || items.isEmpty) return 0;

    return items.fold<double>(0, (sum, item) {
      final qty = double.tryParse(item['qty']?.toString() ?? '0') ?? 0;
      return sum + qty;
    });
  }

  double getTotalItemWeight() {
    final items = List<Map<String, dynamic>>.from(
      woData['items'] ?? [],
    );

    double totalWeight = 0.0;

    for (final item in items) {
      totalWeight += double.tryParse(item['weight']?.toString() ?? '0') ?? 0.0;
    }

    return totalWeight;
  }

  void _validateWeight(String weight) {
    final berat = toDouble(weight);
    final greigeQty = (data['work_orders']['greige_qty']);

    if (greigeQty == null || greigeQty <= 0) {
      setState(() {
        _weightWarningValidationMessage = null;
      });
      return;
    }

    final lowerLimit = greigeQty * 0.9;
    final upperLimit = greigeQty * 1.1;

    if (berat < lowerLimit || berat > upperLimit) {
      final diffPercent = ((berat - greigeQty) / greigeQty) * 100;

      setState(() {
        _weightWarningValidationMessage =
            'Berat ${berat < greigeQty ? 'kurang' : 'lebih'} '
            '${diffPercent.abs().toStringAsFixed(2)}% '
            '(Batas: ${formatNumber(lowerLimit)} – ${formatNumber(upperLimit)})';
      });
    } else {
      setState(() {
        _weightWarningValidationMessage = null;
      });
    }
  }

  double getDyeingReferenceQty() {
    final items = woData['items'] ?? [];

    return items.fold<double>(
      0.0,
      (sum, item) => sum + ((item['weight'] as num?)?.toDouble() ?? 0.0),
    );
  }

  void _validateQty(String woQty) {
    double qty;

    if (widget.label == 'Dyeing') {
      qty = getDyeingReferenceQty();
    } else {
      qty = widget.label == 'Packing'
          ? toDouble(data['qty'])
          : _getTotalItemQty();
    }

    final inputQty = toDouble(woQty);

    if (qty <= 0) {
      setState(() {
        _itemWarningValidationMessage = null;
      });
      return;
    }

    final lowerLimit = qty * 0.9;
    final upperLimit = qty * 1.1;

    if (inputQty < lowerLimit || inputQty > upperLimit) {
      final diffPercent = ((inputQty - qty) / qty) * 100;

      setState(() {
        _itemWarningValidationMessage =
            'Qty ${inputQty < qty ? 'kurang' : 'lebih'} '
            '${diffPercent.abs().toStringAsFixed(2)}% '
            '(Batas: ${formatNumber(lowerLimit)} – ${formatNumber(upperLimit)})';
      });
    } else {
      setState(() {
        _itemWarningValidationMessage = null;
      });
    }
  }

  double getTotalItemQty() {
    final items = data['work_orders']?['items'] as List<dynamic>?;

    if (items == null || items.isEmpty) return 0;

    return items.fold<double>(0, (sum, item) {
      final qty = double.tryParse(item['qty']?.toString() ?? '0') ?? 0;
      return sum + qty;
    });
  }

  double getRemainingQtyForGrade(int index) {
    final totalQty = getTotalItemQty();
    if (totalQty == 0) return 0;

    final grades = widget.form?['grades'] as List<dynamic>?;

    if (grades == null) return totalQty;

    double usedQty = 0;

    for (int i = 0; i < grades.length; i++) {
      if (i == index) continue;

      final qty = double.tryParse(
            grades[i]?['qty']?.toString() ?? '0',
          ) ??
          0;

      usedQty += qty;
    }

    final remaining = totalQty - usedQty;

    return remaining < 0 ? 0 : remaining;
  }

  bool isQtyFullyDistributed() {
    final totalQty = getTotalItemQty();
    if (totalQty <= 0) return false;

    final grades = widget.form?['grades'] as List<dynamic>?;
    if (grades == null || grades.isEmpty) return false;

    return grades.any((g) {
      final qty = double.tryParse(g['qty']?.toString() ?? '0') ?? 0;
      return qty > 0;
    });
  }

  void _handleChangeInput(String fieldName, dynamic value) {
    setState(() {
      widget.form![fieldName] = value;

      if (fieldName == 'good_weight' && value != null) {
        _weightGoodController.text = value.toString();
      }
      if (fieldName == 'bs_weight' && value != null) {
        _weightDefectController.text = value.toString();
      }
      if (fieldName == 'combing' && value != null) {
        _combingController.text = value.toString();
      }
      if (fieldName == 'spraying' && value != null) {
        _sprayingController.text = value.toString();
      }
      if (fieldName == 'rework_long_hemming' && value != null) {
        _reworkLongHemmingController.text = value.toString();
      }
      if (fieldName == 'item_qty' && value != null) {
        _qtyItemController.text = value.toString();
      }
      if (fieldName == 'weight' && value != null) {
        _weightController.text = value.toString();
      }
      if (fieldName == 'qty' && value != null) {
        _qtyController.text = value.toString();
      }
      if (fieldName == 'qty' && value != null) {
        _packingQtyController.text = value.toString();
      }
      if (fieldName == 'weight_grade_a' && value != null) {
        _weightGradeAController.text = value.toString();
      }
    });
  }

  bool isAllMachineDone(List machines) {
    if (machines.isEmpty) return false;

    return machines.every((m) => m?['status'] == 'Selesai');
  }

  List<Map<String, dynamic>> _buildSortingGradesFallbackPayload() {
    final formGrades = widget.form?['grades'];
    final hasNestedFormGrades = formGrades is List &&
        formGrades.any((grade) {
          final items = grade is Map ? grade['items'] : null;
          return items is List && items.isNotEmpty;
        });
    final rawGrades = hasNestedFormGrades ? formGrades : data['grades'];

    final grades = List<Map<String, dynamic>>.from(
      rawGrades ?? [],
    );

    return grades.map<Map<String, dynamic>>((grade) {
      final itemGrade = grade['item_grade'];
      final gradeCode = itemGrade?['code'] ?? grade['code'];
      final gradeId = grade['item_grade_id'] ?? itemGrade?['id'];
      final items = List<Map<String, dynamic>>.from(
        grade['items'] ?? [],
      );
      final isBS = gradeCode.toString().toUpperCase() == 'BS';

      return {
        'item_grade_id': gradeId,
        'notes': grade['notes'] ?? 'Grade ${grade['name'] ?? gradeCode}',
        'items': items.map<Map<String, dynamic>>((item) {
          return {
            'item_id': item['item_id'],
            'semifinished_product_id': item['semifinished_product_id'],
            'qty': toDouble(item['qty']),
            'spraying': toDouble(item['spraying'] ?? 0),
            'rework_long_hemming': toDouble(
              item['rework_long_hemming'] ?? 0,
            ),
            'combing': toDouble(item['combing'] ?? 0),
            if (isBS)
              'defects': List<Map<String, dynamic>>.from(
                item['defects'] ?? [],
              ).map((defect) {
                return {
                  'defect_type_id':
                      defect['defect_type_id'] ?? defect['type']?['id'],
                  'qty': toDouble(defect['qty']),
                };
              }).toList(),
          };
        }).toList(),
      };
    }).where((grade) {
      final items = grade['items'] as List?;
      return grade['item_grade_id'] != null &&
          items != null &&
          items.isNotEmpty;
    }).toList();
  }

  List<Map<String, dynamic>> buildGradesPayload() {
    final items = List<Map<String, dynamic>>.from(
      widget.form?['items'] ?? [],
    );

    final Map<int, Map<String, dynamic>> groupedGrades = {};

    for (final item in items) {
      final grades = List<Map<String, dynamic>>.from(
        item['grades'] ?? [],
      );

      final defects = List<Map<String, dynamic>>.from(
        item['defects'] ?? [],
      );

      for (final grade in grades) {
        final gradeId = grade['item_grade_id'];

        if (!groupedGrades.containsKey(gradeId)) {
          groupedGrades[gradeId] = {
            'item_grade_id': gradeId,
            'notes': 'Grade ${grade['name'] ?? grade['code']}',
            'items': [],
          };
        }

        final isBS = (grade['code'] ?? '').toString().toUpperCase() == 'BS';

        groupedGrades[gradeId]!['items'].add({
          'item_id': item['item_id'],
          'semifinished_product_id': grade['semifinished_product_id'],
          'qty': toDouble(
            grade['qty'],
          ),
          'spraying': toDouble(
            grade['spraying'] ?? 0,
          ),
          'rework_long_hemming': toDouble(
            grade['rework_long_hemming'] ?? 0,
          ),
          'combing': toDouble(
            grade['combing'] ?? 0,
          ),
          if (isBS)
            'defects': defects.map((e) {
              return {
                'defect_type_id': e['defect_type_id'],
                'qty': toDouble(
                  e['qty'],
                ),
              };
            }).toList(),
        });
      }
    }

    final payload = groupedGrades.values.where((e) {
      final items = e['items'] as List?;
      return items != null && items.isNotEmpty;
    }).toList();

    if (payload.isNotEmpty || widget.label != 'Sorting') {
      return payload;
    }

    return _buildSortingGradesFallbackPayload();
  }

  List<Map<String, dynamic>> _buildGradeATransfers() {
    final items = widget.form?['items'] ?? [];
    final transfers = <Map<String, dynamic>>[];

    for (final item in items) {
      if (item is! Map) continue;
      final rows = item['absorbed_work_orders'];
      if (rows is! List) continue;

      for (final row in rows) {
        if (row is! Map) continue;
        final fromSortingId = row['sorting_id'] ?? row['from_sorting_id'];
        if (fromSortingId == null) continue;

        transfers.add({
          'from_sorting_id': fromSortingId,
          'item_id': row['item_id'],
          'qty': row['qty'] ?? 0,
        });
      }
    }

    return transfers;
  }

  @override
  void dispose() {
    _hasAttachment.dispose();
    if (widget.form != null) {
      widget.form!.clear();
    }
    for (var controller in _qtyControllers) {
      controller.dispose();
    }
    for (var controller in _notesControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shouldShowFormLoader =
        _firstLoading && (widget.id != null || widget.form?['wo_id'] != null);

    return DefaultTabController(
      length: 3,
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Scaffold(
          backgroundColor: Color(0xFFf9fafc),
          appBar: CustomAppBar(
            title: widget.title,
            onReturn: () {
              _handleCancel(context);
            },
          ),
          body: SafeArea(
            child: Column(
              children: [
                Container(
                  color: Colors.white,
                  child: TabBar(tabs: [
                    Tab(
                      text: 'Form',
                    ),
                    Tab(
                      text: 'Info WO',
                    ),
                    Tab(
                      text: 'Catatan & Lampiran SPK',
                    ),
                  ]),
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      shouldShowFormLoader
                          ? Center(child: CircularProgressIndicator())
                          : FinishFormTab(
                              id: widget.id,
                              isLoading: _firstLoading,
                              form: widget.form,
                              formKey: _formKey,
                              handleChangeInput: _handleChangeInput,
                              qty: _qtyItemController,
                              dyeingQty: _qtyController,
                              packingQty: _packingQtyController,
                              length: _lengthController,
                              width: _widthController,
                              note: _noteController,
                              qtyItem: _qtyControllers,
                              weight: _weightController,
                              gsm: _gsmController,
                              weightGradeA: _weightGradeAController,
                              totalWeight: _totalWeightController,
                              handleSelectWo: _selectWorkOrder,
                              processData: data,
                              withItemGrade: widget.withItemGrade,
                              itemGradeOption: itemGradeOption,
                              withQtyAndWeight: widget.withQtyAndWeight,
                              label: widget.label,
                              forDyeing: widget.forDyeing,
                              data: data['work_orders'],
                              validateWeight: _validateWeight,
                              weightWarning: _weightWarningValidationMessage,
                              validateQty: _validateQty,
<<<<<<< HEAD
<<<<<<< HEAD
                              // qtyWarning: _itemWarningValidationMessage,
=======
                              qtyWarning: _itemWarningValidationMessage,
<<<<<<< HEAD
>>>>>>> e98896ba (fix: finish)
=======
>>>>>>> e28148e9 (fix:)
=======
                              // qtyWarning: _itemWarningValidationMessage,
>>>>>>> 0ea83b69 (fix: warning cross cutting, sewing)
                              weightDefect: _weightDefectController,
                              combing: _combingController,
                              spraying: _sprayingController,
                              weightGood: _weightGoodController,
                              woData: woData,
                              itemTypeOption: itemTypeOption,
                              defects: _defects,
                              defectQty: _defectQtyControllers,
                              finishedItem: finishedItemOption,
                              finishedItemGrb: finishedItemGrb,
                              isInitializing: _isInitializingSorting,
<<<<<<< HEAD
<<<<<<< HEAD
                              reworkCategoryOption: reworkCategoryOption,
                              onMachineChanged: () => setState(() {}),
<<<<<<< HEAD
=======
>>>>>>> 0ea83b69 (fix: warning cross cutting, sewing)
=======
                              reworkCategoryOption: reworkCategoryOption,
>>>>>>> 492187ba (fix: rework dyeing)
=======
>>>>>>> a5bfa759 (fix: kondisi button finish process)
                              qtyWarning: _itemWarningValidationMessage,
                              handleItemQtyWarning: (hasWarning) {
                                if (!mounted) return;

                                setState(() {
                                  _hasItemQtyWarning = hasWarning;
                                });
                              },
<<<<<<< HEAD
<<<<<<< HEAD
                              onAttachmentChanged: () {
                                _updateAttachmentStatus();
                              },
=======
>>>>>>> 0ea83b69 (fix: warning cross cutting, sewing)
=======
                              onAttachmentChanged: () {
                                _updateAttachmentStatus();
                              },
>>>>>>> 2d04b2b6 (fix: attachment mandatory for packing)
                            ),
                      WorkOrderInfoTab(
                        data: data['work_orders'],
                        label: widget.label,
                      ),
                      NoteAttachmentSpk(
                        documents: spkDocuments,
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          bottomNavigationBar: ProcessButton(
            data: data,
            form: widget.form,
            isSubmitting: _isSubmitting,
            labelProcess: 'Selesai',
            processId: processId,
            formKey: _formKey,
            handleSubmit: _handleSubmit,
            handleCancel: _handleCancel,
            weightWarning: _weightWarningValidationMessage,
            qtyWarning: _itemWarningValidationMessage,
            qty: _qtyController.text,
            weight: _weightController.text,
            isQtyFullyDistributed: isQtyFullyDistributed,
            withItemGrade: widget.withItemGrade,
            withItemQtyAndWeight: widget.withQtyAndWeight,
            isAllMachineDone: isAllMachineDone,
            label: widget.label,
            hasItemQtyWarning: _hasItemQtyWarning,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> b69cbd78 (fix: finish packing ambil stok)
            hasPackingGradeAStocks: _hasPackingGradeAStocks,
            hasAttachment: _hasAttachment,
=======
>>>>>>> 0ea83b69 (fix: warning cross cutting, sewing)
=======
            hasAttachment: _hasAttachment,
>>>>>>> 2d04b2b6 (fix: attachment mandatory for packing)
          ),
        ),
      ),
    );
  }
}
