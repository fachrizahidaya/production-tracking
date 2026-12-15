import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/container/template.dart';
import 'package:textile_tracking/components/master/theme.dart';

class BsCategory extends StatelessWidget {
  final Map<String, dynamic> data;
  const BsCategory({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final raw = data['defects'];
    final defects = raw is List
        ? raw
            .whereType<Map>()
            .map((item) => Map<String, dynamic>.from(item))
            .toList()
        : <Map<String, dynamic>>[];
    return TemplateCard(
        title: 'Tipe BS',
        icon: Icons.local_offer_outlined,
        child: defects.isEmpty
            ? Text('-',
                style: TextStyle(
                    fontSize: CustomTheme().fontSize('md'),
                    color: Colors.grey[800]))
            : Column(children: [
                for (var i = 0; i < defects.length; i += 2) ...[
                  if (i > 0) const SizedBox(height: 10),
                  Row(children: [
                    Expanded(child: _defect(defects[i])),
                    const SizedBox(width: 10),
                    Expanded(
                        child: i + 1 < defects.length
                            ? _defect(defects[i + 1])
                            : const SizedBox.shrink())
                  ]),
                ]
              ]));
  }

  Widget _defect(Map<String, dynamic> defect) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: Colors.grey.shade200)),
      child: Row(children: [
        Expanded(
            child: Text(defect['defect_name']?.toString() ?? '-',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    color: Color(0xFF292A2F), fontWeight: FontWeight.w600))),
        const SizedBox(width: 8),
        Text(defect['qty']?.toString() ?? '-',
            style: TextStyle(
                color: Colors.grey.shade700, fontWeight: FontWeight.w700))
      ]));
}
