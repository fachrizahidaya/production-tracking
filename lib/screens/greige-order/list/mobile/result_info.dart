import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class ResultInfo extends StatelessWidget {
  final data;
  final processName;
  const ResultInfo({super.key, this.data, this.processName});

  @override
  Widget build(BuildContext context) {
    String formatType(dynamic value) {
      if (value == null || value.toString().isEmpty) return '-';

      return value
          .toString()
          .split('_')
          .map((word) => word.isEmpty
              ? word
              : '${word[0].toUpperCase()}${word.substring(1)}')
          .join(' ');
    }

    Map<String, dynamic> mapValue(dynamic value) {
      if (value is Map<String, dynamic>) return value;
      if (value is Map) return Map<String, dynamic>.from(value);
      return <String, dynamic>{};
    }

    String withUnit(dynamic value, String unit) {
      if (value == null || value.toString().isEmpty) return '-';
      final formatted = formatNumber(value);
      if (unit.isEmpty) return formatted;
      return '$formatted $unit';
    }

    List<Map<String, dynamic>> resultRows() {
      if (processName == 'Warping') {
        final orderGreige = mapValue(data['order_greige']);
        final warpingPreparation = mapValue(orderGreige['warping_preparation']);

        return [
          {
            'label': 'Jenis Warping',
            'value': formatType(
              warpingPreparation['warping_type'] ?? orderGreige['warping_type'],
            ),
            'icon': Icons.category_outlined
          },
          {
            'label': 'Jumlah Panjang',
            'value': withUnit(data['length'], ''),
            'icon': Icons.straighten_outlined
          },
          {
            'label': 'Jumlah Section',
            'value': withUnit(data['section'], ''),
            'icon': Icons.view_column_outlined
          },
          {
            'label': 'Jumlah Berat',
            'value': withUnit(data['weight'], 'KG'),
            'icon': Icons.layers_outlined
          },
          {
            'label': 'Waste',
            'value': withUnit(data['waste'], 'KG'),
            'icon': Icons.layers_outlined
          },
          {
            'label': 'Gempor',
            'value': withUnit(data['gempor'], 'KG'),
            'icon': Icons.layers_outlined
          },
        ];
      }

      if (processName == 'Sizing') {
        return [
          {
            'label': 'Panjang Gulungan',
            'value': withUnit(data['roll_length'], 'M'),
            'icon': Icons.straighten_outlined
          },
        ];
      }

      if (processName == 'Weaving') {
        return [
          {
            'label': 'Qty',
            'value': withUnit(data['qty'], 'PCS'),
            'icon': Icons.layers_outlined
          },
          {
            'label': 'Berat',
            'value': withUnit(data['weight'], 'KG'),
            'icon': Icons.scale_outlined
          },
          {
            'label': 'Waste',
            'value': withUnit(data['waste'], 'KG'),
            'icon': Icons.delete_sweep_outlined
          },
        ];
      }

      return [
        {
          'label': 'Qty',
          'value': withUnit(data['qty'], 'PCS'),
          'icon': Icons.layers_outlined
        },
        {
          'label': 'Berat',
          'value': withUnit(data['weight'], 'KG'),
          'icon': Icons.scale_outlined
        },
      ];
    }

    final rows = resultRows();

    if (rows.isEmpty) {
      return NoData();
    }

    return _buildInfoGrid(rows);
  }

  Widget _buildInfoGrid(
    List<Map<String, dynamic>> items, {
    bool showIcon = true,
  }) {
    final children = items
        .map((item) {
          final infoColumn = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item['label'].toString(),
                style: TextStyle(
                  fontSize: CustomTheme().fontSize('sm'),
                  color: Colors.grey[600],
                ),
              ),
              Text(
                item['value'].toString(),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: CustomTheme().fontSize('base'),
                  fontWeight: CustomTheme().fontWeight('bold'),
                  color: Colors.grey[800],
                ),
              ),
            ].separatedBy(CustomTheme().vGap('xs')),
          );

          final card = Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Row(
              children: [
                if (showIcon)
                  Icon(
                    item['icon'] as IconData,
                    size: 20,
                    color: CustomTheme().colors('primary'),
                  ),
                Expanded(child: infoColumn),
              ].separatedBy(CustomTheme().hGap('md')),
            ),
          );

          return Expanded(child: card);
        })
        .toList()
        .separatedBy(const SizedBox(width: 16));

    if (items.isEmpty) {
      return NoData();
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
  }
}
