import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/container/template.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class PasangSection extends StatelessWidget {
  final data;
  const PasangSection({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    final pasangs = _listValue(data['pasangs']);

    if (pasangs.isEmpty) {
      return const SizedBox.shrink();
    }

    return _buildSectionCard(
      title: 'Panjang Pasang',
      icon: Icons.straighten_outlined,
      child: _buildPasangList(pasangs),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return TemplateCard(
      icon: icon,
      title: title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          child,
        ].separatedBy(CustomTheme().vGap('lg')),
      ),
    );
  }

  Widget _buildPasangList(
    List<Map<String, dynamic>> pasangs,
  ) {
    return Column(
      children: pasangs.asMap().entries.map((entry) {
        final index = entry.key;
        final pasang = entry.value;

        final pasangNo = pasang['pasang_no'] ?? index + 1;
        final length = pasang['length'];

        return Container(
          margin: EdgeInsets.only(
            bottom: index == pasangs.length - 1 ? 0 : 10,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: Colors.grey.shade200,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.grey.shade100,
                ),
                child: Center(
                  child: Text(
                    '$pasangNo',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Pasang $pasangNo',
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Text(
                _withUnit(length, 'M'),
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  String _withUnit(dynamic value, String unit) {
    if (value == null || value.toString().isEmpty) return '-';
    final formatted = formatNumber(value);
    if (unit.isEmpty) return formatted;
    return '$formatted $unit';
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
}
