import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';

class MaterialInfo extends StatelessWidget {
  final dynamic data;
  final String label;

  const MaterialInfo({super.key, required this.data, required this.label});

  @override
  Widget build(BuildContext context) {
    final isDyeing = label == 'Dyeing';
    final List<Map<String, dynamic>> infoItems;

    if (isDyeing) {
      final products = List<Map<String, dynamic>>.from(
        data['semifinished_products'] ?? [],
      );
      if (products.isEmpty) return NoData();

      infoItems = products
          .map((product) => {
                'label': 'Produk Setengah Jadi',
                'value': product['code']?.toString() ?? '-',
                'description': product['name']?.toString() ?? '-',
                'spk_no': product['spk_no']?.toString() ?? '-',
              })
          .toList();
    } else {
      final items = List<Map<String, dynamic>>.from(data['items'] ?? []);
      if (items.isEmpty) return NoData();

      final woItems = List<Map<String, dynamic>>.from(
        data['work_orders']?['items'] ?? [],
      );
      infoItems = items.map((item) {
        final product = label == 'Packing'
            ? item['finished_product']
            : item['semifinished_product'];
        final woItemId = item['wo_item_id']?.toString();
        final woItem = woItems.cast<Map<String, dynamic>>().firstWhere(
              (wo) => wo['id']?.toString() == woItemId,
              orElse: () => <String, dynamic>{},
            );

        return {
          'label': label == 'Packing' ? 'Produk Jadi' : 'Produk Setengah Jadi',
          'value': product?['code']?.toString() ?? '-',
          'description': product?['name']?.toString() ?? '-',
          'spk_no': woItem['spk_no']?.toString() ?? '-',
        };
      }).toList();
    }

    return Column(
      children: infoItems.map(_buildInfoItem).toList(),
    );
  }

  Widget _buildInfoItem(Map<String, dynamic> item) {
    return Container(
      width: double.infinity,
      padding: CustomTheme().padding('card'),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item['label'],
            style: TextStyle(fontSize: 11, color: Colors.grey[600]),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            item['value'],
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey[800],
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          if ((item['description'] as String).isNotEmpty &&
              item['description'] != '-')
            Text(
              item['description'],
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
          if ((item['spk_no'] as String).isNotEmpty && item['spk_no'] != '-')
            Text(
              'No. SPK: ${item['spk_no']}',
              style: TextStyle(fontSize: 11, color: Colors.grey[600]),
            ),
        ],
      ),
    );
  }
}
