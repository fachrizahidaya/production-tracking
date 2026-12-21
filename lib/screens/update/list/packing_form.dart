import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:textile_tracking/components/master/card/custom_badge.dart';
import 'package:textile_tracking/components/master/container/template.dart';
import 'package:textile_tracking/components/master/form/packing_number_form.dart';
import 'package:textile_tracking/components/master/form/text_form.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';
import 'package:textile_tracking/screens/update/list/packing_stock_usage.dart';
import 'package:textile_tracking/screens/update/process/packing_grade_a_source.dart';

class PackingForm extends StatefulWidget {
  final data;
  final woData;
  final form;
  final handleChangeInput;
  final parseInput;
  final getSpkNo;
  final ValueChanged<bool>? onGradeASourceInvalid;

  const PackingForm({
    super.key,
    this.data,
    this.form,
    this.handleChangeInput,
    this.getSpkNo,
    this.parseInput,
    this.woData,
    this.onGradeASourceInvalid,
  });

  @override
  State<PackingForm> createState() => _PackingFormState();
}

class _PackingFormState extends State<PackingForm> {
  final Map<int, bool> _sourceQtyExceeded = {};
  final Map<dynamic, TextEditingController> _packingQtyControllers = {};
  final Map<dynamic, TextEditingController> _weightPerDozenControllers = {};
  final Map<dynamic, TextEditingController> _gsmControllers = {};
  final Map<dynamic, TextEditingController> _weightGradeAControllers = {};
  final Map<dynamic, TextEditingController> _totalWeightControllers = {};

  @override
  void initState() {
    super.initState();
    final items = widget.data['items'] ?? [];
    for (final item in items) {
      final id = item['id'];
      _packingQtyControllers[id] =
          TextEditingController(text: item['qty']?.toString() ?? '0');
      _weightPerDozenControllers[id] = TextEditingController(
        text: item['weight_per_dozen']?.toString() ?? '0',
      );
      _gsmControllers[id] =
          TextEditingController(text: item['gsm']?.toString() ?? '0');
      _weightGradeAControllers[id] = TextEditingController(
        text: formatId(widget.parseInput(item['weight_grade_a'])),
      );
      _totalWeightControllers[id] = TextEditingController(text: '0');
    }
    for (final item in items) {
      calculateGsm(item);
      calculateBeratA(item);
      calculateTotalBerat(item, widget.data);
    }
  }

  @override
  void dispose() {
    for (final controllers in [
      _packingQtyControllers,
      _weightPerDozenControllers,
      _gsmControllers,
      _weightGradeAControllers,
      _totalWeightControllers,
    ]) {
      for (final controller in controllers.values) {
        controller.dispose();
      }
    }
    super.dispose();
  }

  String formatId(num value) => NumberFormat('#,##0.00', 'id_ID').format(value);

  int customRound(double value) =>
      value - value.floor() > 0.5 ? value.ceil() : value.floor();

  void calculateGsm(Map<String, dynamic> item) {
    final id = item['id'];
    final size = item['finished_product']?['name'] ?? '';
    final match = RegExp(r'(\d+)X(\d+)').firstMatch(size);
    if (match == null) return;
    final length = int.tryParse(match.group(1) ?? '0') ?? 0;
    final width = int.tryParse(match.group(2) ?? '0') ?? 0;
    final weightPerDozen = widget.parseInput(item['weight_per_dozen']);
    if (length == 0 || width == 0 || weightPerDozen == 0) {
      _gsmControllers[id]?.text = '0';
      return;
    }
    final raw = (weightPerDozen * 10000000) / (12 * length * width);
    final rounded = customRound(raw);
    item['gsm'] = rounded;
    _gsmControllers[id]?.text = formatId(rounded);
  }

  void calculateBeratA(Map<String, dynamic> item) {
    final id = item['id'];
    final qty = widget.parseInput(item['qty']);
    final weightPerDozen = widget.parseInput(item['weight_per_dozen']);
    final result =
        qty <= 0 || weightPerDozen <= 0 ? 0 : (qty / 12) * weightPerDozen;
    item['weight_grade_a'] = result;
    _weightGradeAControllers[id]?.text = formatId(result);
  }

  void calculateTotalBerat(
    Map<String, dynamic> item,
    Map<String, dynamic> processData,
  ) {
    double totalQty = 0;
    final grades = processData['sorting']?['grades'] ?? [];
    for (final grade in grades) {
      for (final raw in grade['items'] ?? []) {
        if (raw is Map &&
            raw['wo_item_id']?.toString() == item['wo_item_id']?.toString()) {
          totalQty += widget.parseInput(raw['qty']) +
              widget.parseInput(raw['spraying']) +
              widget.parseInput(raw['rework_long_hemming']) +
              widget.parseInput(raw['combing']);
          break;
        }
      }
    }
    final weightPerDozen = widget.parseInput(item['weight_per_dozen']);
    final result = totalQty <= 0 || weightPerDozen <= 0
        ? 0
        : (totalQty / 12) * weightPerDozen;
    item['total_weight'] = result;
    _totalWeightControllers[item['id']]?.text = formatId(result);
  }

  Map<String, dynamic> getSortingGradeQty(
    Map<String, dynamic> item,
    Map data,
  ) {
    double gradeA = 0, gradeB = 0, gradeBS = 0;
    for (final grade in data['sorting']?['grades'] ?? []) {
      final code = grade['item_grade']?['code']?.toString().trim();
      for (final raw in grade['items'] ?? []) {
        if (raw is! Map ||
            raw['wo_item_id']?.toString() != item['wo_item_id']?.toString()) {
          continue;
        }
        if (code == 'A') {
          gradeA += widget.parseInput(raw['qty']) +
              widget.parseInput(raw['qty_in']) -
              widget.parseInput(raw['qty_out']);
        } else if (code == 'B') {
          gradeB += widget.parseInput(raw['qty']);
        } else if (code == 'BS') {
          gradeBS += widget.parseInput(raw['qty']);
        }
      }
    }
    return {'grade_a': gradeA, 'grade_b': gradeB, 'grade_bs': gradeBS};
  }

  double getPackingGradeAAdditionalQty(Map<String, dynamic> item) {
    final usages = item['grade_a_stock_usages'];
    if (usages is! List) return 0;
    return usages.fold<double>(
      0,
      (total, usage) =>
          usage is Map ? total + widget.parseInput(usage['qty']) : total,
    );
  }

  Map<String, dynamic>? findPackingFormItem(Map<String, dynamic> item) {
    final items = widget.form['items'];
    if (items is! List) return null;
    for (final raw in items) {
      if (raw is! Map) continue;
      final sameId =
          item['id'] != null && raw['id']?.toString() == item['id']?.toString();
      final sameWoItem = item['wo_item_id'] != null &&
          raw['wo_item_id']?.toString() == item['wo_item_id']?.toString();
      if (sameId || sameWoItem) return raw.cast<String, dynamic>();
    }
    return null;
  }

  void updatePackingFormItem(
    Map<String, dynamic> item,
    String key,
    dynamic value,
  ) {
    findPackingFormItem(item)?[key] = value;
  }

  double getTotalPerbaikanPerItem(Map<String, dynamic> item, Map data) {
    double total = 0;
    for (final grade in data['sorting']?['grades'] ?? []) {
      for (final raw in grade['items'] ?? []) {
        if (raw is Map &&
            raw['wo_item_id']?.toString() == item['wo_item_id']?.toString()) {
          total += widget.parseInput(raw['spraying']) +
              widget.parseInput(raw['rework_long_hemming']) +
              widget.parseInput(raw['combing']);
          break;
        }
      }
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: (widget.form['items'] ?? []).length,
      child: Column(
        children: [
          Container(
            height: 48,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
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
                      index < (widget.data['items'] ?? []).length;
                      index++)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 4,
                        horizontal: 8,
                      ),
                      child: Tab(
                        text: ((widget.data['items'][index]['code'] ??
                                widget.data['items'][index]
                                    ['semifinished_product']?['code'] ??
                                widget.data['items'][index]['finished_product']
                                    ?['code'] ??
                                widget.data['items'][index]['item_code'] ??
                                'Item ${index + 1}')
                            .toString()),
                      ),
                    ),
                ],
              ),
            ),
          ),
          Builder(
            builder: (context) {
              final tabController = DefaultTabController.of(context);
              return AnimatedBuilder(
                animation: tabController,
                builder: (context, _) {
                  final item =
                      (widget.data['items'] ?? [])[tabController.index];
                  final itemId = item['id'];
                  final sortingQty = getSortingGradeQty(item, widget.data);
                  final totalPerbaikan =
                      getTotalPerbaikanPerItem(item, widget.data);
                  final gradeAAdditionalQty =
                      getPackingGradeAAdditionalQty(item);

                  return Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      // color: Colors.grey[100],

                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: TemplateCard(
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item['finished_product']?['code'] ?? '-',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      item['finished_product']?['name'] ?? '-',
                                    ),
                                  ],
                                ),
                                CustomBadge(
                                  status: 'Rework',
                                  title: widget.getSpkNo(item),
                                  rework: true,
                                ),
                              ],
                            ),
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
                                        formatNumber(sortingQty['grade_a']),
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
                                        formatNumber(sortingQty['grade_b']),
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
                                          widget.parseInput(
                                                  sortingQty['grade_a']) +
                                              widget.parseInput(
                                                  sortingQty['grade_b']) +
                                              widget.parseInput(
                                                  sortingQty['grade_bs']) +
                                              totalPerbaikan,
                                        ),
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          PackingStockUsage(
                            data: widget.data,
                            woData: widget.woData,
                            item: item,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    PackingNumberForm(
                                      label: 'Total Packing (PCS)',
                                      controller:
                                          _packingQtyControllers[itemId]!,
                                      onChanged: (value) {
                                        setState(() {
                                          item['qty'] = value;
                                          updatePackingFormItem(
                                              item, 'qty', value);

                                          calculateBeratA(item);
                                          calculateTotalBerat(
                                              item, widget.data);

                                          final formItem =
                                              findPackingFormItem(item);
                                          if (formItem != null) {
                                            calculateBeratA(formItem);
                                            calculateTotalBerat(
                                                formItem, widget.data);
                                          }
                                        });
                                      },
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      'Grade A Tambahan +${formatNumber(gradeAAdditionalQty)} PCS',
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
                                  label: 'Berat 1 Lusin (KG)',
                                  controller:
                                      _weightPerDozenControllers[itemId]!,
                                  onChanged: (value) {
                                    setState(() {
                                      item['weight_per_dozen'] = value;
                                      updatePackingFormItem(
                                          item, 'weight_per_dozen', value);

                                      calculateGsm(item);
                                      calculateBeratA(item);
                                      calculateTotalBerat(item, widget.data);

                                      final formItem =
                                          findPackingFormItem(item);
                                      if (formItem != null) {
                                        calculateGsm(formItem);
                                        calculateBeratA(formItem);
                                        calculateTotalBerat(
                                            formItem, widget.data);
                                      }
                                    });
                                  },
                                ),
                              ),
                            ].separatedBy(
                              CustomTheme().hGap('xl'),
                            ),
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: TextForm(
                                  label: 'Gramasi (GSM)',
                                  isDisabled: true,
                                  controller: _gsmControllers[itemId],
                                  handleChange: (value) {
                                    setState(() {});
                                  },
                                ),
                              ),
                              Expanded(
                                child: TextForm(
                                  label: 'Berat Grade A (KG)',
                                  isDisabled: true,
                                  controller: _weightGradeAControllers[itemId],
                                ),
                              ),
                              Expanded(
                                child: TextForm(
                                  label: 'Total Berat (KG)',
                                  isDisabled: true,
                                  controller: _totalWeightControllers[itemId],
                                ),
                              ),
                            ].separatedBy(
                              CustomTheme().hGap('xl'),
                            ),
                          ),
                          PackingGradeASourceSection(
                            initialUsages: (item['grade_a_stock_usages']
                                    is List)
                                ? (item['grade_a_stock_usages'] as List)
                                    .whereType<Map>()
                                    .map(
                                        (row) => Map<String, dynamic>.from(row))
                                    .toList()
                                : const [],
                            itemId: item['semifinished_product_id'] ??
                                item['item_id'],
                            excludeWoId: widget.data['wo_id'],
                            packingId: widget.data['id'],
                            onRowsChanged: (rows) {
                              item['grade_a_stock_usages'] = rows;
                              final formItems = widget.form['items'];
                              if (formItems is List) {
                                final formItem = formItems
                                    .whereType<Map>()
                                    .cast<Map<String, dynamic>>()
                                    .firstWhere(
                                      (value) =>
                                          value['id']?.toString() ==
                                          item['id']?.toString(),
                                      orElse: () => <String, dynamic>{},
                                    );
                                if (formItem.isNotEmpty) {
                                  formItem['grade_a_stock_usages'] = rows;
                                }
                              }
                              widget.handleChangeInput(
                                  'items', widget.form['items']);
                            },
                            onExceededChanged: (invalid) {
                              _sourceQtyExceeded[tabController.index] = invalid;
                              widget.onGradeASourceInvalid?.call(
                                _sourceQtyExceeded.values.any((value) => value),
                              );
                            },
                          ),
                        ].separatedBy(
                          CustomTheme().vGap('xl'),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ].separatedBy(CustomTheme().vGap('xl')),
      ),
    );
  }
}
