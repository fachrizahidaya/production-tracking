import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class PackingSummary extends StatelessWidget {
  final data;
  const PackingSummary({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    final items = data['items'] is List
        ? (data['items'] as List).whereType<Map>().toList()
        : <Map>[];

    final totalPacking = items.fold<double>(
      0,
      (total, item) {
        var itemTotal = parseSafe(item['qty']);
        final usages = item['grade_a_stock_usages'];
        if (usages is List) {
          for (final usage in usages) {
            if (usage is Map) {
              itemTotal += parseSafe(usage['qty']);
            }
          }
        }
        return total + itemTotal;
      },
    );
    double totalWeight = 0;

    for (final item in items) {
      totalWeight += parseSafe(item['total_weight']);
    }

    return Row(
      children: [
        Expanded(
          child: _buildPackingInfoCard(
            title: 'Total Hasil Packing',
            value: formatNumber(totalPacking),
            subtitle: 'PCS',
            icon: Icons.inventory_2_outlined,
            color: Colors.blue,
          ),
        ),
        Expanded(
          child: _buildPackingInfoCard(
            title: 'Total Berat',
            value: formatNumber(totalWeight),
            subtitle: 'KG',
            icon: Icons.scale_outlined,
            color: Colors.green,
          ),
        ),
      ].separatedBy(
        CustomTheme().hGap('xl'),
      ),
    );
  }

  Widget _buildPackingInfoCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(0.15),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: color,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      value,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: CustomTheme().fontWeight(
                          'bold',
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Padding(
                      padding: EdgeInsets.only(
                        bottom: 3,
                      ),
                      child: Text(
                        subtitle,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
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
}
