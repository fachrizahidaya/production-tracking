import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class ProcessInfo extends StatelessWidget {
  final data;
  final label;
  final forDyeing;
  final withQtyAndWeight;

  const ProcessInfo(
      {super.key,
      this.data,
      this.label,
      this.forDyeing,
      this.withQtyAndWeight});

  @override
  Widget build(BuildContext context) {
    final items = [
      if (forDyeing == true && data['status'] == 'Selesai')
        {
          'label': 'Qty Hasil ${label}',
          'value': data['qty'] != null
              ? '${formatNumber(data['qty'])} ${data['unit']['code']}'
              : '0 ${data['unit'] != null ? data['unit']['code'] : ''}',
          'icon': Icons.layers_outlined,
        },
      if (label == 'Cross Cutting' || label == 'Sewing')
        {
          'label': 'Qty Material',
          'value': data['item_qty'] != null
              ? '${formatNumber(data['item_qty'])} ${data['item_unit']['code']}'
              : '0 ${data['item_unit'] != null ? data['item_unit']['code'] : ''}',
          'icon': Icons.layers_outlined,
        },
      if (forDyeing == true && data['status'] == 'Selesai')
        {
          'label': 'No. Lot Celup',
          'value':
              data['lot_celup_no'] != null ? '${data['lot_celup_no']}' : '-',
          'icon': Icons.invert_colors_on_outlined,
        },
      if (withQtyAndWeight == true && data['status'] == 'Selesai')
        {
          'label': 'Qty Hasil ${label}',
          'value': data['item_qty'] != null
              ? '${formatNumber(data['item_qty'])} ${data['item_unit']['code']}'
              : '0 ${data['item_unit'] != null ? data['item_unit']['code'] : ''}',
          'icon': Icons.layers_outlined,
        },
      if (label == 'Long Hemming')
        {
          'label': 'Berat Bagus',
          'value': data['good_weight'] != null
              ? '${formatNumber(data['good_weight'])} ${data['good_weight_unit']['code']}'
              : '0 ${data['good_weight_unit'] != null ? data['good_weight_unit']['code'] : ''}',
          'icon': Icons.scale_outlined,
        },
      if (label == 'Long Hemming')
        {
          'label': 'Berat BS',
          'value': data['bs_weight'] != null
              ? '${formatNumber(data['bs_weight'])} ${data['bs_weight_unit']['code']}'
              : '0 ${data['bs_weight_unit'] != null ? data['bs_weight_unit']['code'] : ''}',
          'icon': Icons.scale_outlined,
        },
      if (data['status'] == 'Selesai' &&
          (forDyeing == false &&
              label != 'Long Hemming' &&
              label != 'Cross Cutting' &&
              label != 'Sewing'))
        {
          'label': 'Berat',
          'value': data['weight'] != null
              ? '${formatNumber(data['weight'])} ${data['weight_unit']['code']}'
              : '0 ${data['weight_unit'] != null ? data['weight_unit']['code'] : ''}',
          'icon': Icons.scale_outlined,
        },
    ];

    return _buildInfoGrid(items);
  }

  Widget _buildInfoGrid(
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
