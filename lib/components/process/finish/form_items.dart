// ignore_for_file: deprecated_member_use, unnecessary_null_comparison

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/card/custom_badge.dart';
import 'package:textile_tracking/components/master/container/template.dart';
import 'package:textile_tracking/components/master/dialog/select_dialog.dart';
import 'package:textile_tracking/components/master/form/group_form.dart';
import 'package:textile_tracking/components/master/form/packing_number_form.dart';
import 'package:textile_tracking/components/master/form/select_form.dart';
import 'package:textile_tracking/components/master/form/text_form.dart';
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 8b50666c (fix: selesai dyeing)
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/process/finish/process/form_helpers.dart';
=======
>>>>>>> e98896ba (fix: finish)
=======
import 'package:textile_tracking/components/master/text/no_data.dart';
>>>>>>> afaf3965 (fix: finish dyeing)
import 'package:textile_tracking/components/process/finish/process/long_hemming_weight.dart';
import 'package:textile_tracking/components/process/finish/process/process_item_qty.dart';
import 'package:textile_tracking/components/process/finish/process/qty_weight.dart';
import 'package:textile_tracking/components/process/finish/process/sorting.dart';
import 'package:textile_tracking/components/process/finish/process/weight.dart';
import 'package:textile_tracking/helpers/util/attachment_picker.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/result/show_alert_dialog.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/note_editor.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';
import 'package:textile_tracking/screens/update/process/machine.dart';
import 'package:textile_tracking/screens/update/process/packing_grade_a_source.dart';

class FormItems extends StatefulWidget {
  final id;
  final form;
  final withItemGrade;
  final withQtyAndWeight;
  final forDyeing;
  final itemGradeOption;
  final length;
  final width;
  final weight;
  final gsm;
  final totalWeight;
  final note;
  final handleChangeInput;
  final qty;
  final qtyItem;
  final grades;
  final allAttachments;
  final handleSelectWo;
  final handlePickAttachments;
  final handleDeleteAttachment;
  final showImageDialog;
  final validateWeight;
  final validateQty;
  final weightWarning;
  final qtyWarning;
  final label;
  final data;
  final processData;
  final weightGood;
  final weightDefect;
  final woData;
  final combing;
  final spraying;
  final itemTypeOption;
  final packingQty;
  final weightGradeA;
  final finishedItem;
  final dyeingQty;
  final finishedItemGrb;
  final isInitializing;
  final getMachineStatus;
  final handleSelectMachine;
  final newMachines;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> a5bfa759 (fix: kondisi button finish process)
  final onMachineChanged;
  final reworkCategoryOption;
=======
>>>>>>> 0ea83b69 (fix: warning cross cutting, sewing)
=======
  final reworkCategoryOption;
>>>>>>> 492187ba (fix: rework dyeing)
  final handleItemQtyWarning;

  const FormItems(
      {super.key,
      this.allAttachments,
      this.form,
      this.grades,
      this.handleChangeInput,
      this.handlePickAttachments,
      this.handleSelectWo,
      this.id,
      this.itemGradeOption,
      this.length,
      this.note,
      this.qty,
      this.showImageDialog,
      this.weight,
      this.width,
      this.withItemGrade = false,
      this.withQtyAndWeight = false,
      this.handleDeleteAttachment,
      this.validateWeight,
      this.weightWarning,
      this.validateQty,
      this.qtyWarning,
      this.forDyeing = false,
      this.label,
      this.data,
      this.gsm,
      this.totalWeight,
      this.processData,
      this.qtyItem,
      this.weightDefect,
      this.weightGood,
      this.woData,
      this.combing,
      this.spraying,
      this.itemTypeOption,
      this.packingQty,
      this.weightGradeA,
      this.finishedItem,
      this.dyeingQty,
      this.finishedItemGrb,
      this.isInitializing,
      this.getMachineStatus,
      this.handleSelectMachine,
      this.newMachines,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> a5bfa759 (fix: kondisi button finish process)
      this.onMachineChanged,
      this.reworkCategoryOption,
=======
>>>>>>> 0ea83b69 (fix: warning cross cutting, sewing)
=======
      this.reworkCategoryOption,
>>>>>>> 492187ba (fix: rework dyeing)
      this.handleItemQtyWarning});

  @override
  State<FormItems> createState() => _FormItemsState();
}

class _FormItemsState extends State<FormItems>
    with TickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  double beratLusin = 0;
  double gsm = 0;
  double beratGradeA = 0;
  double totalBerat = 0;
  late List<Map<String, dynamic>> _grades;
  TabController? _semiFinishedTabController;
  int _selectedSemiFinishedIndex = 0;
  final Map<int, TextEditingController> _packingQtyControllers = {};
  final Map<int, TextEditingController> _weightPerDozenControllers = {};
  final Map<int, TextEditingController> _gsmControllers = {};
  final Map<int, TextEditingController> _weightGradeAControllers = {};
  final Map<int, TextEditingController> _totalWeightControllers = {};
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> aa81da0a (fix: packing form)
  final Map<String, String?> _packingQtyWarnings = {};
  final List<String> _itemOrder = [];
=======
  final Map<dynamic, String?> _packingQtyWarnings = {};
<<<<<<< HEAD
<<<<<<< HEAD
>>>>>>> f5da8b07 (fix: warning selesai packing)
=======
  final List<String> _itemOrder = [];
>>>>>>> 23e18a8d (fix: selesai proses di sewing, sortir)
=======
  final List<String> _itemOrder = [];
>>>>>>> d25c7e0f (Feat/fase 2 (#37))

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();

    _grades = (widget.processData['grades'] ?? [])
        .map<Map<String, dynamic>>((e) => Map<String, dynamic>.from(e))
        .toList();
    _initGradeControllers();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final items = safeItems;

      if (items.isNotEmpty) {
        calculateLongHemmingWeight();
      }

      _syncGradesWithOptions();

      _initializeSemiFinishedTab();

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
          widget.processData,
        );
      }

      if (widget.label == 'Packing') {
        _validateAllPackingQty();
      }
    });

    final semiFinishedProducts = this.semiFinishedProducts;

    if (semiFinishedProducts.length > 1) {
      _semiFinishedTabController = TabController(
        length: semiFinishedProducts.length,
        vsync: this,
      );

      _semiFinishedTabController!.addListener(() {
        if (!_semiFinishedTabController!.indexIsChanging) {
          final selectedIndex = _semiFinishedTabController!.index;

          final semiFinishedProducts = this.semiFinishedProducts;

          setState(() {
            _selectedSemiFinishedIndex = selectedIndex;

            widget.handleChangeInput(
              'greige_item_id',
              semiFinishedProducts[selectedIndex]['id'],
            );

            widget.handleChangeInput(
              'nama_greige_item',
              semiFinishedProducts[selectedIndex]['name'],
            );

            widget.handleChangeInput(
              'sku_greige_item',
              semiFinishedProducts[selectedIndex]['code'],
            );
          });
        }
      });
    }
  }

  void _syncGradesWithOptions() {
    final List<Map<String, dynamic>> updated = [];

    for (int i = 0; i < widget.itemGradeOption.length; i++) {
      final grade = widget.itemGradeOption[i];

      final existing = _grades.firstWhere(
        (g) => g['item_grade_id'].toString() == grade['value'].toString(),
        orElse: () => {},
      );

      dynamic greigeItemId;

      if (i == 0) {
        greigeItemId = widget.processData['greige_item'] != null
            ? widget.processData['greige_item']['id']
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
        'item_grade_id': grade['value'],
        'unit_id': existing['unit_id'] ?? 1,
        'qty': existing['qty'] ?? '0',
        'notes': existing['notes'] ?? '',
        'greige_item_id': greigeItemId,
        'name': grade['label'] ?? ''
      });
    }

    setState(() {
      _grades = updated;
    });

    widget.handleChangeInput('grades', _grades);
  }

  void _initGradeControllers() {
    for (int i = 0; i < _grades.length; i++) {
      _ensureController(i);

      final qty = _grades[i]['qty']?.toString() ?? '0';

      widget.qtyItem[i].text = qty;
    }
  }

  void _ensureController(int index) {
    while (widget.qtyItem.length <= index) {
      widget.qtyItem.add(TextEditingController(text: '0'));
    }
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

    final beratLusin = parseInput(
      item['weight_per_dozen'],
    );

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

  void calculateBeratA(
    Map<String, dynamic> item,
  ) {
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
            (gradeItem) => gradeItem?['wo_item_id'] == woItemId,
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

  double parseSafe(dynamic val) {
    if (val == null) return 0;

    String str = val.toString().trim();

    if (str.isEmpty) return 0;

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
=======
>>>>>>> b69cbd78 (fix: finish packing ambil stok)
  List<Map<String, dynamic>> _packingGradeAStocksForItem(
    Map<String, dynamic> item,
  ) {
    final rawStocks = widget.woData['packing_grade_a_stocks'] ??
        widget.processData['packing_grade_a_stocks'] ??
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

  bool get hasPackingGradeAStocks {
    final rawStocks = widget.woData['packing_grade_a_stocks'] ??
        widget.processData['packing_grade_a_stocks'] ??
        widget.data?['packing_grade_a_stocks'];
    return rawStocks is List && rawStocks.isNotEmpty;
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
>>>>>>> 93396702 (fix: keterangan ambil stok)
=======
>>>>>>> b69cbd78 (fix: finish packing ambil stok)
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

  void _initializeSemiFinishedTab() {
    final semiFinishedProducts = this.semiFinishedProducts;

    // dispose controller lama
    _semiFinishedTabController?.dispose();
    _semiFinishedTabController = null;

    if (semiFinishedProducts.length > 1) {
      _semiFinishedTabController = TabController(
        length: semiFinishedProducts.length,
        vsync: this,
      );

      _semiFinishedTabController!.addListener(() {
        if (!_semiFinishedTabController!.indexIsChanging) {
          final selectedIndex = _semiFinishedTabController!.index;

          final semiFinishedProducts = this.semiFinishedProducts;

          setState(() {
            _selectedSemiFinishedIndex = selectedIndex;

            widget.handleChangeInput(
              'greige_item_id',
              semiFinishedProducts[selectedIndex]['id'],
            );

            widget.handleChangeInput(
              'nama_greige_item',
              semiFinishedProducts[selectedIndex]['name'],
            );

            widget.handleChangeInput(
              'sku_greige_item',
              semiFinishedProducts[selectedIndex]['code'],
            );
          });
        }
      });
    }

    if (semiFinishedProducts.isNotEmpty) {
      widget.handleChangeInput(
        'greige_item_id',
        semiFinishedProducts[0]['id'],
      );

      widget.handleChangeInput(
        'nama_greige_item',
        semiFinishedProducts[0]['name'],
      );

      widget.handleChangeInput(
        'sku_greige_item',
        semiFinishedProducts[0]['code'],
      );
    }
  }

  Map<String, dynamic>? get selectedSemiFinishedItem {
    final semiFinishedProducts = this.semiFinishedProducts;

    if (semiFinishedProducts.isEmpty) {
      return null;
    }

    final selectedIndex =
        _selectedSemiFinishedIndex >= semiFinishedProducts.length
            ? 0
            : _selectedSemiFinishedIndex;

    return semiFinishedProducts[selectedIndex];
  }

  bool get isLoadingSemiFinished {
    return widget.isInitializing == true;
  }

  List<dynamic> get semiFinishedProducts {
    if (widget.label == 'Dyeing') {
      return (widget.processData['semifinished_products'] ?? [])
          .where((item) => item != null)
          .toList();
    }

    final items = widget.processData['items'] ?? [];

    return items
        .map((item) => item['semifinished_product'])
        .where((item) => item != null)
        .toList();
  }

  @override
  void didUpdateWidget(covariant FormItems oldWidget) {
    super.didUpdateWidget(oldWidget);

    final oldItems = (oldWidget.processData['items'] ?? [])
        .map((item) => item['semifinished_product'])
        .where((item) => item != null)
        .toList();

    final newItems = (widget.processData['items'] ?? [])
        .map((item) => item['semifinished_product'])
        .where((item) => item != null)
        .toList();

    if (oldItems.toString() != newItems.toString()) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _initializeSemiFinishedTab();
      });
    }
  }

  String? _validatePackingQty(Map<String, dynamic> item) {
    final sortingQty = getSortingGradeQty(
      item,
      widget.processData,
    );

    final gradeA = parseInput(sortingQty['grade_a']);
    final packingQty = parseInput(item['qty']);

    if (gradeA <= 0) {
      return null;
    }

    final lowerLimit = gradeA * 0.90;
    final upperLimit = gradeA * 1.10;

    if (packingQty < lowerLimit || packingQty > upperLimit) {
      final differencePercent = ((packingQty - gradeA) / gradeA) * 100;

      return 'Qty packing ${packingQty < gradeA ? 'kurang' : 'lebih'} '
          '${differencePercent.abs().toStringAsFixed(2)}% dari Grade A sortir '
          '(Batas: ${formatNumber(lowerLimit)} – '
          '${formatNumber(upperLimit)})';
    }

    return null;
  }

  void _validateAllPackingQty() {
    bool hasWarning = false;

    for (final item in safeItems) {
      final warning = _validatePackingQty(item);
<<<<<<< HEAD
<<<<<<< HEAD
      _packingQtyWarnings[_itemKey(item)] = warning;
=======
      _packingQtyWarnings[item['id']] = warning;
>>>>>>> f5da8b07 (fix: warning selesai packing)
=======
      _packingQtyWarnings[_itemKey(item)] = warning;
>>>>>>> aa81da0a (fix: packing form)

      if (warning != null) {
        hasWarning = true;
      }
    }

<<<<<<< HEAD
<<<<<<< HEAD
    widget.handleItemQtyWarning?.call(hasWarning && !hasPackingGradeAStocks);
=======
    widget.handleItemQtyWarning?.call(hasWarning);
>>>>>>> f5da8b07 (fix: warning selesai packing)
=======
    widget.handleItemQtyWarning?.call(hasWarning && !hasPackingGradeAStocks);
>>>>>>> b69cbd78 (fix: finish packing ambil stok)
  }

  Widget _buildPackingQtyWarning(String warning) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.orange.shade200,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.warning_amber_rounded,
            color: Colors.orange.shade700,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              warning,
              style: TextStyle(
                color: Colors.orange.shade900,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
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

      for (final gradeItem in gradeItems) {
        if (gradeItem is! Map) continue;
        if (gradeItem['wo_item_id'] != woItemId) continue;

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
            (gradeItem) => gradeItem?['wo_item_id'] == woItemId,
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

  List<Map<String, dynamic>> get safeItems {
    final raw = widget.form['items'];

    if (raw is List) {
      final items = raw
          .whereType<Map>()
          .map((item) => Map<String, dynamic>.from(item))
          .toList();

      for (final item in items) {
        final key = _itemKey(item);
        if (!_itemOrder.contains(key)) {
          _itemOrder.add(key);
        }
      }

      final orderIndex = {
        for (var i = 0; i < _itemOrder.length; i++) _itemOrder[i]: i,
      };

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> cae2ded8 (fix: sortir)
      final workOrderItems = widget.processData['work_orders']?['items'];
      final workOrderIndex = <String, int>{};
      if (workOrderItems is List) {
        for (var i = 0; i < workOrderItems.length; i++) {
          final woItem = workOrderItems[i];
          if (woItem is Map && woItem['id'] != null) {
            workOrderIndex[woItem['id'].toString()] = i;
          }
        }
      }

<<<<<<< HEAD
      items.sort(
        (a, b) {
          final aWoIndex = workOrderIndex[a['wo_item_id']?.toString()];
          final bWoIndex = workOrderIndex[b['wo_item_id']?.toString()];

          if (aWoIndex != null || bWoIndex != null) {
            return (aWoIndex ?? workOrderIndex.length)
                .compareTo(bWoIndex ?? workOrderIndex.length);
          }

          return (orderIndex[_itemKey(a)] ?? orderIndex.length)
              .compareTo(orderIndex[_itemKey(b)] ?? orderIndex.length);
        },
=======
      items.sort(
        (a, b) => (orderIndex[_itemKey(a)] ?? orderIndex.length)
            .compareTo(orderIndex[_itemKey(b)] ?? orderIndex.length),
>>>>>>> 23e18a8d (fix: selesai proses di sewing, sortir)
=======
      items.sort(
        (a, b) {
          final aWoIndex = workOrderIndex[a['wo_item_id']?.toString()];
          final bWoIndex = workOrderIndex[b['wo_item_id']?.toString()];

          if (aWoIndex != null || bWoIndex != null) {
            return (aWoIndex ?? workOrderIndex.length)
                .compareTo(bWoIndex ?? workOrderIndex.length);
          }

          return (orderIndex[_itemKey(a)] ?? orderIndex.length)
              .compareTo(orderIndex[_itemKey(b)] ?? orderIndex.length);
        },
>>>>>>> cae2ded8 (fix: sortir)
=======
      items.sort(
        (a, b) => (orderIndex[_itemKey(a)] ?? orderIndex.length)
            .compareTo(orderIndex[_itemKey(b)] ?? orderIndex.length),
>>>>>>> d25c7e0f (Feat/fase 2 (#37))
      );

      return items;
    }

    return [];
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 23e18a8d (fix: selesai proses di sewing, sortir)
=======
>>>>>>> d25c7e0f (Feat/fase 2 (#37))
  String _itemKey(Map<String, dynamic> item) {
    final id = item['id'];
    if (id != null) return 'id:$id';

    return 'wo:${item['wo_item_id']}|item:${item['item_id']}';
  }

<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> dd7ae319 (fix: sortir)
=======
>>>>>>> 23e18a8d (fix: selesai proses di sewing, sortir)
=======
>>>>>>> d25c7e0f (Feat/fase 2 (#37))
  double _gradeAQty(Map gradeItem) {
    return parseInput(gradeItem['qty']) +
        parseInput(gradeItem['qty_in']) -
        parseInput(gradeItem['qty_out']);
  }

  double get totalGradeASorting {
    final grades = widget.processData?['sorting']?['grades'] ?? [];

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
    final grades = widget.processData?['sorting']?['grades'] ?? [];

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
    final items = widget.processData?['items'] ?? widget.form['items'] ?? [];

    double total = 0;

    for (final item in items) {
      total += parseInput(item['qty']);
    }

    return total;
  }

  double get totalWeightGradeAAll {
    final items = widget.processData?['items'] ?? widget.form['items'] ?? [];

    double total = 0;

    for (final item in items) {
      total += parseInput(item['weight_grade_a']);
    }

    return total;
  }

  double get totalWeightAll {
    final items = widget.processData?['items'] ?? widget.form['items'] ?? [];

    double total = 0;

    for (final item in items) {
      total += parseInput(item['total_weight']);
    }

    return total;
  }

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

  void _selectDyeingReworkCategory() {
    final options = List<Map<String, dynamic>>.from(
      widget.reworkCategoryOption ?? [],
    );

    if (options.isEmpty) {
      showAlertDialog(
        context: context,
        title: 'Kategori Rework Tidak Tersedia',
        message: 'Saat ini tidak ada kategori rework yang tersedia.',
      );
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: true,
      useSafeArea: true,
      builder: (context) {
        return SelectDialog(
          label: 'Kategori Rework',
          options: options,
          selected: widget.form?['rework_category']?.toString() ?? '',
          handleChangeValue: (e) {
            final value = e['value']?.toString();

            setState(() {
              widget.form?['rework_category'] = value;
              widget.form?['rework_type'] = [];
              widget.form?['rework_method'] = [];
            });

            widget.handleChangeInput?.call('rework_category', value);
            widget.handleChangeInput?.call('rework_type', []);
            widget.handleChangeInput?.call('rework_method', []);
          },
        );
      },
    );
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
    widget.handleChangeInput?.call(fieldName, values);
  }

  String _getReworkCategoryLabel(String? categoryValue) {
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

  bool _isReworkCategoryValue(String value) {
    final options = List<Map<String, dynamic>>.from(
      widget.reworkCategoryOption ?? [],
    );

    if (options.any((option) => option['value']?.toString() == value)) {
      return true;
    }

    return value == 'toping' || value == 'perbaikan';
  }

  List<Map<String, dynamic>> _getDyeingReworkTypeOptions() {
    final result = <Map<String, dynamic>>[];
    final categoryValue = widget.form?['rework_category']?.toString();

    if (categoryValue != 'perbaikan') {
      return result;
    }

    final existingCategories = List<Map<String, dynamic>>.from(
      widget.processData['rework_categories'] ?? [],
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

    final category = _selectedDyeingReworkCategory;

    final children = List<Map<String, dynamic>>.from(
      category?['children'] ?? [],
    );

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
      widget.processData['rework_categories'] ?? [],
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

  Widget _buildDyeingReworkMethods(String typeValue) {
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

  Widget _buildDyeingReworkForm() {
    final categoryValue = widget.form?['rework_category']?.toString();
    final category = _selectedDyeingReworkCategory;
    final categoryLabel = category?['label']?.toString() ??
        _getReworkCategoryLabel(categoryValue);
    final typeOptions = _getDyeingReworkTypeOptions();
    final selectedTypes = List<String>.from(
      widget.form?['rework_type'] ?? [],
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
              onTap: _selectDyeingReworkCategory,
              selectedLabel: categoryLabel,
              selectedValue: categoryValue ?? '',
              required: true,
            ),
          ),
          if (isPerbaikan) ...[
            const SizedBox(height: 16),
            Expanded(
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
                                    widget.form?['rework_method'] = [];
                                    widget.handleChangeInput?.call(
                                      'rework_method',
                                      [],
                                    );
                                  }
                                });
                              },
                            ),
                            if (isSelected)
                              _buildDyeingReworkMethods(typeValue),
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

  @override
  void dispose() {
    _semiFinishedTabController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final semiFinishedProducts = this.semiFinishedProducts;
    final items =
        (widget.form['items'] is List) ? safeItems : <Map<String, dynamic>>[];

    // Keep the shared form payload in the same stable order used by the UI.
    // This prevents index-based callbacks in Sewing and Sorting from targeting
    // a different item after the parent receives refreshed process data.
    if (widget.form['items'] is List) {
      widget.form['items'] = items;
    }

    final woItems = widget.processData['work_orders']?['items'];

    String getSpkNo(Map<String, dynamic> item) {
      final woItemId = item['wo_item_id'];
      final itemCode = item['finished_product']?['code'];

      if (woItems == null || woItems is! List) {
        return woItemId?.toString() ?? '-';
      }

      final matched = woItems.cast<Map<String, dynamic>>().firstWhere(
            (e) => e['id'] == woItemId && e['item_code'] == itemCode,
            orElse: () => <String, dynamic>{},
          );

      return matched['spk_no']?.toString() ?? woItemId?.toString() ?? '-';
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Row(
          children: [
            if (widget.id == null)
              Expanded(
                child: TemplateCard(
                  title: 'Work Order',
                  icon: Icons.description_outlined,
                  child: SelectForm(
                    label: 'Work Order',
                    onTap: () => widget.handleSelectWo(),
                    selectedLabel: widget.form['no_wo'] ?? '',
                    selectedValue: widget.form['wo_id']?.toString() ?? '',
                    required: true,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Work Order wajib dipilih';
                      }
                      return null;
                    },
                  ),
                ),
              ),
          ].separatedBy(CustomTheme().hGap('xl')),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.id != null)
              Expanded(
                child: TemplateCard(
                    title: 'Work Order',
                    icon: Icons.description_outlined,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Work Order'),
                        Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 16,
                            horizontal: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  widget.data != null
                                      ? '${widget.data['wo_no']}'
                                      : '-',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ].separatedBy(CustomTheme().vGap('lg')),
                    )),
              ),
            if (widget.data != null &&
                (widget.label != 'Dyeing' &&
                    widget.label != 'Press' &&
                    widget.label != 'Tumbler' &&
<<<<<<< HEAD
<<<<<<< HEAD
                    widget.label != 'Long Slitting' &&
=======
>>>>>>> 26308054 (feat: multi mesin dyeing - long slitting)
=======
                    widget.label != 'Long Slitting' &&
>>>>>>> 492187ba (fix: rework dyeing)
                    widget.label != 'Long Hemming' &&
                    widget.label != 'Cross Cutting' &&
                    widget.label != 'Sewing' &&
                    widget.label != 'Embroidery' &&
                    widget.label != 'Printing' &&
                    widget.label != 'Sorting' &&
                    widget.label != 'Packing'))
              Expanded(
                child: TemplateCard(
                    title: 'Mesin',
                    icon: Icons.local_laundry_service_outlined,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Mesin'),
                        Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 16,
                            horizontal: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  widget.data != null
                                      ? '${widget.processData['machine']['code']} ${widget.processData['machine']['name']}'
                                      : '-',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ].separatedBy(CustomTheme().vGap('lg')),
                    )),
              ),
            if (widget.data != null &&
                widget.label != 'Dyeing' &&
                widget.label != 'Long Hemming' &&
                widget.label != 'Cross Cutting' &&
                widget.label != 'Sewing' &&
                widget.label != 'Embroidery' &&
                widget.label != 'Printing' &&
                widget.label != 'Sorting' &&
                widget.label != 'Packing')
              Expanded(
                child: WeightSection(
                  form: widget.form,
                  controller: widget.weight,
                  warning: widget.weightWarning,
                  onChange: (val) {
                    widget.handleChangeInput('weight', val);
                  },
                  onValidate: (val) {
                    widget.validateWeight(val);
                  },
                ),
              ),
            if (widget.data != null &&
                widget.withItemGrade == false &&
                widget.label == 'Dyeing' &&
                widget.label != 'Packing' &&
                widget.label != 'Press' &&
                widget.label != 'Tumbler' &&
                widget.label != 'Stenter' &&
                widget.label != 'Long Slitting')
              QtyWeightSection(
                form: widget.form,
                label: widget.label,
                withItemGrade: widget.withItemGrade,
                withQtyAndWeight: widget.withQtyAndWeight,
                forDyeing: widget.forDyeing,
                qty: widget.qty,
                dyeingQty: widget.dyeingQty,
                weightGood: widget.weightGood,
                weightDefect: widget.weightDefect,
                qtyWarning: widget.qtyWarning,
                weightWarning: widget.weightWarning,
                onChange: widget.handleChangeInput,
                validateQty: widget.validateQty,
                validateWeight: widget.validateWeight,
                calculateLongHemmingWeight: calculateLongHemmingWeight,
              ),
          ].separatedBy(CustomTheme().hGap('xl')),
        ),
        if (widget.data != null &&
            (widget.label == 'Dyeing' ||
                widget.label == 'Press' ||
                widget.label == 'Tumbler' ||
                widget.label == 'Long Slitting' ||
                widget.label == 'Long Hemming' ||
                widget.label == 'Cross Cutting' ||
                widget.label == 'Sewing'))
          TemplateCard(
            title: 'Mesin',
            icon: Icons.local_laundry_service_outlined,
            child: MachineEditSection(
              data: widget.processData,
              form: widget.form,
              getMachineStatus: widget.getMachineStatus,
              handleSelectMachine: widget.handleSelectMachine,
              newMachines: widget.newMachines ?? [],
              withAddMachine: false,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
              columns: 2,
=======
>>>>>>> a5bfa759 (fix: kondisi button finish process)
=======
              columns: 2,
>>>>>>> 23e18a8d (fix: selesai proses di sewing, sortir)
=======
              columns: 2,
>>>>>>> d25c7e0f (Feat/fase 2 (#37))
              onMachineChanged: widget.onMachineChanged,
            ),
          ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.data != null &&
                (widget.label == 'Long Hemming' ||
                    widget.label == 'Cross Cutting' ||
                    widget.label == 'Sewing') &&
                widget.withItemGrade == false &&
                widget.label != 'Packing' &&
                widget.label != 'Press' &&
                widget.label != 'Tumbler' &&
                widget.label != 'Stenter' &&
                widget.label != 'Long Slitting' &&
                widget.label != 'Embroidery' &&
                widget.label != 'Printing' &&
<<<<<<< HEAD
<<<<<<< HEAD
                widget.label != 'Sorting')
=======
                widget.label != 'Sorting' &&
                widget.label != 'Warping' &&
                widget.label != 'Sizing' &&
                widget.label != 'Weaving' &&
                widget.label != 'Shearing')
>>>>>>> 7fd183df (feat: create and finish warping, weaving)
=======
                widget.label != 'Sorting')
>>>>>>> 6f05bd35 (merge to fase 2  (#27))
              if (isLoadingSemiFinished)
                Expanded(
                  child: SizedBox(
                    height: 120,
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
                )
              else if (widget.label == 'Long Hemming')
                LongHemmingItemsWeightSection(
                  items: items,
                  data: widget.processData['work_orders']?['items'],
                  onChange: (index, key, value) {
                    final items =
                        List<Map<String, dynamic>>.from(widget.form['items']);

                    items[index][key] = value;

                    widget.handleChangeInput('items', items);

                    calculateLongHemmingWeight();
                  },
                )
              else
                ProcessItemsQtySection(
                  label: widget.label,
                  items: items,
                  data: widget.processData['work_orders']?['items'],
                  onChange: (index, key, value) {
                    final items = List<Map<String, dynamic>>.from(
                      widget.form['items'],
                    );

                    items[index][key] = value;

                    widget.handleChangeInput(
                      'items',
                      items,
                    );

                    if (key == 'qty') {
                      bool hasWarning = false;

                      final workOrders =
                          widget.processData['work_orders']?['items'];

                      if (workOrders is List) {
                        for (final item in items) {
                          final woItemId = item['wo_item_id'];
                          final itemCode = item['finished_product']?['code'];

                          Map<String, dynamic>? matched;

                          for (final raw in workOrders) {
                            if (raw is! Map) continue;

                            if (raw['id'].toString() == woItemId?.toString() &&
                                raw['item_code'].toString() ==
                                    itemCode?.toString()) {
                              matched = Map<String, dynamic>.from(raw);
                              break;
                            }
                          }

                          if (matched == null) continue;

                          final referenceQty = double.tryParse(
                                matched['qty']?.toString() ?? '0',
                              ) ??
                              0;

                          final inputQty = double.tryParse(
                                item['qty']?.toString() ?? '0',
                              ) ??
                              0;

                          if (referenceQty <= 0) continue;

                          final lowerLimit = referenceQty * 0.90;
                          final upperLimit = referenceQty * 1.10;

                          if (inputQty < lowerLimit || inputQty > upperLimit) {
                            hasWarning = true;
                            break;
                          }
                        }
                      }

                      widget.handleItemQtyWarning?.call(hasWarning);
                    }
                  },
                ),
            if (widget.label != 'Long Hemming' &&
                widget.label != 'Cross Cutting' &&
                widget.label != 'Sewing' &&
                widget.label != 'Press' &&
                widget.label != 'Tumbler' &&
                widget.label != 'Stenter' &&
                widget.label != 'Long Slitting' &&
                widget.label != 'Embroidery' &&
                widget.label != 'Printing' &&
                widget.label != 'Sorting' &&
                widget.label != 'Packing')
              if (isLoadingSemiFinished)
                Expanded(
                  child: SizedBox(
                    height: 120,
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
                )
              else if (semiFinishedProducts.isNotEmpty)
                Expanded(
                  child: TemplateCard(
                    title: 'Produk Setengah Jadi',
                    icon: Icons.inventory_2_outlined,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (_semiFinishedTabController != null)
                          TabBar(
                            tabAlignment: TabAlignment.start,
                            controller: _semiFinishedTabController,
                            isScrollable: true,
                            labelColor: Colors.black,
                            tabs: List.generate(
                              semiFinishedProducts.length,
                              (index) {
                                return Tab(
                                  text: semiFinishedProducts[index]['code']
                                          ?.toString()
                                          .split('-')
                                          .first ??
                                      'Item ${index + 1}',
                                );
                              },
                            ),
                          ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.white,
                            border: Border.all(
                              color: Colors.grey.shade200,
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    selectedSemiFinishedItem?['code'] ?? '-',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    selectedSemiFinishedItem?['name'] ?? '-',
                                    style: TextStyle(
                                      color: Colors.grey.shade700,
                                    ),
                                  ),
                                ],
                              ),
                              if ((selectedSemiFinishedItem?['spk_no'] ?? '')
                                  .toString()
                                  .isNotEmpty)
                                CustomBadge(
                                  status: 'Rework',
                                  title: selectedSemiFinishedItem?['spk_no'],
                                  rework: true,
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else if (widget.form['wo_id'] != null || widget.data != null)
                Expanded(
                  child: TemplateCard(
                    title: 'Produk Setengah Jadi',
                    icon: Icons.inventory_2_outlined,
                    child: const NoData(),
                  ),
                ),
          ].separatedBy(CustomTheme().hGap('xl')),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.label == 'Dyeing' &&
                widget.processData['rework'] == true)
              Expanded(
                child: TemplateCard(
                    title: 'Referensi Rework',
                    icon: Icons.replay_outlined,
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [_buildReworkReference()],
                        ),
                      ],
                    )),
              ),
          ].separatedBy(CustomTheme().hGap('xl')),
        ),
        if (widget.label == 'Dyeing' && widget.processData['rework'] == true)
          _buildDyeingReworkForm(),
        if (widget.form?['wo_id'] != null)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              if (widget.label == 'Sorting')
                SortingSection(
                  key: ValueKey(
                    'sorting-${widget.form['wo_id']}-${items.map((item) => item['id']).join('_')}',
                  ),
                  form: widget.form,
                  itemGradeOption: widget.itemGradeOption,
                  itemTypeOption: widget.itemTypeOption,
                  processData: widget.processData,
                  finishedItemGrb: widget.finishedItemGrb,
                  finishedItem: widget.finishedItem,
                  woData: widget.woData,
                  isInitializing: widget.isInitializing,
                  onQtyWarning: widget.handleItemQtyWarning,
                ),
              if (widget.label == 'Packing' && items.isNotEmpty)
                DefaultTabController(
                  key: ValueKey(
                    'packing-tabs-${widget.form['wo_id']}-${items.map((item) => item['id']).join('_')}',
                  ),
                  length: items.length,
                  child: Column(
                    children: [
                      Container(
                        height: 48,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 6),
                          child: TabBar(
                            isScrollable: true,
                            dividerColor: Colors.transparent,
                            labelColor: Colors.white,
                            unselectedLabelColor: Colors.black,
                            indicatorColor: Colors.white,
                            indicator: BoxDecoration(
                              color: Colors.blue[800],
                              borderRadius: BorderRadius.circular(6),
                            ),
                            tabAlignment: TabAlignment.start,
                            tabs: [
                              for (int index = 0;
                                  index < safeItems.length;
                                  index++)
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 4,
                                    horizontal: 8,
                                  ),
                                  child: Tab(
                                    text: (safeItems[index]['code'] ??
                                            safeItems[index]
<<<<<<< HEAD
<<<<<<< HEAD
                                                    ['semifinished_product']
                                                ?['code'] ??
                                            safeItems[index]['finished_product']
                                                ?['code'] ??
=======
                                                ['semifinished_product']?['code'] ??
                                            safeItems[index]
                                                ['finished_product']?['code'] ??
>>>>>>> 315dbb9f (fix: material di tab)
=======
                                                ['semifinished_product']?['code'] ??
                                            safeItems[index]
                                                ['finished_product']?['code'] ??
>>>>>>> 143fc05c (long hemming - packing (#36))
                                            safeItems[index]['item_code'] ??
                                            'Item ${index + 1}')
                                        .toString(),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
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
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 1ae4f78e (fix: stok di packing)
                      Builder(
                        builder: (context) {
                          final tabController =
                              DefaultTabController.of(context);
                          return AnimatedBuilder(
                            animation: tabController,
                            builder: (context, _) {
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> aa81da0a (fix: packing form)
                              // Use the same list instance that is stored in
                              // widget.form. Calling safeItems() here creates
                              // fresh map copies, so editing those copies does
                              // not update the value used by validation.
                              final item = items[tabController.index];
<<<<<<< HEAD
                              final itemId = item['id'];
                              final itemKey = _itemKey(item);
=======
                      SizedBox(
                        height: 520,
                        child: TabBarView(
                          children: (safeItems).map<Widget>((item) {
                            final itemId = item['id'];
>>>>>>> f5da8b07 (fix: warning selesai packing)
=======
                              final item = safeItems[tabController.index];
                              final itemId = item['id'];
>>>>>>> 1ae4f78e (fix: stok di packing)
=======
                              final itemId = item['id'];
                              final itemKey = _itemKey(item);
>>>>>>> aa81da0a (fix: packing form)

                              _packingQtyControllers.putIfAbsent(
                                itemId,
                                () => TextEditingController(
                                  text: item['qty']?.toString() ?? '0',
                                ),
                              );

                              _weightPerDozenControllers.putIfAbsent(
                                itemId,
                                () => TextEditingController(
                                  text: item['weight_per_dozen']?.toString() ??
                                      '0',
                                ),
                              );

                              _gsmControllers.putIfAbsent(
                                itemId,
                                () => TextEditingController(
                                  text: item['gsm']?.toString() ?? '0',
                                ),
                              );

                              _weightGradeAControllers.putIfAbsent(
                                itemId,
                                () => TextEditingController(
                                  text:
                                      item['weight_grade_a']?.toString() ?? '0',
                                ),
                              );

                              _totalWeightControllers.putIfAbsent(
                                itemId,
                                () => TextEditingController(
                                  text: item['total_weight']?.toString() ?? '0',
                                ),
                              );

                              final sortingQty = getSortingGradeQty(
                                item,
                                widget.processData,
                              );
                              final totalPerbaikan = getTotalPerbaikanPerItem(
                                item,
                                widget.processData,
                              );
<<<<<<< HEAD
<<<<<<< HEAD
                              final gradeAAdditionalQty =
                                  getPackingGradeAAdditionalQty(item);
=======
>>>>>>> 1ae4f78e (fix: stok di packing)
=======
                              final gradeAAdditionalQty =
                                  getPackingGradeAAdditionalQty(item);
>>>>>>> 93396702 (fix: keterangan ambil stok)

                              final packingId = widget.processData?['id'] ??
                                  widget.data?['id'] ??
                                  widget.id;

                              return TemplateCard(
                                title: 'Material',
                                icon: Icons.inventory_2_outlined,
                                child: Column(
                                  children: [
                                    Container(
                                      width: double.infinity,
                                      padding: EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade50,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                item['finished_product']
                                                        ?['code'] ??
                                                    '-',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              SizedBox(height: 4),
                                              Text(
                                                item['finished_product']
                                                        ?['name'] ??
                                                    '-',
                                              ),
                                            ],
                                          ),
                                          CustomBadge(
                                            status: 'Rework',
                                            title: getSpkNo(item),
                                            rework: true,
                                          ),
                                        ],
                                      ),
<<<<<<< HEAD
                                    ),
                                    _buildPackingGradeAStockUsage(item),
                                    Container(
                                      width: double.infinity,
                                      padding: EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: Colors.blue.shade50,
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: Colors.blue.shade100,
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Column(
                                              children: [
                                                Text(
                                                  'Grade A',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                SizedBox(height: 4),
                                                Text(
                                                  formatNumber(
                                                      sortingQty['grade_a']),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Column(
                                              children: [
                                                Text(
                                                  'Grade B',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                SizedBox(height: 4),
                                                Text(
                                                  formatNumber(
                                                      sortingQty['grade_b']),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Column(
                                              children: [
                                                Text(
                                                  'Tipe BS',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                SizedBox(height: 4),
                                                Text(
                                                  formatNumber(
                                                    sortingQty['grade_bs'],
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
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                SizedBox(height: 4),
                                                Text(
                                                  formatNumber(totalPerbaikan),
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.orange,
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
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                SizedBox(height: 4),
                                                Text(
                                                  formatNumber(
                                                    parseInput(
                                                          sortingQty['grade_a'],
                                                        ) +
                                                        parseInput(
                                                          sortingQty['grade_b'],
                                                        ) +
                                                        parseInput(
                                                          sortingQty[
                                                              'grade_bs'],
                                                        ) +
                                                        totalPerbaikan,
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  PackingNumberForm(
                                                    label:
                                                        'Total Packing (PCS)',
                                                    controller:
                                                        _packingQtyControllers[
                                                            itemId]!,
                                                    onChanged: (value) {
                                                      setState(() {
                                                        item['qty'] = value;

                                                        calculateBeratA(item);
                                                        calculateTotalBerat(
                                                          item,
                                                          widget.processData,
                                                        );

                                                        _validateAllPackingQty();
                                                      });
                                                    },
                                                  ),
                                                  const SizedBox(height: 6),
                                                  Text(
                                                    'Tambahan Grade A +${formatNumber(gradeAAdditionalQty)} PCS',
                                                    style: TextStyle(
                                                      color: Colors.grey[600],
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Expanded(
                                              child: PackingNumberForm(
                                                label: 'Berat per Lusin (KG)',
                                                controller:
                                                    _weightPerDozenControllers[
                                                        itemId]!,
                                                onChanged: (value) {
                                                  setState(() {
                                                    item['weight_per_dozen'] =
                                                        value;

                                                    calculateGsm(item);
                                                    calculateBeratA(item);
                                                    calculateTotalBerat(
                                                      item,
                                                      widget.processData,
                                                    );
                                                  });
                                                },
                                              ),
                                            ),
                                          ].separatedBy(
                                            CustomTheme().hGap('xl'),
                                          ),
                                        ),
<<<<<<< HEAD
                                        if (_packingQtyWarnings[itemKey] !=
                                            null)
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(top: 8),
                                            child: _buildPackingQtyWarning(
                                              _packingQtyWarnings[itemKey]!,
                                            ),
                                          ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: TextForm(
                                            label: 'Gramasi (GSM)',
                                            isDisabled: true,
                                            controller: _gsmControllers[itemId],
                                          ),
                                        ),
                                        Expanded(
                                          child: TextForm(
                                            label: 'Berat Grade A (KG)',
                                            isDisabled: true,
                                            controller:
                                                _weightGradeAControllers[
                                                    itemId],
                                          ),
                                        ),
                                        Expanded(
                                          child: TextForm(
                                            label: 'Total Berat (KG)',
                                            isDisabled: true,
                                            controller:
                                                _totalWeightControllers[itemId],
                                          ),
                                        ),
                                      ].separatedBy(
                                        CustomTheme().hGap('xl'),
                                      ),
                                    ),
<<<<<<< HEAD
                                    PackingGradeASourceSection(
                                      key: ValueKey(
                                        'packing-grade-a-${widget.form['wo_id']}-$itemId',
                                      ),
                                      initialUsages:
                                          (item['grade_a_stock_usages'] is List)
                                              ? (item['grade_a_stock_usages']
                                                      as List)
                                                  .whereType<Map>()
                                                  .map((row) =>
                                                      Map<String, dynamic>.from(
                                                          row))
                                                  .toList()
                                              : const [],
                                      itemId: item['semifinished_product_id'] ??
                                          item['item_id'],
                                      excludeWoId: widget.data?['wo_id'] ??
                                          widget.form?['wo_id'],
                                      packingId: packingId,
                                      onRowsChanged: (rows) {
                                        item['grade_a_stock_usages'] = rows;
                                        final formItems = widget.form['items'];
                                        if (formItems is List) {
                                          final formItem = formItems
                                              .whereType<Map>()
                                              .firstWhere(
                                                (value) =>
                                                    value['id']?.toString() ==
                                                    item['id']?.toString(),
                                                orElse: () =>
                                                    <String, dynamic>{},
                                              );
                                          if (formItem.isNotEmpty) {
                                            formItem['grade_a_stock_usages'] =
                                                rows;
                                          }
                                        }
                                        widget.handleChangeInput(
                                          'items',
                                          widget.form['items'],
                                        );
                                      },
                                      onExceededChanged:
                                          widget.handleItemQtyWarning,
                                    ),
                                  ].separatedBy(
                                    CustomTheme().vGap('xl'),
=======
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
=======
                                    ),
                                    Container(
                                      width: double.infinity,
                                      padding: EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: Colors.blue.shade50,
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: Colors.blue.shade100,
                                        ),
                                      ),
                                      child: Row(
>>>>>>> 1ae4f78e (fix: stok di packing)
                                        children: [
                                          Expanded(
                                            child: Column(
                                              children: [
                                                Text(
                                                  'Grade A',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                SizedBox(height: 4),
                                                Text(
                                                  formatNumber(
                                                      sortingQty['grade_a']),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Column(
                                              children: [
                                                Text(
                                                  'Grade B',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                SizedBox(height: 4),
                                                Text(
                                                  formatNumber(
                                                      sortingQty['grade_b']),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: Column(
                                              children: [
                                                Text(
                                                  'Tipe BS',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                SizedBox(height: 4),
                                                Text(
                                                  formatNumber(
                                                    sortingQty['grade_bs'],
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
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                SizedBox(height: 4),
                                                Text(
                                                  formatNumber(totalPerbaikan),
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.orange,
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
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                SizedBox(height: 4),
                                                Text(
                                                  formatNumber(
                                                    parseInput(
                                                          sortingQty['grade_a'],
                                                        ) +
                                                        parseInput(
                                                          sortingQty['grade_b'],
                                                        ) +
                                                        parseInput(
                                                          sortingQty[
                                                              'grade_bs'],
                                                        ) +
                                                        totalPerbaikan,
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  PackingNumberForm(
                                                    label:
                                                        'Total Packing (PCS)',
                                                    controller:
                                                        _packingQtyControllers[
                                                            itemId]!,
                                                    onChanged: (value) {
                                                      setState(() {
                                                        item['qty'] = value;

                                                        calculateBeratA(item);
                                                        calculateTotalBerat(
                                                          item,
                                                          widget.processData,
                                                        );

                                                        _validateAllPackingQty();
                                                      });
                                                    },
                                                  ),
                                                  const SizedBox(height: 6),
                                                  Text(
                                                    'Tambahan Grade A +${formatNumber(gradeAAdditionalQty)} PCS',
                                                    style: TextStyle(
                                                      color: Colors.grey[600],
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Expanded(
                                              child: PackingNumberForm(
                                                label: 'Berat per Lusin (KG)',
                                                controller:
                                                    _weightPerDozenControllers[
                                                        itemId]!,
                                                onChanged: (value) {
                                                  setState(() {
                                                    item['weight_per_dozen'] =
                                                        value;

                                                    calculateGsm(item);
                                                    calculateBeratA(item);
                                                    calculateTotalBerat(
                                                      item,
                                                      widget.processData,
                                                    );
                                                  });
                                                },
                                              ),
                                            ),
                                          ].separatedBy(
                                            CustomTheme().hGap('xl'),
                                          ),
                                        ),
<<<<<<< HEAD
                                    ],
>>>>>>> f5da8b07 (fix: warning selesai packing)
=======
                                        if (_packingQtyWarnings[itemId] != null)
=======
                                        if (_packingQtyWarnings[itemKey] != null)
>>>>>>> aa81da0a (fix: packing form)
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(top: 8),
                                            child: _buildPackingQtyWarning(
                                              _packingQtyWarnings[itemKey]!,
                                            ),
                                          ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: TextForm(
                                            label: 'Gramasi (GSM)',
                                            isDisabled: true,
                                            controller: _gsmControllers[itemId],
                                          ),
                                        ),
                                        Expanded(
                                          child: TextForm(
                                            label: 'Berat Grade A (KG)',
                                            isDisabled: true,
                                            controller:
                                                _weightGradeAControllers[
                                                    itemId],
                                          ),
                                        ),
                                        Expanded(
                                          child: TextForm(
                                            label: 'Total Berat (KG)',
                                            isDisabled: true,
                                            controller:
                                                _totalWeightControllers[itemId],
                                          ),
                                        ),
                                      ].separatedBy(
                                        CustomTheme().hGap('xl'),
                                      ),
                                    ),
                                    PackingGradeASourceSection(
                                      key: ValueKey(
                                        'packing-grade-a-${widget.form['wo_id']}-$itemId',
                                      ),
                                      initialUsages:
                                          (item['grade_a_stock_usages'] is List)
                                              ? (item['grade_a_stock_usages']
                                                      as List)
                                                  .whereType<Map>()
                                                  .map((row) =>
                                                      Map<String, dynamic>.from(
                                                          row))
                                                  .toList()
                                              : const [],
                                      itemId: item['semifinished_product_id'] ??
                                          item['item_id'],
                                      excludeWoId: widget.data?['wo_id'] ??
                                          widget.form?['wo_id'],
                                      packingId: packingId,
                                      onRowsChanged: (rows) {
                                        item['grade_a_stock_usages'] = rows;
                                        final formItems = widget.form['items'];
                                        if (formItems is List) {
                                          final formItem = formItems
                                              .whereType<Map>()
                                              .firstWhere(
                                                (value) =>
                                                    value['id']?.toString() ==
                                                    item['id']?.toString(),
                                                orElse: () =>
                                                    <String, dynamic>{},
                                              );
                                          if (formItem.isNotEmpty) {
                                            formItem['grade_a_stock_usages'] =
                                                rows;
                                          }
                                        }
                                        widget.handleChangeInput(
                                          'items',
                                          widget.form['items'],
                                        );
                                      },
                                      onExceededChanged:
                                          widget.handleItemQtyWarning,
                                    ),
                                  ].separatedBy(
                                    CustomTheme().vGap('xl'),
>>>>>>> 1ae4f78e (fix: stok di packing)
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ].separatedBy(
                      CustomTheme().vGap('xl'),
                    ),
                  ),
                ),
              AttachmentPicker(
                attachments: widget.allAttachments,
                onAddAttachment: (source) =>
                    widget.handlePickAttachments(source),
                onDeleteAttachment: widget.handleDeleteAttachment,
                onPreviewImage: (isNew, filePath) {
                  widget.showImageDialog(context, isNew, filePath);
                },
              ),
              NoteEditor(
                controller: widget.note,
                formKey: 'notes',
                label: 'Catatan',
                form: widget.form,
                onChanged: (value) {
                  widget.handleChangeInput('notes', value);
                },
              )
            ].separatedBy(CustomTheme().vGap('xl')),
          ),
      ].separatedBy(CustomTheme().vGap('lg')),
    );
  }

/*
Rework
*/
  Widget _buildReworkReference() {
    final items = [
      {
        'label': 'No. Dyeing',
        'value': widget.processData['rework_reference']?['dyeing_no'] ?? '-',
        'icon': Icons.description_outlined,
      },
      {
        'label': 'Tanggal',
        'value': DateFormat("dd MMM yyyy").format(DateTime.parse(
            widget.data['rework_reference']?['start_time'] ??
                DateTime.now().toString())),
        'icon': Icons.description_outlined,
      },
      {
        'label': 'Mesin',
        'value':
            '${widget.processData['rework_reference']?['machine']?['code'] ?? ''} '
                '${widget.processData['rework_reference']?['machine']?['name'] ?? '-'}',
        'icon': Icons.description_outlined,
      },
      {
        'label': 'Qty Hasil Dyeing',
        'value':
            '${formatNumber(widget.processData['rework_reference']?['work_orders']?['greige_qty'])} ${widget.processData['rework_reference']?['work_orders']?['greige_unit']?['code'] ?? ''}',
        'icon': Icons.description_outlined,
      },
    ];

    return Wrap(
        spacing: 16,
        runSpacing: 16,
        children: items.map((item) {
          return Container(
            padding: CustomTheme().padding('card'),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['label'].toString(),
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                    Text(
                      item['value'].toString(),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[800],
                      ),
                    ),
                  ].separatedBy(CustomTheme().vGap('md')),
                ),
              ],
            ),
          );
        }).toList());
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
}
