import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class MaterialWo extends StatelessWidget {
  final data;
  final label;
  const MaterialWo({super.key, this.data, this.label});

  @override
  Widget build(BuildContext context) {
    final bool isDyeing = label == 'Dyeing';

    if (isDyeing) {
      final semiFinishedProducts = List<Map<String, dynamic>>.from(
        data['semifinished_products'] ?? [],
      );

      if (semiFinishedProducts.isEmpty) {
        return NoData();
      }

      final items = semiFinishedProducts.map((item) {
        return {
          'label': 'Produk Setengah Jadi',
          'value': item['code'] ?? '-',
          'another_value': item['name'] ?? '-',
          'spk_no': item['spk_no'] ?? '-',
          'icon': Icons.inventory_2_outlined,
          'is_product': true,
        };
      }).toList();

      return _buildMultiInfoGrid(
        items,
      );
    }

    final items = List<Map<String, dynamic>>.from(
      data['items'] ?? [],
    );

    if (items.isEmpty) {
      return NoData();
    }

    final woItems = List<Map<String, dynamic>>.from(
      data['work_orders']?['items'] ?? [],
    );

    final mappedItems = items.map((item) {
      final semiFinished = item['semifinished_product'];
      final finished = item['finished_product'];

      final bool isPacking = label == 'Packing';

      final product = isPacking ? finished : semiFinished;

      String spkNo = '-';

      final woItemId = item['wo_item_id'];

      final matchedWo = woItems.cast<Map<String, dynamic>>().firstWhere(
            (e) => e['id'] == woItemId,
            orElse: () => <String, dynamic>{},
          );

      spkNo = matchedWo['spk_no']?.toString() ?? '-';

      return {
        'label': isPacking ? 'Produk Jadi' : 'Produk Setengah Jadi',
        'value': product?['code'] ?? '-',
        'another_value': product?['name'] ?? '-',
        'spk_no': spkNo,
        'icon': Icons.inventory_2_outlined,
        'is_product': true,
      };
    }).toList();

    return _buildMultiInfoGrid(mappedItems);
  }

  Widget _buildMultiInfoGrid(
    List<Map<String, dynamic>> items,
  ) {
    return Column(
      children: items
          .map((item) => _buildInfoItem(
              label: item['label'],
              value: item['value'],
              id: item['id'].toString(),
              icon: item['icon'],
              navigateTo: item['navigate'],
              rightIcon: item['right-icon']))
          .toList(),
    );
  }

  Widget _buildInfoItem(
      {required String label,
      required String value,
      required String id,
      required IconData icon,
      navigateTo,
      rightIcon,
      qty,
      withQty = false}) {
    return GestureDetector(
      onTap: navigateTo,
      child: Container(
        padding: CustomTheme().padding('card'),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        value,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[800],
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (label == 'No. Work Order' &&
                          data['work_orders']['urgent'] == true)
                        Icon(
                          Icons.warning_amber_rounded,
                          color: Colors.red,
                          size: 14,
                        ),
                      if (withQty == true)
                        Text(
                          '(${qty != null ? formatNumber(qty) : '0'})',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[800],
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                    ].separatedBy(CustomTheme().hGap('sm')),
                  ),
                ].separatedBy(CustomTheme().vGap('sm')),
              ),
            ),
            if (navigateTo != null)
              Icon(
                rightIcon,
                size: 18,
              ),
          ].separatedBy(CustomTheme().hGap('md')),
        ),
      ),
    );
  }
}
