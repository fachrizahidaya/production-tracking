// ignore_for_file: file_names, use_build_context_synchronously, deprecated_member_use, prefer_final_fields

import 'dart:async';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:textile_tracking/components/master/button/cancel_button.dart';
import 'package:textile_tracking/components/master/button/form_button.dart';
import 'package:textile_tracking/components/master/card/custom_badge.dart';
import 'package:textile_tracking/components/master/container/template.dart';
import 'package:textile_tracking/components/master/form/group_form.dart';
import 'package:textile_tracking/components/master/form/packing_number_form.dart';
import 'package:textile_tracking/components/master/form/select_form.dart';
import 'package:textile_tracking/components/master/form/text_form.dart';
import 'package:textile_tracking/components/master/appbar/custom_app_bar.dart';
import 'package:textile_tracking/components/update/detail_work_order.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/result/format_idr.dart';
import 'package:textile_tracking/helpers/result/show_alert_dialog.dart';
import 'package:textile_tracking/helpers/result/show_confirmation_dialog.dart';
import 'package:textile_tracking/helpers/result/to_double.dart';
import 'package:textile_tracking/helpers/util/attachment_picker.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';
import 'package:textile_tracking/screens/update/process/cutting_sewing.dart';
import 'package:textile_tracking/screens/update/process/long_hemming.dart';
import 'package:textile_tracking/screens/update/process/machine.dart';
import 'package:textile_tracking/screens/update/process/sorting.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:textile_tracking/screens/update/process/packing_grade_a_source.dart';
=======
import 'package:textile_tracking/screens/update/process/warping.dart';
>>>>>>> 7fd183df (feat: create and finish warping, weaving)
=======
>>>>>>> 6f05bd35 (merge to fase 2  (#27))
=======
import 'package:textile_tracking/screens/update/process/packing_grade_a_source.dart';
>>>>>>> 1ae4f78e (fix: stok di packing)

class UpdateProcess extends StatefulWidget {
  final id;
  final label;
  final form;
  final data;
  final woData;
  final handleUpdate;
  final handleSelectMachine;
  final withMaklon;
  final maklon;
  final handleChangeInput;
  final withQtyAndWeight;
  final length;
  final width;
  final weight;
<<<<<<< HEAD
<<<<<<< HEAD
=======

>>>>>>> 12b70b7f (fix: mulai weaving)
=======
>>>>>>> bf8a2c09 (fix: update process)
  final isSubmitting;
  final forDyeing;
  final grades;
  final getMachineStatus;
  final qty;
  final defectQty;
  final note;
  final itemGradeOption;
  final itemTypeOption;
  final defects;
<<<<<<< HEAD
<<<<<<< HEAD
=======

>>>>>>> 12b70b7f (fix: mulai weaving)
=======
>>>>>>> bf8a2c09 (fix: update process)
  final reworkLongHemming;
  final combing;
  final spraying;
  final cuttingSewingQty;
  final packingQty;
  final gsm;
  final totalWeight;
  final weightPerDozen;
  final weightGradeA;
  final finishedItemGrb;
  final finishedItemGood;
<<<<<<< HEAD
<<<<<<< HEAD
  final finishedItemMaterial;
  final handleSelectReworkCategory;
  final reworkCategoryOption;
=======
>>>>>>> 12b70b7f (fix: mulai weaving)
=======
  final finishedItemMaterial;
  final handleSelectReworkCategory;
  final reworkCategoryOption;
>>>>>>> 492187ba (fix: rework dyeing)

  const UpdateProcess(
      {super.key,
      this.label,
      this.id,
      this.form,
      this.withMaklon,
      this.data,
      this.maklon,
      this.handleChangeInput,
      this.withQtyAndWeight,
      this.length,
      this.weight,
      this.width,
      this.handleUpdate,
      this.isSubmitting,
      this.forDyeing,
      this.handleSelectMachine,
      this.grades,
      this.getMachineStatus,
      this.defectQty,
      this.note,
      this.qty,
      this.itemGradeOption,
      this.itemTypeOption,
      this.defects,
      this.reworkLongHemming,
      this.combing,
      this.spraying,
      this.woData,
      this.cuttingSewingQty,
      this.packingQty,
      this.gsm,
      this.totalWeight,
      this.weightPerDozen,
      this.weightGradeA,
      this.finishedItemGrb,
      this.finishedItemGood,
      this.handleSelectReworkCategory,
      this.reworkCategoryOption,
      this.finishedItemMaterial});

  @override
  State<UpdateProcess> createState() => _UpdateProcessState();
}

class _UpdateProcessState extends State<UpdateProcess>
    with AutomaticKeepAliveClientMixin {
  final ValueNotifier<bool> _isLoading = ValueNotifier(false);
  bool _isMaklon = false;
  late List<Map<String, dynamic>> _grades;
  late List<Map<String, dynamic>> _defects;
  double beratLusin = 0;
  double gsm = 0;
  double totalBeratA = 0;
  double totalBerat = 0;
  final Map<int, TextEditingController> _packingQtyControllers = {};
  final Map<int, TextEditingController> _weightPerDozenControllers = {};
  final Map<int, TextEditingController> _gsmControllers = {};
  final Map<int, TextEditingController> _weightGradeAControllers = {};
  final Map<int, TextEditingController> _totalWeightControllers = {};
  late List<Map<String, dynamic>> _allAttachments;

  List<Map<String, dynamic>> _newMachines = [];
  bool _gradeASourceInvalid = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();

    _isMaklon = widget.data['maklon'] ?? false;

    _grades = (widget.grades ?? [])
        .map<Map<String, dynamic>>((e) => Map<String, dynamic>.from(e))
        .toList();
    _defects = (widget.defects ?? [])
        .map<Map<String, dynamic>>((e) => Map<String, dynamic>.from(e))
        .toList();
    _allAttachments = [
      ...(widget.form['attachments'] ?? []).cast<Map<String, dynamic>>(),
      {'is_add_button': true},
    ];

    final items = widget.data['items'] ?? [];

    for (final item in items) {
      final itemId = item['id'];

      _packingQtyControllers[itemId] = TextEditingController(
        text: item['qty']?.toString() ?? '0',
      );

      _weightPerDozenControllers[itemId] = TextEditingController(
        text: item['weight_per_dozen']?.toString() ?? '0',
      );

      _gsmControllers[itemId] = TextEditingController(
        text: item['gsm']?.toString() ?? '0',
      );

      _weightGradeAControllers[itemId] = TextEditingController(
        text: formatId(
          parseInput(item['weight_grade_a']),
        ),
      );

      _totalWeightControllers[itemId] = TextEditingController(
        text: '0',
      );
    }

    for (final item in items) {
      calculateGsm(item);
      calculateBeratA(item);
      calculateTotalBerat(
        item,
        widget.data,
      );
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _syncGradesWithOptions();
      _syncDefectsWithOptions();
    });
  }

  void _syncGradesWithOptions() {
    final List<Map<String, dynamic>> updated = [];

    for (int i = 0; i < widget.itemGradeOption.length; i++) {
      final grade = widget.itemGradeOption[i];

      final existing = _grades.firstWhere(
        (g) => g['item_grade_id'].toString() == grade['id'].toString(),
        orElse: () => {},
      );

      dynamic greigeItemId;

      if (i == 0) {
        greigeItemId = widget.finishedItemGood.isNotEmpty
            ? widget.finishedItemGood[0]['value']
            : null;
      } else if (i == 1) {
        greigeItemId = widget.finishedItemGrb.isNotEmpty
            ? widget.finishedItemGrb[0]['value']
            : null;
      } else if (i == 2) {
        greigeItemId = null;
      } else {
        greigeItemId = existing['greige_item_id'];
      }

      updated.add({
        'item_grade_id': grade['id'],
        'unit_id': existing['unit_id'] ?? 1,
        'qty': existing['qty'] ?? '0',
        'notes': existing['notes'] ?? '',
        'greige_item_id': greigeItemId,
        'name': grade['name'] ?? ''
      });
    }

    setState(() {
      _grades = updated;
    });

    widget.handleChangeInput('grades', _grades);
    _updateTotalSorting();
  }

  void _syncDefectsWithOptions() {
    final List<Map<String, dynamic>> updated = [];

    for (var defect in _defects) {
      // Extract defect type ID from nested structure or from flat structure
      final defectId =
          defect['type']?['id'] ?? defect['defect_type_id'] ?? defect['id'];

      // Check if this defect type exists in master data
      final exists = (widget.itemTypeOption ?? []).firstWhere(
        (type) => type['id'].toString() == defectId.toString(),
        orElse: () => <String, dynamic>{},
      );

      // Only keep if exists in master data
      if (exists.isNotEmpty) {
        updated.add({
          'defect_type_id': defectId,
          'qty': defect['qty'] ?? '0',
        });
      }
    }

    setState(() {
      _defects = updated;
      widget.form['defects'] = _defects;

      // Re-initialize defect qty controllers to match synced defects
      for (var controller in widget.defectQty) {
        controller.dispose();
      }
      widget.defectQty.clear();
      for (var defect in _defects) {
        widget.defectQty.add(
          TextEditingController(text: defect['qty']?.toString() ?? '0'),
        );
      }
    });

    widget.handleChangeInput('defects', _defects);
    _updateTotalSorting();
  }

  Future<File?> _compressImage(String path) async {
    if (kIsWeb) {
      return File(path);
    }

    final dir = await getTemporaryDirectory();
    final targetPath =
        '${dir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg';
    final result = await FlutterImageCompress.compressAndGetFile(
      path,
      targetPath,
      quality: 70,
    );

    return result == null ? null : File(result.path);
  }

  Future<void> _pickAttachments(ImageSource source) async {
    try {
      final image = await ImagePicker().pickImage(source: source);

      if (image == null) return;

      final compressedFile = await _compressImage(image.path);

      if (compressedFile == null || !mounted) return;

      setState(() {
        _allAttachments.removeWhere((e) => e['is_add_button'] == true);
        _allAttachments.add({
          'name': compressedFile.path.split('/').last,
          'path': compressedFile.path,
          'extension': compressedFile.path.split('.').last,
          'isNew': true,
        });
        _allAttachments.add({'is_add_button': true});
        widget.form['attachments'] =
            _allAttachments.where((e) => e['is_add_button'] != true).toList();
      });
    } catch (e) {
      if (!mounted) return;

      await showAlertDialog(
        context: context,
        title: 'Error',
        message: e.toString(),
      );
    }
  }

  void _showImageDialog(
    BuildContext context,
    bool isNew,
    String filePath,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          insetPadding: CustomTheme().padding('content'),
          child: Container(
            width: MediaQuery.of(context).size.width * 0.8,
            height: MediaQuery.of(context).size.height * 0.6,
            padding: CustomTheme().padding('process-content'),
            child: InteractiveViewer(
              minScale: 1,
              maxScale: 4,
              child: isNew
                  ? Image.file(File(filePath), fit: BoxFit.contain)
                  : Image.network(filePath, fit: BoxFit.contain),
            ),
          ),
        );
      },
    );
  }

  Future<bool?> _handleDeleteAttachment(Map item) async {
    if (!mounted) return false;

    final completer = Completer<bool?>();

    showConfirmationDialog(
      context: context,
      isLoading: _isLoading,
      title: 'Hapus Lampiran',
      message: 'Apakah Anda yakin ingin menghapus lampiran ini?',
      buttonBackground: CustomTheme().buttonColor('danger'),
      onConfirm: () async {
        await Future.delayed(Duration(milliseconds: 200));

        if (!mounted) {
          completer.complete(false);
          return;
        }

        setState(() {
          _allAttachments.remove(item);
          widget.form['attachments'] =
              _allAttachments.where((e) => e['is_add_button'] != true).toList();
        });

        Navigator.pop(context);
        completer.complete(true);
      },
    );

    return completer.future;
  }

  double _calculateTotalVermak() {
    final spraying = parseSafe(widget.spraying.text);
    final combing = parseSafe(widget.combing.text);
    final rework = parseSafe(widget.reworkLongHemming.text);

    return spraying + combing + rework;
  }

  double _calculateTotalQtySorting() {
    double totalGrades = 0;

    for (var grade in _grades) {
      final qty = parseSafe(grade['qty']);
      totalGrades += qty;
    }

    return totalGrades + _calculateTotalVermak();
  }

  void _updateTotalSorting() {
    final total = _calculateTotalQtySorting();
    widget.handleChangeInput('total_sorting', formatIdr(total));
  }

  int customRound(double value) {
    final decimal = value - value.floor();

    if (decimal > 0.5) {
      return value.ceil();
    } else {
      return value.floor();
    }
  }

  void calculateGsm(
    Map<String, dynamic> item,
  ) {
    final itemId = item['id'];

    final size = item['finished_product']?['name'] ?? '';

    final regex = RegExp(r'(\d+)X(\d+)');

    final match = regex.firstMatch(size);

    if (match == null) return;

    final panjang = int.tryParse(match.group(1) ?? '0') ?? 0;

    final lebar = int.tryParse(match.group(2) ?? '0') ?? 0;

    final beratLusin = double.tryParse(
          item['weight_per_dozen']?.toString() ?? '0',
        ) ??
        0;

    if (panjang == 0 || lebar == 0 || beratLusin == 0) {
      _gsmControllers[itemId]?.text = '0';
      return;
    }

    final rawGsm = (beratLusin * 10000000) / (12 * panjang * lebar);

    final rounded = customRound(rawGsm);

    item['gsm'] = rounded;

    _gsmControllers[itemId]?.text = formatId(rounded);
  }

  String formatId(num value) {
    final formatter = NumberFormat('#,##0.00', 'id_ID');
    return formatter.format(value);
  }

  void calculateBeratA(Map<String, dynamic> item) {
    final itemId = item['id'];

    final packing = parseInput(item['qty']);

    final beratLusin = parseInput(item['weight_per_dozen']);

    final result =
        packing <= 0 || beratLusin <= 0 ? 0 : (packing / 12) * beratLusin;

    item['weight_grade_a'] = result;

    _weightGradeAControllers[itemId]?.text = formatId(result);
  }

  void calculateTotalBerat(
    Map<String, dynamic> item,
    Map<String, dynamic> processData,
  ) {
    final itemId = item['id'];

    double totalQty = 0;

    final grades = processData['sorting']?['grades'] ?? [];

    final woItemId = item['wo_item_id'];

    for (final grade in grades) {
      final gradeItems = grade['items'] ?? [];

      final matched = gradeItems.cast<Map<String, dynamic>?>().firstWhere(
        (gradeItem) {
          return gradeItem?['wo_item_id'] == woItemId;
        },
        orElse: () => null,
      );

      if (matched != null) {
        totalQty += parseInput(matched['qty']) +
            parseInput(matched['spraying']) +
            parseInput(
              matched['rework_long_hemming'],
            ) +
            parseInput(matched['combing']);
      }
    }

    final beratLusin = parseInput(
      item['weight_per_dozen'],
    );

    final result =
        totalQty <= 0 || beratLusin <= 0 ? 0 : (totalQty / 12) * beratLusin;

    item['total_weight'] = result;

    _totalWeightControllers[itemId]?.text = formatId(result);
  }

  Map<String, dynamic> getSortingGradeQty(
    Map<String, dynamic> item,
    Map<String, dynamic> data,
  ) {
    final grades = data['sorting']?['grades'] ?? [];

    double gradeA = 0;
    double gradeB = 0;
    double gradeBS = 0;

    final woItemId = item['wo_item_id'];

    for (final grade in grades) {
      final gradeCode = grade['item_grade']?['code']?.toString().trim();

      final gradeItems = grade['items'] ?? [];

<<<<<<< HEAD
<<<<<<< HEAD
      for (final gradeItem in gradeItems) {
        if (gradeItem is! Map) continue;
        if (gradeItem['wo_item_id'] != woItemId) continue;
=======
      final matched = gradeItems.cast<Map<String, dynamic>?>().firstWhere(
        (gradeItem) {
          return gradeItem?['wo_item_id'] == woItemId;
        },
        orElse: () => null,
      );

      if (matched != null) {
        final qty = parseInput(matched['qty']);
>>>>>>> 12b70b7f (fix: mulai weaving)
=======
      for (final gradeItem in gradeItems) {
        if (gradeItem is! Map) continue;
        if (gradeItem['wo_item_id'] != woItemId) continue;
>>>>>>> dd7ae319 (fix: sortir)

        if (gradeCode == 'A') {
          gradeA += _gradeAQty(gradeItem);
        } else if (gradeCode == 'B') {
          gradeB += parseInput(gradeItem['qty']);
        } else if (gradeCode == 'BS') {
          gradeBS += parseInput(gradeItem['qty']);
        }
      }
    }

    return {
      'grade_a': gradeA,
      'grade_b': gradeB,
      'grade_bs': gradeBS,
    };
  }

  double parseSafe(dynamic value) {
    if (value == null) return 0;

    final clean = value.toString().replaceAll('.', '').replaceAll(',', '.');

    return double.tryParse(clean) ?? 0;
  }

  double parseInput(dynamic value) {
    if (value == null) return 0;

    if (value is num) {
      return value.toDouble();
    }

    String str = value.toString().trim();

    if (str.isEmpty) return 0;

    final ribuanRegex = RegExp(r'^\d{1,3}(\.\d{3})+$');

    if (ribuanRegex.hasMatch(str)) {
      str = str.replaceAll('.', '');
      return double.tryParse(str) ?? 0;
    }

    if (str.contains(',')) {
      str = str.replaceAll('.', '');
      str = str.replaceAll(',', '.');
    }

    return double.tryParse(str) ?? 0;
  }

  double getPackingGradeAAdditionalQty(Map<String, dynamic> item) {
    final usages = item['grade_a_stock_usages'];
    if (usages is! List) return 0;

    return usages.fold<double>(
      0,
      (total, usage) => usage is Map ? total + parseInput(usage['qty']) : total,
    );
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> b69cbd78 (fix: finish packing ambil stok)
  List<Map<String, dynamic>> _packingGradeAStocksForItem(
    Map<String, dynamic> item,
  ) {
    final rawStocks = widget.woData?['packing_grade_a_stocks'] ??
        widget.data?['packing_grade_a_stocks'];
    if (rawStocks is! List) return [];

    final itemIds = <String>{};
    final itemCodes = <String>{};

    void addId(dynamic value) {
      if (value != null && value.toString().trim().isNotEmpty) {
        itemIds.add(value.toString());
      }
    }

    void addCode(dynamic value) {
      if (value != null && value.toString().trim().isNotEmpty) {
        itemCodes.add(value.toString());
      }
    }

    addId(item['item_id']);
    addId(item['semifinished_product_id']);
    addId(item['finished_product_id']);
    addId(item['semifinished_product']?['id']);
    addId(item['finished_product']?['id']);
    addCode(item['item_code']);
    addCode(item['code']);
    addCode(item['semifinished_product']?['code']);
    addCode(item['finished_product']?['code']);

    return rawStocks.whereType<Map>().map((stock) {
      return Map<String, dynamic>.from(stock);
    }).where((stock) {
      final stockItem = stock['item'];
      final stockItemId = stockItem is Map ? stockItem['id'] : stock['item_id'];
      final stockItemCode = stockItem is Map
          ? stockItem['code']
          : (stock['item_code'] ?? stock['code']);

      return itemIds.contains(stockItemId?.toString()) ||
          itemCodes.contains(stockItemCode?.toString());
    }).toList();
  }

  Widget _buildPackingGradeAStockUsage(Map<String, dynamic> item) {
    final stocks = _packingGradeAStocksForItem(item);
    final usages = <Map<String, dynamic>>[];

    for (final stock in stocks) {
      final rawUsages = stock['usages'];
      if (rawUsages is List && rawUsages.isNotEmpty) {
        for (final rawUsage in rawUsages) {
          if (rawUsage is Map) {
            usages.add({
              'qty': rawUsage['qty'],
<<<<<<< HEAD
              'wo_no': rawUsage['to_work_order']?['wo_no'] ?? rawUsage['wo_no'],
=======
              'wo_no': rawUsage['to_work_order']?['wo_no'] ??
                  rawUsage['wo_no'],
>>>>>>> b69cbd78 (fix: finish packing ambil stok)
              'packing_no': rawUsage['to_packing']?['packing_no'] ??
                  rawUsage['packing_no'],
              'source_packing_no': stock['from_packing']?['packing_no'],
            });
          }
        }
      } else if (parseInput(stock['used_qty']) > 0) {
        usages.add({
          'qty': stock['used_qty'],
          'wo_no': null,
          'packing_no': null,
          'source_packing_no': stock['from_packing']?['packing_no'],
        });
      }
    }

    if (usages.isEmpty) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.green.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Penggunaan stok Grade A',
            style: TextStyle(
              color: Colors.green.shade900,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          ...usages.map((usage) {
            final woNo = usage['wo_no']?.toString();
            final packingNo = usage['packing_no']?.toString();
            final sourcePackingNo = usage['source_packing_no']?.toString();
            final destination = [
              if (woNo != null && woNo.isNotEmpty) 'WO $woNo',
              if (packingNo != null && packingNo.isNotEmpty)
                'Packing $packingNo',
            ].join(' • ');

            return Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                'Diambil ${formatNumber(parseInput(usage['qty']))} PCS'
                '${destination.isNotEmpty ? ' → $destination' : ''}'
                '${sourcePackingNo != null && sourcePackingNo.isNotEmpty ? ' (sumber: Packing $sourcePackingNo)' : ''}',
                style: TextStyle(color: Colors.green.shade900, fontSize: 12),
              ),
            );
          }),
        ],
      ),
    );
  }

<<<<<<< HEAD
=======
>>>>>>> aa81da0a (fix: packing form)
=======
>>>>>>> b69cbd78 (fix: finish packing ambil stok)
  Map<String, dynamic>? _findPackingFormItem(
    Map<String, dynamic> item,
  ) {
    final formItems = widget.form['items'];
    if (formItems is! List) return null;

    for (final raw in formItems) {
      if (raw is! Map) continue;

<<<<<<< HEAD
      final sameId =
          item['id'] != null && raw['id']?.toString() == item['id']?.toString();
=======
      final sameId = item['id'] != null &&
          raw['id']?.toString() == item['id']?.toString();
>>>>>>> aa81da0a (fix: packing form)
      final sameWoItem = item['wo_item_id'] != null &&
          raw['wo_item_id']?.toString() == item['wo_item_id']?.toString();

      if (sameId || sameWoItem) {
        return raw.cast<String, dynamic>();
      }
    }

    return null;
  }

  void _updatePackingFormItem(
    Map<String, dynamic> item,
    String key,
    dynamic value,
  ) {
    _findPackingFormItem(item)?[key] = value;
  }

<<<<<<< HEAD
=======
>>>>>>> 93396702 (fix: keterangan ambil stok)
=======
>>>>>>> aa81da0a (fix: packing form)
  void calculateLongHemmingWeight() {
    final items = List<Map<String, dynamic>>.from(widget.form['items'] ?? []);

    double total = 0;

    for (final item in items) {
      final good = parseSafe(item['good_weight']);
      final defect = parseSafe(item['bs_weight']);

      total += good + defect;
    }

    setState(() {
      widget.handleChangeInput(
        'weight',
        total.toStringAsFixed(2),
      );

      widget.weight.value = TextEditingValue(
        text: total.toStringAsFixed(2),
        selection: TextSelection.collapsed(
          offset: total.toStringAsFixed(2).length,
        ),
      );
    });
  }

  List<Map<String, dynamic>> buildGradesPayload() {
    final items = widget.form['items'] ?? [];

    final Map<int, Map<String, dynamic>> groupedGrades = {};

    for (final item in items) {
      final grades = item['grades'] ?? [];

      for (final grade in grades) {
        final gradeId = grade['item_grade_id'];

        if (!groupedGrades.containsKey(gradeId)) {
          groupedGrades[gradeId] = {
            'item_grade_id': gradeId,
            'notes': 'Grade ${grade['name']}',
            'items': [],
          };
        }

        groupedGrades[gradeId]!['items'].add({
          'item_id': grade['item_id'],
          'semifinished_product_id': grade['semifinished_product_id'],
          'qty': grade['qty'] ?? 0,

          /// AMBIL DARI GRADE
          'spraying': grade['spraying'] ?? 0,
          'rework_long_hemming': grade['rework_long_hemming'] ?? 0,
          'combing': grade['combing'] ?? 0,

          'defects': item['defects'] ?? [],
        });
      }
    }

    return groupedGrades.values.toList();
  }

  List<Map<String, dynamic>> _buildGradeATransfers() {
    final items = widget.form['items'] ?? [];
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
          'from_sorting_id': _transferId(fromSortingId),
          'item_id': _transferId(row['item_id']),
          'qty': row['qty'] ?? 0,
        });
      }
    }

    return transfers;
  }

  dynamic _transferId(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? value;
  }

<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> dd7ae319 (fix: sortir)
  double _gradeAQty(Map gradeItem) {
    return parseInput(gradeItem['qty']) +
        parseInput(gradeItem['qty_in']) -
        parseInput(gradeItem['qty_out']);
  }

<<<<<<< HEAD
=======
>>>>>>> 55af24ba (fix: sortir ambil stok dari wo lain)
=======
>>>>>>> dd7ae319 (fix: sortir)
  double get totalGradeASorting {
    final grades = widget.data?['sorting']?['grades'] ?? [];

    double total = 0;

    for (final grade in grades) {
      final code = grade['item_grade']?['code']?.toString().trim();

      if (code != 'A') continue;

      final gradeItems = grade['items'] ?? [];

      for (final gradeItem in gradeItems) {
        if (gradeItem is! Map) continue;
        total += _gradeAQty(gradeItem);
      }
    }

    return total;
  }

  double get totalAllSorting {
    final grades = widget.data?['sorting']?['grades'] ?? [];

    double total = 0;

    for (final grade in grades) {
      final code = grade['item_grade']?['code']?.toString().trim();

      if (code == 'A') {
        final gradeItems = grade['items'] ?? [];

        for (final gradeItem in gradeItems) {
          if (gradeItem is! Map) continue;
          total += _gradeAQty(gradeItem);
        }
      } else if (code == 'B' || code == 'BS') {
        total += parseInput(grade['qty']);
      }
    }

    return total;
  }

  double get totalPackingInput {
    final items = widget.data?['items'] ?? widget.form['items'] ?? [];

    double total = 0;

    for (final item in items) {
      total += parseInput(item['qty']);
    }

    return total;
  }

  double get totalWeightGradeAAll {
    final items = widget.data?['items'] ?? widget.form['items'] ?? [];

    double total = 0;

    for (final item in items) {
      total += parseInput(item['weight_grade_a']);
    }

    return total;
  }

  double get totalWeightAll {
    final items = widget.data?['items'] ?? widget.form['items'] ?? [];

    double total = 0;

    for (final item in items) {
      total += parseInput(item['total_weight']);
    }

    return total;
  }

  double getTotalPerbaikanPerItem(
    Map<String, dynamic> item,
    Map<String, dynamic> data,
  ) {
    final grades = data['sorting']?['grades'] ?? [];

    final woItemId = item['wo_item_id'];

    double total = 0;

    for (final grade in grades) {
      final gradeItems = grade['items'] ?? [];

      final matched = gradeItems.cast<Map<String, dynamic>?>().firstWhere(
        (gradeItem) {
          return gradeItem?['wo_item_id'] == woItemId;
        },
        orElse: () => null,
      );

      if (matched != null) {
        total += parseInput(matched['spraying']) +
            parseInput(matched['rework_long_hemming']) +
            parseInput(matched['combing']);
      }
    }

    return total;
  }

  Future<void> _handleCancel(BuildContext context) async {
    if (context.mounted) {
      showConfirmationDialog(
          context: context,
          isLoading: _isLoading,
          onConfirm: () async {
            await Future.delayed(Duration(milliseconds: 200));
            Navigator.pop(context);
            Navigator.pop(context);
          },
          title: 'Batal Edit Proses ${widget.label}',
          message: 'Anda yakin ingin kembali? Semua perubahan tidak disimpan',
          buttonBackground: CustomTheme().buttonColor('danger'));
    }
  }

  Future<void> _handleSubmit(BuildContext context) async {
    if (context.mounted) {
      final attachments = widget.form['attachments'];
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

      showConfirmationDialog(
        context: context,
        isLoading: widget.isSubmitting,
        onConfirm: () async {
          await Future.delayed(Duration(milliseconds: 200));
          widget.isSubmitting.value = true;

          try {
            if (widget.label == 'Dyeing' ||
                widget.label == 'Press' ||
                widget.label == 'Tumbler' ||
                widget.label == 'Long Slitting' ||
                widget.label == 'Long Hemming' ||
                widget.label == 'Cross Cutting' ||
                widget.label == 'Sewing') {
              final machines = List<Map<String, dynamic>>.from(
                widget.data['machines'] ?? [],
              );

              widget.form['machines'] = machines;
              widget.form['machine_ids'] = _newMachines
                  .map((e) => e['machine']['id'])
                  .where((id) => id != null)
                  .toList();

              widget.form['machine_id'] = null;
              widget.form['nama_mesin'] = null;
              widget.form['maklon'] = false;
              widget.form['maklon_name'] = null;
            }

            if (widget.label == 'Sorting') {
              widget.form['spraying'] = toDouble(widget.form['spraying']);
              widget.form['rework_long_hemming'] =
                  toDouble(widget.form['rework_long_hemming']);
              widget.form['combing'] = toDouble(widget.form['combing']);

              widget.form['grades'] = buildGradesPayload();
              widget.form['grade_a_transfers'] = _buildGradeATransfers();
            }

            /// 🔥 MAKLON
            else if (_isMaklon == true) {
              widget.form['machines'] = [];
              widget.form['machine_id'] = null;
              widget.form['nama_mesin'] = null;
              widget.form['maklon'] = true;
            }

            /// 🔥 SINGLE MACHINE
            else {
              widget.form['machines'] = [];
              widget.form['maklon_name'] = null;
              widget.form['maklon'] = false;
            }

            if (widget.label == 'Dyeing' && widget.data['rework'] == true) {
              final reworkCategory =
                  widget.form?['rework_category']?.toString();
              final reworkTypes = List<String>.from(
                widget.form?['rework_type'] ?? [],
              );

              if (reworkCategory != 'perbaikan') {
                widget.form['rework_type'] = [];
                widget.form['rework_method'] = [];
              } else if (!reworkTypes.contains('perbaikan_warna')) {
                widget.form['rework_method'] = [];
              }
            }

            widget.form.remove('semifinished_products');

            widget.form['wo_id'] = widget.data['wo_id'];

<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> d197c3cd (fix: alert jika ada ubah qty packing)
            try {
              await widget.handleUpdate(widget.data['id'].toString());
            } catch (e) {
              if (mounted) {
                await showAlertDialog(
                  context: context,
                  title: 'Gagal menyimpan ${widget.label}',
                  message: _getErrorMessage(e),
                );
              }
            }
<<<<<<< HEAD
=======
            await widget.handleUpdate(widget.data['id'].toString());
>>>>>>> 993ef462 (fix: card navigate to update (#16))
=======
>>>>>>> d197c3cd (fix: alert jika ada ubah qty packing)
          } finally {
            widget.isSubmitting.value = false;
          }
        },
        title: 'Edit Proses ${widget.label}',
        message: 'Anda yakin ingin mengubah proses?',
        buttonBackground: CustomTheme().buttonColor('primary'),
      );
    }
  }

<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> d197c3cd (fix: alert jika ada ubah qty packing)
  String _getErrorMessage(Object error) {
    final message = error.toString();
    return message.startsWith('Exception: ')
        ? message.substring('Exception: '.length)
        : message;
  }

<<<<<<< HEAD
=======
>>>>>>> 492187ba (fix: rework dyeing)
=======
>>>>>>> d197c3cd (fix: alert jika ada ubah qty packing)
  Map<String, dynamic>? get _selectedDyeingReworkCategory {
    final categoryValue = widget.form?['rework_category']?.toString();

    if (categoryValue == null || categoryValue.isEmpty) {
      return null;
    }

    final options = List<Map<String, dynamic>>.from(
      widget.reworkCategoryOption ?? [],
    );

    for (final option in options) {
      if (option['value']?.toString() == categoryValue) {
        return option;
      }
    }

    return null;
  }

  List<Map<String, dynamic>> _methodOptions(
    List<Map<String, dynamic>> typeOptions,
  ) {
    for (final option in typeOptions) {
      if (option['value']?.toString() == 'perbaikan_warna') {
        return List<Map<String, dynamic>>.from(
          option['children'] ?? [],
        );
      }
    }

    return [];
  }

  void _toggleDyeingReworkValue({
    required String fieldName,
    required String value,
    required bool checked,
  }) {
    final values = List<String>.from(
      widget.form?[fieldName] ?? [],
    );

    if (checked) {
      if (!values.contains(value)) {
        values.add(value);
      }
    } else {
      values.remove(value);
    }

    widget.form?[fieldName] = values;

    // Paksa parent/detail ikut mengetahui perubahan.
    widget.handleChangeInput?.call(
      fieldName,
      values,
    );
  }

  String _getReworkCategoryLabel(
    String? categoryValue,
  ) {
    if (categoryValue == null || categoryValue.isEmpty) {
      return '';
    }

    final option = _selectedDyeingReworkCategory;

    if (option != null) {
      return option['label']?.toString() ?? '';
    }

    return categoryValue
        .replaceAll('_', ' ')
        .split(' ')
        .map(
          (word) => word.isEmpty
              ? word
              : '${word[0].toUpperCase()}${word.substring(1)}',
        )
        .join(' ');
  }

  List<Map<String, dynamic>> _getDyeingReworkTypeOptions() {
    final result = <Map<String, dynamic>>[];
    final categoryValue = widget.form?['rework_category']?.toString();

    if (categoryValue != 'perbaikan') {
      return result;
    }

    // 1. Ambil existing data dari response
    final existingCategories = List<Map<String, dynamic>>.from(
      widget.data['rework_categories'] ?? [],
    );

    for (final item in existingCategories) {
      final value = item['type']?.toString();

      if (value == null || value.isEmpty || _isReworkCategoryValue(value)) {
        continue;
      }

      result.add({
        'value': value,
        'label': item['label']?.toString() ?? value,
      });
    }

    // 2. Ambil option dari master berdasarkan category
    final category = _selectedDyeingReworkCategory;

    final children = List<Map<String, dynamic>>.from(
      category?['children'] ?? [],
    );

    // 3. Merge option master
    for (final item in children) {
      final value = item['value']?.toString();

      if (value == null || value.isEmpty) {
        continue;
      }

      final exists = result.any(
        (e) => e['value']?.toString() == value,
      );

      if (!exists) {
        result.add(item);
      }
    }

    return result;
  }

  bool _isReworkCategoryValue(String value) {
    final options = List<Map<String, dynamic>>.from(
      widget.reworkCategoryOption ?? [],
    );

    if (options.any((option) => option['value']?.toString() == value)) {
      return true;
    }

    return value == 'toping' || value == 'perbaikan';
  }

  @override
  void didUpdateWidget(covariant UpdateProcess oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.itemGradeOption != widget.itemGradeOption) {
      _syncGradesWithOptions();
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final formItems = _itemsInWorkOrderOrder();
    if (formItems != null) {
      widget.form['items'] = formItems;
    }

    final woItems = widget.data['work_orders']['items'];

    String getSpkNo(Map<String, dynamic> item) {
      final woItemId = item['wo_item_id'];
      final itemCode = item['finished_product']?['code'];

      final matched = woItems.cast<Map<String, dynamic>?>().firstWhere(
            (e) => e?['id'] == woItemId && e?['item_code'] == itemCode,
            orElse: () => null,
          );

      return matched?['spk_no']?.toString() ?? woItemId.toString();
    }

    final isReworkDyeing =
        widget.label == 'Dyeing' && widget.data['rework'] == true;

    return DefaultTabController(
      length: 2,
      child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: Scaffold(
            backgroundColor: Color(0xFFf9fafc),
            appBar: CustomAppBar(
              title: 'Edit ${widget.label}',
              onReturn: () => _handleCancel(context),
              id: widget.id,
            ),
            body: SafeArea(
              child: Column(
                children: [
                  Container(
                    color: Colors.white,
                    child: TabBar(tabs: [
                      Tab(
                        text: 'Form Edit',
                      ),
                      Tab(
                        text: 'Info WO',
                      ),
                    ]),
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        SingleChildScrollView(
                            child: Container(
                          padding: CustomTheme().padding('content'),
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: TemplateCard(
                                          title: 'No. Proses',
                                          icon: Icons.description_outlined,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Container(
                                                padding: EdgeInsets.symmetric(
                                                  vertical: 16,
                                                  horizontal: 12,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  border: Border.all(
                                                      color:
                                                          Colors.grey.shade200),
                                                ),
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        widget.data != null
                                                            ? widget.label ==
                                                                    'Dyeing'
                                                                ? '${widget.data['dyeing_no']}'
                                                                : widget.label ==
                                                                        'Press'
                                                                    ? '${widget.data['press_no']}'
                                                                    : widget.label ==
                                                                            'Tumbler'
                                                                        ? '${widget.data['tumbler_no']}'
                                                                        : widget.label ==
                                                                                'Stenter'
                                                                            ? '${widget.data['stenter_no']}'
                                                                            : widget.label == 'Long Slitting'
                                                                                ? '${widget.data['ls_no']}'
                                                                                : widget.label == 'Long Hemming'
                                                                                    ? '${widget.data['lh_no']}'
                                                                                    : widget.label == 'Cross Cutting'
                                                                                        ? '${widget.data['cc_no']}'
                                                                                        : widget.label == 'Sewing'
                                                                                            ? '${widget.data['sewing_no']}'
                                                                                            : widget.label == 'Sorting'
                                                                                                ? '${widget.data['sorting_no']}'
                                                                                                : widget.label == 'Embroidery'
                                                                                                    ? '${widget.data['emb_no']}'
                                                                                                    : widget.label == 'Printing'
                                                                                                        ? '${widget.data['print_no']}'
                                                                                                        : '${widget.data['packing_no']}'
                                                            : '-',
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ].separatedBy(
                                                CustomTheme().vGap('lg')),
                                          )),
                                    ),
                                  ].separatedBy(CustomTheme().hGap('xl')),
                                ),
                                if (widget.data['machines'] == null &&
                                    widget.data['maklon'] != null)
                                  TemplateCard(
                                    title: 'Maklon',
                                    icon: Icons.business_outlined,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                if (widget.withMaklon == true)
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        'Maklon',
                                                        style: TextStyle(
                                                            fontSize:
                                                                CustomTheme()
                                                                    .fontSize(
                                                                        'lg')),
                                                      ),
                                                      Row(
                                                        children: [
                                                          Switch(
                                                            value: _isMaklon,
                                                            onChanged: widget
                                                                        .data[
                                                                    'can_update']
                                                                ? (value) {
                                                                    setState(
                                                                        () {
                                                                      _isMaklon =
                                                                          value;
                                                                      widget.form[
                                                                              'maklon'] =
                                                                          value;
                                                                    });
                                                                  }
                                                                : null,
                                                            activeColor:
                                                                Colors.green,
                                                            inactiveThumbColor:
                                                                Colors
                                                                    .redAccent,
                                                          ),
                                                          Text(widget.data[
                                                                  'maklon']
                                                              ? 'Ya'
                                                              : 'Tidak'),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                if (_isMaklon == true)
                                                  TextForm(
                                                    label: 'Nama Maklon',
                                                    req: false,
                                                    controller: widget.maklon,
                                                    handleChange: (value) {
                                                      setState(() {
                                                        widget.maklon.text =
                                                            value.toString();
                                                        widget.form[
                                                                'maklon_name'] =
                                                            value.toString();
                                                      });
                                                    },
                                                  ),
                                              ].separatedBy(
                                                  CustomTheme().vGap('lg')),
                                            ),
                                          ].separatedBy(
                                              CustomTheme().vGap('lg')),
                                        ),
                                      ].separatedBy(CustomTheme().vGap('lg')),
                                    ),
                                  ),
                                if (!_isMaklon &&
                                    widget.label != 'Sorting' &&
                                    widget.label != 'Packing')
                                  TemplateCard(
                                    title: 'Mesin',
                                    icon: Icons.local_laundry_service_outlined,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        if (widget.label == 'Dyeing' ||
                                            widget.label == 'Press' ||
                                            widget.label == 'Tumbler' ||
                                            widget.label == 'Long Slitting' ||
                                            widget.label == 'Long Hemming' ||
                                            widget.label == 'Cross Cutting' ||
                                            widget.label == 'Sewing')
                                          MachineEditSection(
                                            data: widget.data,
                                            form: widget.form,
                                            getMachineStatus:
                                                widget.getMachineStatus,
                                            handleSelectMachine:
                                                widget.handleSelectMachine,
                                            newMachines: _newMachines,
                                          )
                                        else
                                          SelectForm(
                                            label: 'Mesin',
                                            onTap: () =>
                                                widget.handleSelectMachine(),
                                            selectedLabel:
                                                widget.form['nama_mesin'] ?? '',
                                            selectedValue: widget
                                                .form['machine_id']
                                                .toString(),
                                            required: false,
                                          ),
                                      ].separatedBy(CustomTheme().vGap('lg')),
                                    ),
                                  ),
                                if (widget.label == 'Long Hemming')
                                  LongHemmingWeightSection(
                                    items: widget.form['items'] ?? [],
                                    workOrders: widget.data['work_orders']
                                            ?['items'] ??
                                        [],
                                    onChange: (index, key, value) {
                                      final items =
                                          List<Map<String, dynamic>>.from(
                                              widget.form['items']);

                                      items[index][key] = value;

                                      widget.handleChangeInput('items', items);
                                    },
                                    onRecalculate: calculateLongHemmingWeight,
                                  ),
                                if (widget.label == 'Cross Cutting' ||
                                    widget.label == 'Sewing')
                                  CuttingSewingQtySection(
                                    label: widget.label,
                                    items: widget.form['items'] ?? [],
                                    workOrders: widget.data['work_orders']
                                            ?['items'] ??
                                        [],
                                    onChange: (index, key, value) {
                                      final items =
                                          List<Map<String, dynamic>>.from(
                                        widget.form['items'],
                                      );

                                      items[index][key] = value;

                                      widget.handleChangeInput(
                                        'items',
                                        items,
                                      );
                                    },
                                  ),
                                if (widget.label == 'Sorting')
                                  SortingEditSection(
                                    form: widget.form,
                                    itemGradeOption: widget.itemGradeOption,
                                    updateTotalSorting: _updateTotalSorting,
                                    itemTypeOption: widget.itemTypeOption,
                                    data: widget.data,
                                    onSourceQtyInvalid: (invalid) {
                                      if (_gradeASourceInvalid == invalid) {
                                        return;
                                      }
                                      setState(
                                        () => _gradeASourceInvalid = invalid,
                                      );
                                    },
<<<<<<< HEAD
                                  ),
                                if (isReworkDyeing) _buildDyeingReworkForm(),
                                if (widget.label == 'Packing')
                                  Container(
                                    width: double.infinity,
                                    padding: EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: Colors.blue.shade50,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: Colors.blue.shade100,
                                      ),
                                    ),
                                    child: Wrap(
                                      spacing: 12,
                                      runSpacing: 12,
                                      children: [
                                        _buildSummaryItem(
                                          'Total Grade A Sortir',
                                          formatNumber(totalGradeASorting),
                                        ),
                                        _buildSummaryItem(
                                          'Total Keseluruhan Sortir',
                                          formatNumber(totalAllSorting),
                                        ),
                                        _buildSummaryItem(
                                          'Total Packing',
                                          formatNumber(totalPackingInput),
                                        ),
                                        _buildSummaryItem(
                                          'Total Berat Grade A',
                                          formatId(totalWeightGradeAAll),
                                        ),
                                        _buildSummaryItem(
                                          'Total Berat Keseluruhan',
                                          formatId(totalWeightAll),
                                        ),
                                      ],
                                    ),
=======
>>>>>>> 55af24ba (fix: sortir ambil stok dari wo lain)
                                  ),
                                if (isReworkDyeing) _buildDyeingReworkForm(),
                                if (widget.label == 'Packing')
                                  Container(
                                    width: double.infinity,
                                    padding: EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: Colors.blue.shade50,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: Colors.blue.shade100,
                                      ),
                                    ),
                                    child: Wrap(
                                      spacing: 12,
                                      runSpacing: 12,
                                      children: [
                                        _buildSummaryItem(
                                          'Total Grade A Sortir',
                                          formatNumber(totalGradeASorting),
                                        ),
                                        _buildSummaryItem(
                                          'Total Keseluruhan Sortir',
                                          formatNumber(totalAllSorting),
                                        ),
                                        _buildSummaryItem(
                                          'Total Packing',
                                          formatNumber(totalPackingInput),
                                        ),
                                        _buildSummaryItem(
                                          'Total Berat Grade A',
                                          formatId(totalWeightGradeAAll),
                                        ),
                                        _buildSummaryItem(
                                          'Total Berat Keseluruhan',
                                          formatId(totalWeightAll),
                                        ),
                                      ],
                                    ),
                                  ),
                                if (widget.label == 'Packing')
                                  DefaultTabController(
                                    length: (widget.form['items'] ?? []).length,
                                    child: Column(
                                      children: [
                                        Container(
                                          height: 48,
                                          decoration: BoxDecoration(
                                            color: Colors.grey[200],
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(
                                                vertical: 6),
                                            child: TabBar(
                                              isScrollable: true,
                                              dividerColor: Colors.transparent,
                                              labelColor: Colors.white,
                                              unselectedLabelColor:
                                                  Colors.black,
                                              indicatorColor: Colors.white,
                                              indicator: BoxDecoration(
                                                color: Colors.blue[800],
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              tabAlignment: TabAlignment.start,
                                              tabs: [
                                                for (int index = 0;
                                                    index <
                                                        (widget.data['items'] ??
                                                                [])
                                                            .length;
                                                    index++)
                                                  Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                      vertical: 4,
                                                      horizontal: 8,
                                                    ),
                                                    child: Tab(
                                                      text: ((widget.data['items']
<<<<<<< HEAD
<<<<<<< HEAD
                                                                      [index]
                                                                  ['code'] ??
                                                              widget.data['items']
                                                                          [index]
                                                                      ['semifinished_product']
                                                                  ?['code'] ??
                                                              widget.data['items']
                                                                          [index]
                                                                      ['finished_product']
                                                                  ?['code'] ??
                                                              widget.data['items']
                                                                      [index][
                                                                  'item_code'] ??
=======
=======
>>>>>>> 143fc05c (long hemming - packing (#36))
                                                                  [index]['code'] ??
                                                              widget.data['items']
                                                                  [index]['semifinished_product']?
                                                                      ['code'] ??
                                                              widget.data['items']
                                                                  [index]['finished_product']?
                                                                      ['code'] ??
                                                              widget.data['items']
                                                                  [index]['item_code'] ??
<<<<<<< HEAD
>>>>>>> 315dbb9f (fix: material di tab)
=======
>>>>>>> 143fc05c (long hemming - packing (#36))
                                                              'Item ${index + 1}')
                                                          .toString()),
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ),
<<<<<<< HEAD
<<<<<<< HEAD
                                        Builder(
                                          builder: (context) {
                                            final tabController =
                                                DefaultTabController.of(
                                                    context);
                                            return AnimatedBuilder(
                                              animation: tabController,
                                              builder: (context, _) {
                                                final item = (widget
                                                        .data['items'] ??
                                                    [])[tabController.index];
                                                final itemId = item['id'];
                                                final sortingQty =
                                                    getSortingGradeQty(
                                                        item, widget.data);
                                                final totalPerbaikan =
                                                    getTotalPerbaikanPerItem(
                                                  item,
                                                  widget.data,
                                                );
                                                final gradeAAdditionalQty =
                                                    getPackingGradeAAdditionalQty(
                                                        item);
<<<<<<< HEAD
=======
                                        Container(
                                          width: double.infinity,
                                          padding: EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                            color: Colors.blue.shade50,
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            border: Border.all(
                                              color: Colors.blue.shade100,
                                            ),
                                          ),
                                          child: Wrap(
                                            spacing: 12,
                                            runSpacing: 12,
                                            children: [
                                              _buildSummaryItem(
                                                'Total Grade A Sortir',
                                                formatNumber(
                                                    totalGradeASorting),
                                              ),
                                              _buildSummaryItem(
                                                'Total Keseluruhan Sortir',
                                                formatNumber(totalAllSorting),
                                              ),
                                              _buildSummaryItem(
                                                'Total Packing',
                                                formatNumber(totalPackingInput),
                                              ),
                                              _buildSummaryItem(
                                                'Total Berat Grade A',
                                                formatId(totalWeightGradeAAll),
                                              ),
                                              _buildSummaryItem(
                                                'Total Berat Keseluruhan',
                                                formatId(totalWeightAll),
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          height: 500,
                                          child: TabBarView(
                                            children:
                                                (widget.data['items'] ?? [])
                                                    .map<Widget>((item) {
=======
                                        Builder(
                                          builder: (context) {
                                            final tabController =
                                                DefaultTabController.of(
                                                    context);
                                            return AnimatedBuilder(
                                              animation: tabController,
                                              builder: (context, _) {
<<<<<<< HEAD
                                                final item =
                                                    (widget.data['items'] ?? [])[tabController.index];
>>>>>>> 1ae4f78e (fix: stok di packing)
                                              final itemId = item['id'];
                                              final sortingQty =
                                                  getSortingGradeQty(
                                                      item, widget.data);
                                              final totalPerbaikan =
                                                  getTotalPerbaikanPerItem(
                                                item,
                                                widget.data,
                                              );
>>>>>>> dd7ae319 (fix: sortir)
=======
>>>>>>> 93396702 (fix: keterangan ambil stok)

<<<<<<< HEAD
=======
                                                final item = (widget
                                                        .data['items'] ??
                                                    [])[tabController.index];
                                                final itemId = item['id'];
                                                final sortingQty =
                                                    getSortingGradeQty(
                                                        item, widget.data);
                                                final totalPerbaikan =
                                                    getTotalPerbaikanPerItem(
                                                  item,
                                                  widget.data,
                                                );

>>>>>>> d197c3cd (fix: alert jika ada ubah qty packing)
                                                return Container(
                                                  padding: EdgeInsets.all(12),
                                                  decoration: BoxDecoration(
                                                    // color: Colors.grey[100],
<<<<<<< HEAD

                                                    border: Border.all(
                                                        color: Colors
                                                            .grey.shade300),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                  ),
                                                  child: TemplateCard(
                                                    title: 'Material',
                                                    icon: Icons
                                                        .inventory_2_outlined,
                                                    child: Column(
                                                      children: [
                                                        Container(
                                                          width:
                                                              double.infinity,
                                                          padding:
                                                              EdgeInsets.all(
                                                                  12),
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Colors
                                                                .grey.shade50,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8),
                                                          ),
                                                          child: Row(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Column(
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Text(
                                                                    item['finished_product']
                                                                            ?[
                                                                            'code'] ??
                                                                        '-',
                                                                    style:
                                                                        TextStyle(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                    ),
                                                                  ),
                                                                  SizedBox(
                                                                      height:
                                                                          4),
                                                                  Text(
                                                                    item['finished_product']
                                                                            ?[
                                                                            'name'] ??
                                                                        '-',
                                                                  ),
                                                                ],
                                                              ),
                                                              CustomBadge(
                                                                status:
                                                                    'Rework',
                                                                title: getSpkNo(
                                                                    item),
                                                                rework: true,
                                                              ),
                                                            ],
                                                          ),
=======
                                              return Container(
                                                padding: EdgeInsets.all(12),
                                                decoration: BoxDecoration(
                                                  // color: Colors.grey[100],

                                                  border: Border.all(
                                                      color:
                                                          Colors.grey.shade300),
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                child: TemplateCard(
                                                  title: 'Material',
                                                  icon: Icons
                                                      .inventory_2_outlined,
                                                  child: Column(
                                                    children: [
                                                      Container(
                                                        width: double.infinity,
                                                        padding:
                                                            EdgeInsets.all(12),
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors
                                                              .grey.shade50,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(8),
>>>>>>> 1ae4f78e (fix: stok di packing)
=======

                                                    border: Border.all(
                                                        color: Colors
                                                            .grey.shade300),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                  ),
                                                  child: TemplateCard(
                                                    title: 'Material',
                                                    icon: Icons
                                                        .inventory_2_outlined,
                                                    child: Column(
                                                      children: [
                                                        Container(
                                                          width:
                                                              double.infinity,
                                                          padding:
                                                              EdgeInsets.all(
                                                                  12),
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Colors
                                                                .grey.shade50,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8),
                                                          ),
                                                          child: Row(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Column(
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Text(
                                                                    item['finished_product']
                                                                            ?[
                                                                            'code'] ??
                                                                        '-',
                                                                    style:
                                                                        TextStyle(
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                    ),
                                                                  ),
                                                                  SizedBox(
                                                                      height:
                                                                          4),
                                                                  Text(
                                                                    item['finished_product']
                                                                            ?[
                                                                            'name'] ??
                                                                        '-',
                                                                  ),
                                                                ],
                                                              ),
                                                              CustomBadge(
                                                                status:
                                                                    'Rework',
                                                                title: getSpkNo(
                                                                    item),
                                                                rework: true,
                                                              ),
                                                            ],
                                                          ),
>>>>>>> d197c3cd (fix: alert jika ada ubah qty packing)
                                                        ),
                                                        Container(
                                                          width:
                                                              double.infinity,
                                                          padding:
                                                              EdgeInsets.all(
                                                                  12),
                                                          decoration:
                                                              BoxDecoration(
                                                            color: Colors
                                                                .blue.shade50,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8),
                                                            border: Border.all(
                                                              color: Colors.blue
                                                                  .shade100,
                                                            ),
                                                          ),
                                                          child: Row(
                                                            children: [
                                                              Expanded(
                                                                child: Column(
                                                                  children: [
                                                                    Text(
                                                                      'Grade A',
                                                                      style:
                                                                          TextStyle(
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                      ),
                                                                    ),
                                                                    SizedBox(
                                                                        height:
                                                                            4),
                                                                    Text(
                                                                      formatNumber(
                                                                          sortingQty[
                                                                              'grade_a']),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              Expanded(
                                                                child: Column(
                                                                  children: [
                                                                    Text(
                                                                      'Grade B',
                                                                      style:
                                                                          TextStyle(
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                      ),
                                                                    ),
                                                                    SizedBox(
                                                                        height:
                                                                            4),
                                                                    Text(
                                                                      formatNumber(
                                                                          sortingQty[
                                                                              'grade_b']),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              Expanded(
                                                                child: Column(
                                                                  children: [
                                                                    Text(
                                                                      'Tipe BS',
                                                                      style:
                                                                          TextStyle(
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                      ),
                                                                    ),
                                                                    SizedBox(
                                                                        height:
                                                                            4),
                                                                    Text(
                                                                      formatNumber(
                                                                        sortingQty[
                                                                            'grade_bs'],
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              Expanded(
                                                                child: Column(
                                                                  children: [
                                                                    Text(
                                                                      'Total Perbaikan',
                                                                      style:
                                                                          TextStyle(
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                      ),
                                                                    ),
                                                                    SizedBox(
                                                                        height:
                                                                            4),
                                                                    Text(
                                                                      formatNumber(
                                                                          totalPerbaikan),
                                                                      style:
                                                                          TextStyle(
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                        color: Colors
                                                                            .orange,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              Expanded(
                                                                child: Column(
                                                                  children: [
                                                                    Text(
                                                                      'Total Keseluruhan',
                                                                      style:
                                                                          TextStyle(
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                      ),
                                                                    ),
                                                                    SizedBox(
                                                                        height:
                                                                            4),
                                                                    Text(
                                                                      formatNumber(
                                                                        parseInput(sortingQty['grade_a']) +
                                                                            parseInput(sortingQty['grade_b']) +
                                                                            parseInput(sortingQty['grade_bs']) +
                                                                            totalPerbaikan,
                                                                      ),
                                                                      style:
                                                                          TextStyle(
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> b69cbd78 (fix: finish packing ambil stok)
                                                        _buildPackingGradeAStockUsage(
                                                          item,
                                                        ),
                                                        Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Expanded(
                                                              child: Column(
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  PackingNumberForm(
                                                                    label:
                                                                        'Total Packing (PCS)',
                                                                    controller:
                                                                        _packingQtyControllers[
                                                                            itemId]!,
                                                                    onChanged:
                                                                        (value) {
                                                                      setState(
                                                                          () {
                                                                        item['qty'] =
                                                                            value;
                                                                        _updatePackingFormItem(
                                                                          item,
                                                                          'qty',
                                                                          value,
                                                                        );

                                                                        calculateBeratA(
                                                                            item);
                                                                        calculateTotalBerat(
                                                                          item,
                                                                          widget
                                                                              .data,
                                                                        );

                                                                        final formItem =
                                                                            _findPackingFormItem(item);
                                                                        if (formItem !=
                                                                            null) {
                                                                          calculateBeratA(
                                                                              formItem);
                                                                          calculateTotalBerat(
                                                                            formItem,
                                                                            widget.data,
                                                                          );
                                                                        }
                                                                      });
                                                                    },
                                                                  ),
                                                                  const SizedBox(
                                                                      height:
                                                                          6),
                                                                  Text(
                                                                    'Grade A Tambahan +${formatNumber(gradeAAdditionalQty)} PCS',
                                                                    style:
                                                                        TextStyle(
                                                                      color: Colors
                                                                              .grey[
                                                                          600],
                                                                      fontSize:
                                                                          12,
                                                                    ),
                                                                  ),
                                                                ],
=======
                                                        Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Expanded(
                                                              child: Column(
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  PackingNumberForm(
                                                                    label:
                                                                        'Total Packing (PCS)',
                                                                    controller:
                                                                        _packingQtyControllers[
                                                                            itemId]!,
                                                                    onChanged:
                                                                        (value) {
                                                                      setState(
                                                                          () {
                                                                        item['qty'] =
                                                                            value;
                                                                        _updatePackingFormItem(
                                                                          item,
                                                                          'qty',
                                                                          value,
                                                                        );

<<<<<<< HEAD
                                                                    calculateBeratA(
                                                                        item);
                                                                    calculateTotalBerat(
                                                                      item,
                                                                      widget
                                                                          .data,
                                                                    );
                                                                  });
                                                                },
>>>>>>> d197c3cd (fix: alert jika ada ubah qty packing)
=======
                                                                        calculateBeratA(
                                                                            item);
                                                                        calculateTotalBerat(
                                                                          item,
                                                                          widget
                                                                              .data,
                                                                        );

                                                                        final formItem =
                                                                            _findPackingFormItem(item);
                                                                        if (formItem !=
                                                                            null) {
                                                                          calculateBeratA(
                                                                              formItem);
                                                                          calculateTotalBerat(
                                                                            formItem,
                                                                            widget.data,
                                                                          );
                                                                        }
                                                                      });
                                                                    },
                                                                  ),
                                                                  const SizedBox(
                                                                      height:
                                                                          6),
                                                                  Text(
                                                                    'Grade A Tambahan +${formatNumber(gradeAAdditionalQty)} PCS',
                                                                    style:
                                                                        TextStyle(
                                                                      color: Colors
                                                                              .grey[
                                                                          600],
                                                                      fontSize:
                                                                          12,
                                                                    ),
                                                                  ),
                                                                ],
>>>>>>> 93396702 (fix: keterangan ambil stok)
                                                              ),
                                                            ),
                                                            Expanded(
                                                              child:
                                                                  PackingNumberForm(
                                                                label:
                                                                    'Berat 1 Lusin (KG)',
                                                                controller:
                                                                    _weightPerDozenControllers[
                                                                        itemId]!,
                                                                onChanged:
                                                                    (value) {
                                                                  setState(() {
                                                                    item['weight_per_dozen'] =
                                                                        value;
<<<<<<< HEAD
<<<<<<< HEAD
                                                                    _updatePackingFormItem(
                                                                      item,
                                                                      'weight_per_dozen',
                                                                      value,
                                                                    );
=======
>>>>>>> d197c3cd (fix: alert jika ada ubah qty packing)
=======
                                                                      _updatePackingFormItem(
                                                                        item,
                                                                        'weight_per_dozen',
                                                                        value,
                                                                      );
>>>>>>> aa81da0a (fix: packing form)

                                                                    calculateGsm(
                                                                        item);
                                                                    calculateBeratA(
                                                                        item);
                                                                    calculateTotalBerat(
                                                                      item,
                                                                      widget
                                                                          .data,
                                                                    );
<<<<<<< HEAD
<<<<<<< HEAD

                                                                    final formItem =
                                                                        _findPackingFormItem(
                                                                            item);
=======

                                                                    final formItem =
                                                                        _findPackingFormItem(item);
>>>>>>> aa81da0a (fix: packing form)
                                                                    if (formItem !=
                                                                        null) {
                                                                      calculateGsm(
                                                                          formItem);
                                                                      calculateBeratA(
                                                                          formItem);
                                                                      calculateTotalBerat(
                                                                        formItem,
<<<<<<< HEAD
                                                                        widget
                                                                            .data,
                                                                      );
                                                                    }
=======
>>>>>>> d197c3cd (fix: alert jika ada ubah qty packing)
=======
                                                                        widget.data,
                                                                      );
                                                                    }
>>>>>>> aa81da0a (fix: packing form)
                                                                  });
                                                                },
                                                              ),
                                                            ),
                                                          ].separatedBy(
                                                            CustomTheme()
                                                                .hGap('xl'),
                                                          ),
                                                        ),
                                                        Row(
                                                          children: [
                                                            Expanded(
                                                              child: TextForm(
                                                                label:
                                                                    'Gramasi (GSM)',
                                                                isDisabled:
                                                                    true,
                                                                controller:
                                                                    _gsmControllers[
                                                                        itemId],
                                                                handleChange:
                                                                    (value) {
                                                                  setState(
                                                                      () {});
                                                                },
                                                              ),
                                                            ),
                                                            Expanded(
                                                              child: TextForm(
                                                                label:
                                                                    'Berat Grade A (KG)',
                                                                isDisabled:
                                                                    true,
                                                                controller:
                                                                    _weightGradeAControllers[
                                                                        itemId],
                                                              ),
                                                            ),
                                                            Expanded(
                                                              child: TextForm(
                                                                label:
                                                                    'Total Berat (KG)',
                                                                isDisabled:
                                                                    true,
                                                                controller:
                                                                    _totalWeightControllers[
                                                                        itemId],
                                                              ),
                                                            ),
                                                          ].separatedBy(
                                                            CustomTheme()
                                                                .hGap('xl'),
                                                          ),
                                                        ),
                                                        PackingGradeASourceSection(
                                                          initialUsages: (item[
                                                                      'grade_a_stock_usages']
                                                                  is List)
                                                              ? (item['grade_a_stock_usages']
                                                                      as List)
                                                                  .whereType<
                                                                      Map>()
                                                                  .map((row) => Map<
                                                                      String,
                                                                      dynamic>.from(row))
                                                                  .toList()
                                                              : const [],
                                                          itemId: item[
                                                                  'semifinished_product_id'] ??
                                                              item['item_id'],
                                                          excludeWoId: widget
                                                              .data['wo_id'],
                                                          packingId:
                                                              widget.data['id'],
                                                          onRowsChanged:
                                                              (rows) {
                                                            item['grade_a_stock_usages'] =
                                                                rows;
                                                            final formItems =
                                                                widget.form[
                                                                    'items'];
                                                            if (formItems
                                                                is List) {
                                                              final formItem = formItems
                                                                  .whereType<
                                                                      Map>()
                                                                  .cast<
                                                                      Map<String,
                                                                          dynamic>>()
                                                                  .firstWhere(
                                                                    (value) =>
                                                                        value['id']
                                                                            ?.toString() ==
                                                                        item['id']
                                                                            ?.toString(),
                                                                    orElse: () =>
                                                                        <String,
                                                                            dynamic>{},
                                                                  );
                                                              if (formItem
                                                                  .isNotEmpty) {
                                                                formItem[
                                                                        'grade_a_stock_usages'] =
                                                                    rows;
                                                              }
<<<<<<< HEAD
                                                            }
                                                            widget.handleChangeInput(
                                                                'items',
                                                                widget.form[
                                                                    'items']);
                                                          },
                                                          onExceededChanged:
                                                              (invalid) {
                                                            if (_gradeASourceInvalid ==
                                                                invalid) {
                                                              return;
                                                            }
                                                            setState(() =>
                                                                _gradeASourceInvalid =
                                                                    invalid);
                                                          },
                                                        ),
                                                      ].separatedBy(
                                                        CustomTheme()
                                                            .vGap('xl'),
                                                      ),
<<<<<<< HEAD
                                                    ),
                                                  ),
                                                );
=======
                                                      Row(
                                                        children: [
                                                          Expanded(
                                                            child: TextForm(
                                                              label:
                                                                  'Gramasi (GSM)',
                                                              isDisabled: true,
                                                              controller:
                                                                  _gsmControllers[
                                                                      itemId],
                                                              handleChange:
                                                                  (value) {
                                                                setState(() {});
                                                              },
                                                            ),
                                                          ),
                                                          Expanded(
                                                            child: TextForm(
                                                              label:
                                                                  'Berat Grade A (KG)',
                                                              isDisabled: true,
                                                              controller:
                                                                  _weightGradeAControllers[
                                                                      itemId],
                                                            ),
                                                          ),
                                                          Expanded(
                                                            child: TextForm(
                                                              label:
                                                                  'Total Berat (KG)',
                                                              isDisabled: true,
                                                              controller:
                                                                  _totalWeightControllers[
                                                                      itemId],
                                                            ),
                                                          ),
                                                        ].separatedBy(
                                                          CustomTheme()
                                                              .hGap('xl'),
                                                        ),
                                                      ),
                                                      PackingGradeASourceSection(
                                                        initialUsages: (item[
                                                                    'grade_a_stock_usages']
                                                                is List)
                                                            ? (item['grade_a_stock_usages']
                                                                    as List)
                                                                .whereType<
                                                                    Map>()
                                                                .map((row) => Map<
                                                                        String,
                                                                        dynamic>.from(
                                                                    row))
                                                                .toList()
                                                            : const [],
                                                        itemId: item[
                                                                'semifinished_product_id'] ??
                                                            item['item_id'],
                                                        excludeWoId: widget
                                                            .data['wo_id'],
                                                        packingId:
                                                            widget.data['id'],
                                                        onRowsChanged: (rows) {
                                                          item['grade_a_stock_usages'] =
                                                              rows;
                                                          final formItems =
                                                              widget.form[
                                                                  'items'];
                                                          if (formItems
                                                              is List) {
                                                            final formItem = formItems
                                                                .whereType<
                                                                    Map>()
                                                                .cast<
                                                                    Map<String,
                                                                        dynamic>>()
                                                                .firstWhere(
                                                                  (value) =>
                                                                      value['id']
                                                                          ?.toString() ==
                                                                      item['id']
                                                                          ?.toString(),
                                                                  orElse: () =>
                                                                      <String,
                                                                          dynamic>{},
                                                                );
                                                            if (formItem
                                                                .isNotEmpty) {
                                                              formItem[
                                                                      'grade_a_stock_usages'] =
                                                                  rows;
=======
>>>>>>> d197c3cd (fix: alert jika ada ubah qty packing)
                                                            }
                                                            widget.handleChangeInput(
                                                                'items',
                                                                widget.form[
                                                                    'items']);
                                                          },
                                                          onExceededChanged:
                                                              (invalid) {
                                                            if (_gradeASourceInvalid ==
                                                                invalid) {
                                                              return;
                                                            }
                                                            setState(() =>
                                                                _gradeASourceInvalid =
                                                                    invalid);
                                                          },
                                                        ),
                                                      ].separatedBy(
                                                        CustomTheme()
                                                            .vGap('xl'),
                                                      ),
                                                    ),
                                                  ),
<<<<<<< HEAD
                                                ),
                                              );
>>>>>>> 1ae4f78e (fix: stok di packing)
=======
                                                );
>>>>>>> d197c3cd (fix: alert jika ada ubah qty packing)
                                              },
                                            );
                                          },
                                        ),
                                      ].separatedBy(CustomTheme().vGap('xl')),
                                    ),
                                  ),
                                if (widget.label == 'Packing')
                                  AttachmentPicker(
                                    attachments: _allAttachments,
                                    onAddAttachment: _pickAttachments,
                                    onDeleteAttachment: _handleDeleteAttachment,
                                    onPreviewImage: (isNew, filePath) {
                                      _showImageDialog(
                                        context,
                                        isNew,
                                        filePath,
                                      );
                                    },
                                  ),
                              ].separatedBy(CustomTheme().vGap('xl'))),
                        )),
                        DetailWorkOrder(
                          data: widget.woData,
                          form: widget.form,
                          withQtyAndWeight: widget.withQtyAndWeight,
                          label: widget.label,
                          forDyeing: widget.forDyeing,
                          withNote: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            bottomNavigationBar: SafeArea(
              child: Container(
                color: Colors.white,
                padding: CustomTheme().padding('content'),
                child: ValueListenableBuilder<bool>(
                  valueListenable: widget.isSubmitting,
                  builder: (context, isSubmitting, _) {
                    return Row(
                      children: [
                        Expanded(
                          child: CancelButton(
                            label: 'Batal',
                            onPressed: () => _handleCancel(context),
                            customHeight: 56.0,
                            fontSize: CustomTheme().fontSize('xl'),
                          ),
                        ),
                        Expanded(
                            child: FormButton(
                          label: 'Simpan',
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                          isDisabled: (widget.label == 'Sorting' ||
                                  widget.label == 'Packing') &&
=======
                          isDisabled: widget.label == 'Sorting' &&
>>>>>>> 55af24ba (fix: sortir ambil stok dari wo lain)
                              _gradeASourceInvalid,
=======
                          isDisabled:
<<<<<<< HEAD
                              widget.label == 'Sorting' && _gradeASourceInvalid,
>>>>>>> dd7ae319 (fix: sortir)
=======
                              (widget.label == 'Sorting' ||
=======
                          isDisabled: (widget.label == 'Sorting' ||
>>>>>>> d197c3cd (fix: alert jika ada ubah qty packing)
                                  widget.label == 'Packing') &&
                              _gradeASourceInvalid,
>>>>>>> 1ae4f78e (fix: stok di packing)
                          onPressed: () {
                            _handleSubmit(context);
                          },
                          customHeight: 56.0,
                          fontSize: CustomTheme().fontSize('xl'),
                        ))
                      ].separatedBy(CustomTheme().hGap('xl')),
                    );
                  },
                ),
              ),
            ),
          )),
    );
  }

  List<Map<String, dynamic>>? _itemsInWorkOrderOrder() {
    final rawItems = widget.form['items'];
    final rawWoItems = widget.data['work_orders']?['items'];

    if (rawItems is! List || rawWoItems is! List) return null;

    final items = rawItems
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
    final ordered = <Map<String, dynamic>>[];
    final used = <int>{};

    for (final woItem in rawWoItems) {
      for (var i = 0; i < items.length; i++) {
        if (used.contains(i)) continue;

        final item = items[i];
        if (item['wo_item_id']?.toString() == woItem['id']?.toString()) {
          ordered.add(item);
          used.add(i);
          break;
        }
      }
    }

    for (var i = 0; i < items.length; i++) {
      if (!used.contains(i)) ordered.add(items[i]);
    }

    return ordered;
  }

  Widget _buildSummaryItem(
    String title,
    String value,
  ) {
    return Container(
      width: 220,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
          SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDyeingReworkMethodOptions(
    List<Map<String, dynamic>> methodOptions,
    List<String> selectedMethods,
  ) {
    return Container(
      padding: const EdgeInsets.only(left: 16),
      decoration: BoxDecoration(
        border: Border(
          left: BorderSide(
            color: Colors.grey.shade300,
            width: 2,
          ),
        ),
      ),
      child: GroupForm(
        label: 'Metode Perbaikan',
        req: true,
        formControl: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: methodOptions.map((method) {
            final methodValue = method['value']?.toString() ?? '';

            final methodLabel = method['label']?.toString() ?? '';

            return CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              controlAffinity: ListTileControlAffinity.leading,
              title: Text(methodLabel),
              value: selectedMethods.contains(methodValue),
              onChanged: (checked) {
                setState(() {
                  _toggleDyeingReworkValue(
                    fieldName: 'rework_method',
                    value: methodValue,
                    checked: checked == true,
                  );
                });
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildDyeingReworkForm() {
    final categoryValue = widget.form?['rework_category']?.toString();

    final category = _selectedDyeingReworkCategory;

    final categoryLabel = category?['label']?.toString() ??
        _getReworkCategoryLabel(categoryValue);

    final typeOptions = _getDyeingReworkTypeOptions();

    final selectedTypes = List<String>.from(
      widget.form['rework_type'] ?? [],
    );

    final isPerbaikan = categoryValue == 'perbaikan';

    return TemplateCard(
      title: 'Rework',
      icon: Icons.build_circle_outlined,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: SelectForm(
              label: 'Kategori Rework',
              onTap: () {
                widget.handleSelectReworkCategory?.call();
              },
              selectedLabel: categoryLabel,
              selectedValue: categoryValue ?? '',
              required: true,
            ),
          ),
          if (isPerbaikan) ...[
            const SizedBox(height: 16),
            Expanded(
              flex: 2,
              child: GroupForm(
                label: 'Jenis Perbaikan',
                req: true,
                formControl: Container(
                  width: double.infinity,
                  padding: CustomTheme().padding('card'),
                  decoration: CustomTheme().inputStaticDecorationRequired(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...typeOptions.map((type) {
                        final typeValue = type['value']?.toString() ?? '';

                        final typeLabel = type['label']?.toString() ?? '';

                        final isSelected = selectedTypes.contains(typeValue);

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CheckboxListTile(
                              contentPadding: EdgeInsets.zero,
                              dense: true,
                              controlAffinity: ListTileControlAffinity.leading,
                              title: Text(typeLabel),
                              value: isSelected,
                              onChanged: (checked) {
                                setState(() {
                                  _toggleDyeingReworkValue(
                                    fieldName: 'rework_type',
                                    value: typeValue,
                                    checked: checked == true,
                                  );

                                  if (typeValue == 'perbaikan_warna' &&
                                      checked != true) {
                                    widget.form['rework_method'] = [];
                                    widget.handleChangeInput?.call(
                                      'rework_method',
                                      [],
                                    );
                                  }
                                });
                              },
                            ),
                            if (isSelected)
                              _buildReworkMethodsFromExisting(typeValue),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ].separatedBy(CustomTheme().hGap('xl')),
      ),
    );
  }

  Widget _buildReworkMethodsFromExisting(
    String typeValue,
  ) {
    if (typeValue != 'perbaikan_warna') {
      return const SizedBox.shrink();
    }

    final methodOptions = _getDyeingReworkMethodOptions();

    if (methodOptions.isEmpty) {
      return const SizedBox.shrink();
    }

    final selectedMethods = List<String>.from(
      widget.form?['rework_method'] ?? [],
    );

    return Padding(
      padding: const EdgeInsets.only(left: 40),
      child: _buildDyeingReworkMethodOptions(
        methodOptions,
        selectedMethods,
      ),
    );
  }

  List<Map<String, dynamic>> _getDyeingReworkMethodOptions() {
    final result = <Map<String, dynamic>>[];

    final category = _selectedDyeingReworkCategory;

    final children = List<Map<String, dynamic>>.from(
      category?['children'] ?? [],
    );

    final methodOptions = _methodOptions(children);

    for (final method in methodOptions) {
      final value = method['value']?.toString();

      if (value == null || value.isEmpty) {
        continue;
      }

      result.add(method);
    }

    final categories = List<Map<String, dynamic>>.from(
      widget.data?['rework_categories'] ?? [],
    );

    final existing = categories.firstWhere(
      (item) => item['type']?.toString() == 'perbaikan_warna',
      orElse: () => <String, dynamic>{},
    );

    final methods = List<Map<String, dynamic>>.from(
      existing['methods'] ?? [],
    );

    for (final method in methods) {
      final value = method['value']?.toString();

      if (value == null || value.isEmpty) {
        continue;
      }

      final exists = result.any(
        (item) => item['value']?.toString() == value,
      );

      if (!exists) {
        result.add(method);
      }
    }

    return result;
  }
}
