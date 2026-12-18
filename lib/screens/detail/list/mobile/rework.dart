import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';
import 'package:textile_tracking/screens/dyeing/%5Bdyeing_id%5D.dart';

class Rework extends StatelessWidget {
  final data;
  final label;
  const Rework({super.key, this.data, this.label});

  @override
  Widget build(BuildContext context) {
    final items = [
      {
        'label': 'Referensi Dyeing',
        'value': data['rework_reference'] != null
            ? data['rework_reference']['dyeing_no']
            : '-',
        'icon': Icons.paste_outlined,
        'navigate': () {
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DyeingDetail(
                  id: data['rework_reference_id'].toString(),
                  no: data['rework_reference']['dyeing_no'].toString(),
                  canDelete: false,
                  canUpdate: false,
                ),
              ));
        },
        'right-icon': Icons.chevron_right_outlined,
      },
      {
        'label': 'Qty Referensi',
        'value': data['rework_reference']['qty'] != null
            ? '${formatNumber(data['rework_reference']['qty'])} ${data['rework_reference']['unit']['code']}'
            : '0 ${data['unit'] != null ? data['rework_reference']['unit']['code'] : ''}',
        'icon': Icons.layers_outlined,
      },
    ];

    return _buildInfoGrid(
      items,
    );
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
                      fontSize: 11,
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
                          fontSize: 12,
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
                          size: 12,
                        ),
                      if (withQty == true)
                        Text(
                          '(${qty != null ? formatNumber(qty) : '0'})',
                          style: TextStyle(
                            fontSize: 12,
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
                size: 16,
              ),
          ].separatedBy(CustomTheme().hGap('md')),
        ),
      ),
    );
  }
}
