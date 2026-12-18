import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class MaterialChanges extends StatelessWidget {
  final data;
  const MaterialChanges({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    final itemChanges = List<Map<String, dynamic>>.from(
      data['item_changes'] ?? [],
    );

    return Column(
      children: itemChanges
          .map((change) {
            final fromMaterial = _buildChangedMaterial(
              label: 'Dari',
              code: change['from_item_code']?.toString() ?? '-',
              name: change['from_item_name']?.toString() ?? '-',
              isPrevious: true,
            );
            final toMaterial = _buildChangedMaterial(
              label: 'Menjadi',
              code: change['to_item_code']?.toString() ?? '-',
              name: change['to_item_name']?.toString() ?? '-',
            );

            return Container(
              width: double.infinity,
              padding: CustomTheme().padding('card'),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(child: fromMaterial),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Icon(Icons.arrow_forward, color: Colors.grey),
                  ),
                  Expanded(child: toMaterial),
                ],
              ),
            );
          })
          .toList()
          .separatedBy(CustomTheme().vGap('lg')),
    );
  }

  Widget _buildChangedMaterial({
    required String label,
    required String code,
    required String name,
    bool isPrevious = false,
  }) {
    final textDecoration =
        isPrevious ? TextDecoration.lineThrough : TextDecoration.none;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
        Text(
          code,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: isPrevious ? Colors.grey.shade600 : Colors.grey.shade800,
            decoration: textDecoration,
          ),
        ),
        Text(
          name,
          style: TextStyle(
            fontSize: 14,
            color: isPrevious ? Colors.grey.shade500 : Colors.grey.shade700,
            decoration: textDecoration,
          ),
        ),
      ].separatedBy(CustomTheme().vGap('sm')),
    );
  }
}
