import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';
import 'package:textile_tracking/screens/work-order/process/components/info.dart';

class ProductionItem extends StatelessWidget {
  final data;
  final isTablet;
  final processKey;

  const ProductionItem({super.key, this.data, this.isTablet, this.processKey});

  @override
  Widget build(BuildContext context) {
    final List items = ['long_hemming', 'cross_cutting', 'sewing', 'packing']
            .contains(processKey)
        ? (data['material_outputs'] ?? [])
        : (data['items'] ?? []);

    if (items.isEmpty) {
      return SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(
          icon: Icons.precision_manufacturing_outlined,
          title: 'Material',
          isTablet: isTablet,
        ),
        ...items
            .map((item) {
              /// ✅ PACKING = finished product
              final productionItem = processKey == 'packing'
                  ? item['finished_product']
                  : ['long_hemming', 'cross_cutting', 'sewing']
                          .contains(processKey)
                      ? item['finished_product']
                      : item['semifinished_product'];

              final goodWeight = item['good_weight'];
              final bsWeight = item['bs_weight'];
              final qty = item['qty'];

              return Container(
                padding: CustomTheme().padding('process-content'),
                decoration: BoxDecoration(
                  color: Colors.indigo.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Colors.indigo.withOpacity(0.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// ✅ ITEM
                    if (productionItem != null)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            processKey == 'packing'
                                ? Icons.inventory_2_outlined
                                : Icons.precision_manufacturing_outlined,
                            color: processKey == 'packing'
                                ? Colors.green
                                : Colors.orange,
                            size: isTablet ? 18 : 16,
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  processKey == 'packing'
                                      ? 'Finished Product'
                                      : 'Semi Finished',
                                  style: TextStyle(
                                    fontSize: CustomTheme().fontSize('xs'),
                                    color: Colors.grey[600],
                                  ),
                                ),
                                Text(
                                  productionItem['code'] ?? '-',
                                  style: TextStyle(
                                    fontWeight:
                                        CustomTheme().fontWeight('bold'),
                                  ),
                                ),
                                Text(
                                  productionItem['name'] ?? '-',
                                  style: TextStyle(
                                    fontSize: CustomTheme().fontSize('sm'),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ].separatedBy(CustomTheme().hGap('md')),
                      ),

                    /// ✅ LONG HEMMING
                    if (processKey == 'long_hemming')
                      Row(
                        children: [
                          Expanded(
                            child: Info(
                              icon: Icons.check_circle_outline,
                              label: 'Berat Bagus',
                              value: formatNumber(goodWeight ?? 0),
                              unit: 'KG',
                              color: Colors.green,
                              isTablet: isTablet,
                            ),
                          ),
                          Expanded(
                            child: Info(
                              icon: Icons.cancel_outlined,
                              label: 'Berat BS',
                              value: formatNumber(bsWeight ?? 0),
                              unit: 'KG',
                              color: Colors.red,
                              isTablet: isTablet,
                            ),
                          ),
                        ].separatedBy(CustomTheme().hGap('lg')),
                      ),

                    /// ✅ PACKING DETAIL
                    if (processKey == 'packing')
                      Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Info(
                                  icon: Icons.inventory_2_outlined,
                                  label: 'Qty',
                                  value: formatNumber(qty ?? 0),
                                  unit: 'PCS',
                                  color: Colors.blue,
                                  isTablet: isTablet,
                                ),
                              ),
                              Expanded(
                                child: Info(
                                  icon: Icons.scale_outlined,
                                  label: 'Berat / Lusin',
                                  value: formatNumber(
                                    item['weight_per_dozen'] ?? 0,
                                  ),
                                  unit: 'KG',
                                  color: Colors.orange,
                                  isTablet: isTablet,
                                ),
                              ),
                            ].separatedBy(CustomTheme().hGap('lg')),
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Info(
                                  icon: Icons.texture_outlined,
                                  label: 'Gramasi',
                                  value: formatNumber(item['gsm'] ?? 0),
                                  unit: 'GSM',
                                  color: Colors.purple,
                                  isTablet: isTablet,
                                ),
                              ),
                              Expanded(
                                child: Info(
                                  icon: Icons.verified_outlined,
                                  label: 'Berat Grade A',
                                  value: formatNumber(
                                    item['weight_grade_a'] ?? 0,
                                  ),
                                  unit: 'KG',
                                  color: Colors.green,
                                  isTablet: isTablet,
                                ),
                              ),
                            ].separatedBy(CustomTheme().hGap('lg')),
                          ),
                          Info(
                            icon: Icons.scale,
                            label: 'Total Berat',
                            value: formatNumber(
                              item['total_weight'] ?? 0,
                            ),
                            unit: 'KG',
                            color: Colors.teal,
                            isTablet: isTablet,
                          ),
                        ].separatedBy(CustomTheme().vGap('lg')),
                      ),

                    /// ✅ CROSS CUTTING & SEWING
                    if ([
                      'cross_cutting',
                      'sewing',
                    ].contains(processKey))
                      Align(
                        alignment: Alignment.centerRight,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${formatNumber(qty ?? 0)} PCS',
                            style: TextStyle(
                              color: Colors.blue[700],
                              fontWeight: CustomTheme().fontWeight('bold'),
                            ),
                          ),
                        ),
                      ),
                  ].separatedBy(CustomTheme().vGap('lg')),
                ),
              );
            })
            .toList()
            .separatedBy(CustomTheme().vGap('lg')),
      ].separatedBy(CustomTheme().vGap('lg')),
    );
  }

  Widget _buildSectionTitle({
    required IconData icon,
    required String title,
    required bool isTablet,
  }) {
    return Row(
      children: [
        Container(
          padding: CustomTheme().padding('badge'),
          decoration: BoxDecoration(
            color: CustomTheme().buttonColor('primary').withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            size: isTablet ? 16 : 14,
            color: CustomTheme().buttonColor('primary'),
          ),
        ),
        Text(
          title,
          style: TextStyle(
            fontSize: CustomTheme().fontSize('md'),
            fontWeight: CustomTheme().fontWeight('semibold'),
            color: Colors.grey[700],
          ),
        ),
        Expanded(
          child: Divider(
            color: Colors.grey[300],
            thickness: 1,
          ),
        ),
      ].separatedBy(CustomTheme().hGap('lg')),
    );
  }
}
