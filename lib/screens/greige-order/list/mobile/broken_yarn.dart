import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class BrokenYarn extends StatelessWidget {
  final data;
  const BrokenYarn({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> listValue(dynamic value) {
      if (value is List) {
        return value
            .whereType<Map>()
            .map((item) => Map<String, dynamic>.from(item))
            .toList();
      }

      return <Map<String, dynamic>>[];
    }

    String display(dynamic value) {
      if (value == null || value.toString().isEmpty) return '-';
      return value.toString();
    }

    final brokenYarns = listValue(data['broken_yarns'])
      ..sort(
        (a, b) => (a['sort_order'] as num? ?? 0)
            .compareTo(b['sort_order'] as num? ?? 0),
      );

    if (brokenYarns.isEmpty) {
      return NoData();
    }

    final rows = brokenYarns
        .map(
          (item) => <String, dynamic>{
            'label': display(item['label']),
            'value': formatNumber(item['qty']),
          },
        )
        .toList();

    return _buildWrapInfoGrid(rows);
  }

  Widget _buildWrapInfoGrid(List<Map<String, dynamic>> items) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth = (constraints.maxWidth - 16) / 2;

        return Wrap(
          alignment: WrapAlignment.start,
          runAlignment: WrapAlignment.start,
          spacing: 16,
          runSpacing: 16,
          crossAxisAlignment: WrapCrossAlignment.start,
          children: items.map((item) {
            return Container(
              width: itemWidth,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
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
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
