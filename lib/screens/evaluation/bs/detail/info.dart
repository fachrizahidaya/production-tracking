import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';

class BsInfo extends StatelessWidget {
  final Map<String, dynamic> data;
  const BsInfo({super.key, required this.data});

  Map<String, dynamic> get _sorting =>
      data['sorting'] is Map ? Map<String, dynamic>.from(data['sorting']) : {};
  String _value(String key) => data[key]?.toString() ?? '-';
  String _person(dynamic person) => person is Map
      ? (person['name'] ?? person['full_name'] ?? '-').toString()
      : (person?.toString() ?? '-');
  String _date(dynamic value) {
    final date = DateTime.tryParse(value?.toString() ?? '');
    if (date == null) return value?.toString() ?? '-';
    final local = date.toLocal();
    return '${local.day}/${local.month}/${local.year} ${local.hour.toString().padLeft(2, '0')}:${local.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) => Container(
      decoration: CustomTheme().cardTheme(),
      clipBehavior: Clip.antiAlias,
      padding: const EdgeInsets.all(12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(_value('woNo'),
            style: const TextStyle(
                color: Color(0xFF234393),
                fontSize: 18,
                fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        _line('No. Sortir', _value('sortingNo'),
            color: const Color(0xFF234393)),
        const SizedBox(height: 12),
        Row(children: [
          _line('Qty BS', '${_value('qtyBs')} PCS',
              color: const Color(0xFFB42318)),
          if (_value('bsRate') != '-') ...[
            const SizedBox(width: 8),
            Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                    color: const Color(0xFFFEF3F2),
                    borderRadius: BorderRadius.circular(12)),
                child: Text('${_value('bsRate')} %',
                    style: const TextStyle(
                        color: Color(0xFFB42318),
                        fontSize: 12,
                        fontWeight: FontWeight.w600))),
          ],
        ]),
        const SizedBox(height: 12),
        _line('Mulai Sortir',
            '${_person(_sorting['start_by'])}, ${_date(_sorting['start_time'])}'),
        const SizedBox(height: 12),
        _line('Selesai Sortir',
            '${_person(_sorting['end_by'])}, ${_date(_sorting['end_time'])}'),
        const SizedBox(height: 12),
        _line(
            'Material',
            _value('topMaterialCode') == '-'
                ? _value('material')
                : _value('topMaterialCode')),
        if (_value('topMaterialName') != '-') ...[
          const SizedBox(height: 3),
          Text(_value('topMaterialName'),
              style: TextStyle(color: Colors.grey.shade600))
        ],
        if (data['submittedBy'] != null) ...[
          const SizedBox(height: 12),
          _line('Diisi oleh', _submittedByLine())
        ],
        const SizedBox(height: 12),
        Align(
            alignment: Alignment.centerRight, child: _status(_value('status'))),
      ]));

  Widget _line(String label, String value, {Color? color}) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label,
            style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 12,
                fontWeight: FontWeight.w500)),
        const SizedBox(height: 3),
        Text(value,
            style: TextStyle(
                color: color ?? const Color(0xFF3E3F49),
                fontSize: 16,
                fontWeight: FontWeight.w600))
      ]);

  String _submittedByLine() {
    final name = _value('submittedBy');
    final completedAt = _value('completedAt');
    return completedAt == '-' ? name : '$name, ${_date(data['completedAt'])}';
  }

  Widget _status(String status) {
    final waiting = ['menunggu', 'waiting'].contains(status.toLowerCase());
    final color =
        waiting ? const Color(0xFFFFFBEA) : CustomTheme().colors('primary');
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration:
            BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)),
        child: Text(status,
            style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: waiting ? const Color(0xFF955B34) : Colors.white)));
  }
}
