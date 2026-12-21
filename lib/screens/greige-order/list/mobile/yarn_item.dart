import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class YarnItem extends StatelessWidget {
  final data;
  const YarnItem({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    Map<String, dynamic> _mapValue(dynamic value) {
      if (value is Map<String, dynamic>) return value;
      if (value is Map) return Map<String, dynamic>.from(value);
      return <String, dynamic>{};
    }

    List<Map<String, dynamic>> _listValue(dynamic value) {
      if (value is List) {
        return value
            .whereType<Map>()
            .map((item) => Map<String, dynamic>.from(item))
            .toList();
      }

      return <Map<String, dynamic>>[];
    }

    final orderGreige = _mapValue(data['order_greige']);
    final design = _mapValue(orderGreige['design']);
    final warpingPreparation = _mapValue(orderGreige['warping_preparation']);
    final yarnItems = _listValue(orderGreige['yarn_items']);

    if (yarnItems.isEmpty) {
      return NoData();
    }

    final warpingTypeLabel = _formatWarpingType(
      warpingPreparation['warping_type'] ??
          design['warping_type'] ??
          orderGreige['warping_type'],
    );

    return Column(
      children: yarnItems
          .map((item) {
            return _buildDataBox(
              children: [
                _buildInfoLine('Kode Warna', _display(item['color_code'])),
                _buildInfoLine(
                    'Jml. Bng', _withUnit(item['yarn_qty'], 'Helai')),
                if (item['ne'] != null)
                  _buildInfoLine(
                    'Ne',
                    _display(item['ne']),
                    trailing: warpingTypeLabel.isEmpty
                        ? null
                        : _buildWarpingTypeBadge(warpingTypeLabel),
                  ),
                _buildInfoLine(
                  'Lot Benang',
                  _formatYarnLot(
                    warpingPreparation['yarn_lot'] ??
                        orderGreige['yarn_lot'] ??
                        design['yarn_lot'],
                  ),
                ),
              ],
            );
          })
          .toList()
          .separatedBy(CustomTheme().vGap('md')),
    );
  }

  Widget _buildDataBox({required List<Widget> children}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        children: children
            .separatedBy(Divider(height: 16, color: Colors.grey.shade200)),
      ),
    );
  }

  Widget _buildInfoLine(String label, String value, {Widget? trailing}) {
    final valueChildren = <Widget>[
      Flexible(
        child: Text(
          value,
          textAlign: TextAlign.right,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: CustomTheme().fontSize('sm'),
            color: Colors.grey[800],
            fontWeight: CustomTheme().fontWeight('bold'),
          ),
        ),
      ),
    ];

    if (trailing != null) {
      valueChildren.add(const SizedBox(width: 8));
      valueChildren.add(trailing);
    }

    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: CustomTheme().fontSize('sm'),
              color: Colors.grey[600],
              fontWeight: CustomTheme().fontWeight('semibold'),
            ),
          ),
        ),
        Flexible(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: valueChildren,
          ),
        ),
      ].separatedBy(CustomTheme().hGap('md')),
    );
  }

  Widget _buildWarpingTypeBadge(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: CustomTheme().buttonColor('primary').withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: CustomTheme().buttonColor('primary').withValues(alpha: 0.18),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: CustomTheme().buttonColor('primary'),
          fontSize: CustomTheme().fontSize('xs'),
          fontWeight: CustomTheme().fontWeight('bold'),
        ),
      ),
    );
  }

  String _formatWarpingType(dynamic value) {
    if (value == null || value.toString().trim().isEmpty) return '';

    final text = value.toString().toLowerCase();
    if (text.contains('double')) return 'Double';
    if (text.contains('single')) return 'Single';

    return value
        .toString()
        .split('_')
        .map((word) => word.isEmpty
            ? word
            : '${word[0].toUpperCase()}${word.substring(1)}')
        .join(' ');
  }

  String _withUnit(dynamic value, String unit) {
    if (value == null || value.toString().isEmpty) return '-';
    final formatted = formatNumber(value);
    if (unit.isEmpty) return formatted;
    return '$formatted $unit';
  }

  String _display(dynamic value) {
    if (value == null || value.toString().isEmpty) return '-';
    return value.toString();
  }

  String _formatYarnLot(dynamic value) {
    if (value == null || value.toString().trim().isEmpty) return '-';
    return formatNumber(value);
  }
}
