import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/container/template.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class MaterialDetail extends StatelessWidget {
  final String label;
  final Map<String, dynamic> data;

  const MaterialDetail({super.key, required this.label, required this.data});

  @override
  Widget build(BuildContext context) {
    final items = List<Map<String, dynamic>>.from(data['items'] ?? []);

    if (items.isEmpty) {
      return NoData();
    }

    /// SINGLE ITEM
    if (items.length == 1) {
      return buildItem(items.first);
    }

    /// MULTIPLE ITEMS
    return DefaultTabController(
      length: items.length,
      child: Builder(
        builder: (context) {
          final tabController = DefaultTabController.of(context);
          return AnimatedBuilder(
            animation: tabController,
            builder: (context, _) {
              final item = items[tabController.index];
              return Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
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
                          for (int index = 0; index < items.length; index++)
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              child: Tab(
                                text: (items[index]['code'] ??
                                        items[index]['semifinished_product']
                                            ?['code'] ??
                                        items[index]['finished_product']
                                            ?['code'] ??
                                        'Item ${index + 1}')
                                    .toString(),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  buildItem(item),
                ].separatedBy(CustomTheme().vGap('lg')),
              );
            },
          );
        },
      ),
    );
  }

  Widget buildItem(dynamic item) {
    final bool isLongHemming = label == 'Long Hemming';
    final bool isQtyProcess = label == 'Cross Cutting' || label == 'Sewing';
    final bool isPacking = label == 'Packing';

    final semiFinished = item['semifinished_product'];

    final finished = item['finished_product'];

    final goodWeight = double.tryParse(
          item['good_weight']?.toString() ?? '0',
        ) ??
        0;

    final bsWeight = double.tryParse(
          item['bs_weight']?.toString() ?? '0',
        ) ??
        0;

    final qty = double.tryParse(
          item['qty']?.toString() ?? '0',
        ) ??
        0;

    final gradeAAdditionalQty = _packingGradeASourceRows(item).fold<double>(
      0,
      (total, usage) => total + parseSafe(usage['qty']),
    );

    final weight = double.tryParse(
          item['weight_grade_a']?.toString() ?? '0',
        ) ??
        0;

    final totalWeight = double.tryParse(
          item['total_weight']?.toString() ?? '0',
        ) ??
        0;

    final weightPerDozen = double.tryParse(
          item['weight_per_dozen']?.toString() ?? '0',
        ) ??
        0;

    final gsm = double.tryParse(
          item['gsm']?.toString() ?? '0',
        ) ??
        0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Semi Finished
        if (semiFinished != null)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    // color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Colors.green.shade100,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'No. SPK',
                        style: TextStyle(
                          fontWeight: CustomTheme().fontWeight(
                            'semibold',
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        getSpkNo(item),
                      ),
                    ],
                  ),
                ),
              ),

              if (label != 'Packing')
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      // color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Colors.orange.shade100,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Produk Setengah Jadi',
                          style: TextStyle(
                            fontWeight: CustomTheme().fontWeight(
                              'semibold',
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          semiFinished['code'] ?? '-',
                        ),
                        Text(
                          semiFinished['name'] ?? '-',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              /// Finished Product
              if (finished != null)
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      // color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Colors.green.shade100,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Produk Jadi',
                          style: TextStyle(
                            fontWeight: CustomTheme().fontWeight(
                              'semibold',
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          finished['code'] ?? '-',
                        ),
                        Text(
                          finished['name'] ?? '-',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ].separatedBy(CustomTheme().hGap('xl')),
          ),

        /// CROSS CUTTING / SEWING
        if (isQtyProcess)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Qty Hasil',
                  style: TextStyle(
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${formatNumber(qty)} PCS',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: CustomTheme().fontWeight('bold'),
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
          ),

        /// LONG HEMMING
        if (isLongHemming)
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Berat Bagus',
                        style: TextStyle(
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      Text(
                        '${formatNumber(goodWeight)} KG',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: CustomTheme().fontWeight('bold'),
                          color: Colors.grey[800],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Berat BS',
                        style: TextStyle(
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(
                        height: 4,
                      ),
                      Text(
                        '${formatNumber(bsWeight)} KG',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: CustomTheme().fontWeight('bold'),
                          color: Colors.grey[800],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

        /// PACKING
        if (isPacking)
          Column(
            children: [
              Row(
                children: [
                  if (isPacking)
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(
                          12,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey[200]!),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Hasil Packing',
                              style: TextStyle(
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(
                              height: 4,
                            ),
                            Text(
                              '${formatNumber(qty)} PCS',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: CustomTheme().fontWeight('bold'),
                                color: Colors.grey[800],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (isPacking)
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey[200]!),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Grade A Tambahan',
                              style: TextStyle(
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '+ ${formatNumber(gradeAAdditionalQty)} PCS',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: CustomTheme().fontWeight('bold'),
                                color: Colors.grey[800],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (isPacking)
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(
                          12,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey[200]!),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Gramasi',
                              style: TextStyle(
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(
                              height: 4,
                            ),
                            Text(
                              '${formatNumber(gsm)} GSM',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: CustomTheme().fontWeight('bold'),
                                color: Colors.grey[800],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(
                        12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey[200]!),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Berat per Lusin',
                            style: TextStyle(
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${formatNumber(weightPerDozen)} KG',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: CustomTheme().fontWeight('bold'),
                              color: Colors.grey[800],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(
                        12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey[200]!),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Berat Grade A',
                            style: TextStyle(
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(
                            height: 4,
                          ),
                          Text(
                            '${formatNumber(weight)} KG',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: CustomTheme().fontWeight('bold'),
                              color: Colors.grey[800],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey[200]!),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Total Berat',
                            style: TextStyle(
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(
                            height: 4,
                          ),
                          Text(
                            '${formatNumber(totalWeight)} KG',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: CustomTheme().fontWeight('bold'),
                              color: Colors.grey[800],
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                ].separatedBy(CustomTheme().hGap('xl')),
              ),
            ].separatedBy(
              CustomTheme().vGap('xl'),
            ),
          ),
        if (isPacking && _packingGradeASourceRows(item).isNotEmpty)
          _buildPackingGradeASourceSection(item),
      ].separatedBy(
        CustomTheme().vGap('xl'),
      ),
    );
  }

  List<Map> _packingGradeASourceRows(Map item) {
    final rows = item['grade_a_stock_usages'];
    if (rows is! List) return [];
    return rows.whereType<Map>().toList();
  }

  Widget _buildPackingGradeASourceSection(Map item) {
    final rows = _packingGradeASourceRows(item);
    return TemplateCard(
      title: 'Grade A dari Stok',
      icon: Icons.move_down_outlined,
      child: Column(
        children: [
          for (final row in rows)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    flex: 3,
                    child: _packingReadOnlyField(
                      'Packing / WO',
                      _packingGradeASourceLabel(row),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: _packingReadOnlyField(
                      'Qty diambil',
                      formatNumber(row['qty'] ?? 0),
                    ),
                  ),
                ].separatedBy(CustomTheme().hGap('md')),
              ),
            ),
        ].separatedBy(CustomTheme().vGap('xl')),
      ),
    );
  }

  Widget _packingReadOnlyField(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: Colors.grey.shade700)),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          height: 56,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade300),
            color: Colors.white,
          ),
          child: Text(value.isEmpty ? '-' : value),
        ),
      ],
    );
  }

  String _packingGradeASourceLabel(Map row) {
    final packingNo =
        (row['from_packing_no'] ?? row['packing_no'] ?? '').toString();
    final woNo = (row['from_wo_no'] ?? row['wo_no'] ?? '').toString();
    if (packingNo.isEmpty) return woNo;
    if (woNo.isEmpty) return packingNo;
    return '$packingNo ($woNo)';
  }

  double parseSafe(dynamic value) {
    if (value == null) {
      return 0;
    }

    if (value is int) {
      return value.toDouble();
    }

    if (value is double) {
      return value;
    }

    return double.tryParse(
          value.toString(),
        ) ??
        0;
  }

  String getSpkNo(Map<String, dynamic> item) {
    final woItemId = item['wo_item_id'];

    try {
      final matched = data['work_orders']?['items'].firstWhere(
        (e) => e['id'] == woItemId,
      );

      return matched['spk_no']?.toString() ?? '-';
    } catch (_) {
      return '-';
    }
  }
}
