import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';

class GsmInfo extends StatelessWidget {
  final Map<String, dynamic> data;
  const GsmInfo({super.key, required this.data});

  String _value(String key) => data[key]?.toString() ?? '-';
  Map<String, dynamic> get _packing =>
      data['packing'] is Map ? Map<String, dynamic>.from(data['packing']) : {};
  String _number(dynamic value) {
    if (value == null || value.toString().trim().isEmpty || value == '-')
      return '-';
    final parsed = num.tryParse(value.toString().replaceAll(',', '.'));
    return parsed == null ? value.toString() : formatNumber(parsed);
  }

  String _person(dynamic value) => value is Map
      ? (value['name'] ?? value['full_name'] ?? '-').toString()
      : (value?.toString() ?? '-');
  String _date(dynamic value) {
    final date = DateTime.tryParse(value?.toString() ?? '');
    if (date == null) return value?.toString() ?? '-';
    final local = date.toLocal();
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des'
    ];
    return '${local.day} ${months[local.month - 1]} ${local.year}, ${local.hour.toString().padLeft(2, '0')}.${local.minute.toString().padLeft(2, '0')}';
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
          _field('No. Packing', _value('packingNo'),
              color: const Color(0xFF234393)),
          const SizedBox(height: 12),
          _field('Packing GSM',
              _number(data['packingGsm'] ?? _packing['packing_gsm']),
              color: const Color(0xFFB42318)),
          const SizedBox(height: 12),
          _field('Material GSM',
              _number(data['materialGsm'] ?? _packing['material_gsm'])),
          const SizedBox(height: 12),
          _field('Mulai Packing',
              '${_person(_packing['start_by'])}, ${_date(_packing['start_time'])}'),
          const SizedBox(height: 12),
          _field('Selesai Packing',
              '${_person(_packing['end_by'])}, ${_date(_packing['end_time'])}'),
          const SizedBox(height: 12),
          _field(
              'Material',
              _value('topMaterialCode') == '-'
                  ? _value('material')
                  : _value('topMaterialCode')),
          if (_value('topMaterialName') != '-') ...[
            const SizedBox(height: 3),
            Text(_value('topMaterialName'),
                style: TextStyle(color: Colors.grey.shade600))
          ],
          if (_value('submittedBy') != '-') ...[
            const SizedBox(height: 12),
            _field('Diisi oleh',
                '${_value('submittedBy')}${_value('completedAt') == '-' ? '' : ', ${_date(data['completedAt'])}'}')
          ],
          const SizedBox(height: 12),
          Align(
              alignment: Alignment.centerRight,
              child: _status(_value('status'))),
        ]),
      );

  Widget _field(String label, String value, {Color? color}) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label,
            style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 12,
                fontWeight: FontWeight.w500)),
        const SizedBox(height: 3),
        Text(value,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
                color: color ?? const Color(0xFF3E3F49),
                fontSize: 16,
                fontWeight: FontWeight.w600))
      ]);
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
