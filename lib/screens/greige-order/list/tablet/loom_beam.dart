import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class LoomBeam extends StatelessWidget {
  final data;
  const LoomBeam({super.key, this.data});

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
    final loomBeams = _listValue(orderGreige['loom_beams']);

    if (loomBeams.isEmpty) {
      return NoData();
    }

    return Column(
      children: loomBeams
          .map((item) {
            return _buildDataBox(
              children: [
                _buildInfoLine('Benang', _withUnit(item['yarn_qty'], 'Helai')),
                _buildInfoLine('Panjang', _withUnit(item['length'], 'M')),
                _buildInfoLine(
                    'Lebar Beam',
                    _withUnit(
                      warpingPreparation['beam_width'] ??
                          orderGreige['beam_width'] ??
                          design['beam_width'],
                      'M',
                    )),
                _buildInfoLine(
                    'No. MC',
                    _display(warpingPreparation['machine_no'] ??
                        orderGreige['machine_no'] ??
                        design['machine_no'])),
                _buildInfoLine(
                    'Beam A/B',
                    _display(warpingPreparation['beam_ab'] ??
                        orderGreige['beam_ab'] ??
                        design['beam_ab'])),
              ],
            );
          })
          .toList()
          .separatedBy(CustomTheme().vGap('md')),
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
}
