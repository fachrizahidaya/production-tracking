import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';

class BsCard extends StatelessWidget {
  final item;
  const BsCard({super.key, this.item});

  @override
  Widget build(BuildContext context) {
    Widget buildDescription() {
      return RichText(
        text: TextSpan(
          style: TextStyle(color: Colors.grey.shade700, fontSize: 16),
          children: [
            const TextSpan(text: 'Work Order '),
            TextSpan(
              text: item.woNo,
              style: const TextStyle(
                color: Color(0xFF075E94),
                fontWeight: FontWeight.w600,
              ),
            ),
            const TextSpan(text: ' memiliki BS '),
            TextSpan(
              text: '${formatNumber(item.bsQty)} PCS',
              style: const TextStyle(
                color: Color(0xFF3E3F49),
                fontWeight: FontWeight.w700,
              ),
            ),
            const TextSpan(text: ' ('),
            TextSpan(
              text: '${formatNumber(item.bsRate)}%',
              style: TextStyle(
                color: Colors.red.shade600,
                fontWeight: FontWeight.w700,
              ),
            ),
            const TextSpan(text: ') dari total '),
            TextSpan(
              text: '${formatNumber(item.totalWoQty)} PCS',
              style: const TextStyle(
                color: Color(0xFF3E3F49),
                fontWeight: FontWeight.w700,
              ),
            ),
            const TextSpan(
              text:
                  '. Nilai ini melebihi toleransi 3%. Silakan periksa kembali '
                  'hasil sortir dan tindak lanjuti penyebab BS.',
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        decoration: CustomTheme().cardTheme(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_formatDate(item.woDate),
                    style: const TextStyle(fontSize: 16)),
              ],
            ),
            const SizedBox(height: 6),
            buildDescription(),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.materialCode,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 2),
                      Text(item.materialName,
                          style: TextStyle(
                              color: Colors.grey.shade600, fontSize: 15)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 24,
              runSpacing: 8,
              children: [
                _buildReference('No. WO', item.woNo),
                // _buildStatus(item.woStatus),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReference(String label, String value) {
    return RichText(
      text: TextSpan(
        style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
        children: [
          TextSpan(text: '$label  '),
          TextSpan(
            text: value,
            style: const TextStyle(
                color: Color(0xFF075E94), fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildStatus(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        border: Border.all(color: Colors.green.shade200),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(status,
          style: TextStyle(color: Colors.green.shade700, fontSize: 14)),
    );
  }

  String _formatDate(String value) {
    final date = DateTime.tryParse(value);
    if (date == null) return value.isEmpty ? '-' : value;
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return '${date.day.toString().padLeft(2, '0')} '
        '${months[date.month - 1]} ${date.year}';
  }
}
