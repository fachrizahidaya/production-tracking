import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/screens/evaluation/gsm/model/gsm.dart';

class GsmItemCard extends StatelessWidget {
  final GsmListItem item;
  final bool isFirst;
  final VoidCallback onTap;
  const GsmItemCard(
      {super.key,
      required this.item,
      required this.onTap,
      this.isFirst = false});

  String _display(dynamic value) =>
      value?.toString().trim().isNotEmpty == true ? value.toString() : '-';
  Map<String, dynamic> _map(dynamic value) =>
      value is Map ? Map<String, dynamic>.from(value) : {};
  String _gsm(dynamic value) {
    if (value == null || value.toString().trim().isEmpty || value == '-')
      return '-';
    final number = num.tryParse(value.toString().replaceAll(',', '.'));
    return number == null ? value.toString() : formatNumber(number);
  }

  String _date(dynamic value) {
    final parsed = DateTime.tryParse(value?.toString() ?? '');
    if (parsed == null) return _display(value);
    final local = parsed.toLocal();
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
  Widget build(BuildContext context) {
    final status = _display(item.status),
        normalized = _display(item.status).toLowerCase();
    final completed =
        ['direview', 'reviewed', 'selesai', 'completed'].contains(normalized);
    final waiting = ['menunggu', 'waiting'].contains(normalized);
    final bg = completed
        ? const Color(0xFFF2F7FF)
        : waiting
            ? const Color(0xFFFFFBEA)
            : Colors.grey.shade100;
    final badge = completed
        ? CustomTheme().colors('primary')
        : waiting
            ? const Color(0xFFFFD54F)
            : Colors.grey.shade600;
    final wo = _map(item.wo);
    final woItems = wo['items'];
    final material = woItems is List && woItems.isNotEmpty
        ? _map(woItems.first)
        : _map(item.item);
    final submitted = _map(item.submitted);
    final submittedName = _display(submitted['name'] ??
        submitted['full_name'] ??
        submitted['username'] ??
        item.submitted);
    return Padding(
        padding: EdgeInsets.fromLTRB(0, isFirst ? 12 : 0, 0, 12),
        child: InkWell(
            onTap: onTap,
            child: Container(
              decoration: CustomTheme().cardTheme().copyWith(
                  color: bg, border: Border.all(color: badge.withOpacity(.35))),
              clipBehavior: Clip.antiAlias,
              child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Expanded(
                              child: Text(
                                  _display(
                                      wo['wo_no'] ?? wo['number'] ?? wo['no']),
                                  style: const TextStyle(
                                      color: Color(0xFF234393),
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600))),
                          const Icon(Icons.chevron_right,
                              color: Color(0xFF9AA1B2), size: 28)
                        ]),
                        Divider(height: 24, color: Colors.grey.shade300),
                        _field('No Packing', _display(item.packingNo),
                            color: const Color(0xFF234393)),
                        const SizedBox(height: 12),
                        _field('Packing GSM', _gsm(item.packingGsm)),
                        const SizedBox(height: 12),
                        _field('Material GSM', _gsm(item.materialGsm)),
                        const SizedBox(height: 12),
                        _field(
                            'Material',
                            _display(material['code'] ??
                                item.topMaterialCode ??
                                item.material)),
                        if (_display(
                                material['name'] ?? item.topMaterialName) !=
                            '-') ...[
                          const SizedBox(height: 2),
                          Text(
                              _display(
                                  material['name'] ?? item.topMaterialName),
                              style: TextStyle(color: Colors.grey.shade600))
                        ],
                        const SizedBox(height: 18),
                        _field(
                            'Diisi oleh',
                            waiting
                                ? '-'
                                : '$submittedName${waiting || _date(item.endDate) == '-' ? '' : ', ${_date(item.endDate)}'}'),
                        const SizedBox(height: 12),
                        Row(children: [
                          Expanded(
                              child: _field(
                                  'Tanggal Packing', _date(item.startDate))),
                          Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                  color: badge,
                                  borderRadius: BorderRadius.circular(8)),
                              child: Text(status,
                                  style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white)))
                        ])
                      ])),
            )));
  }

  Widget _field(String label, String value, {Color? color}) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label,
            style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 12,
                fontWeight: FontWeight.w500)),
        const SizedBox(height: 3),
        Text(value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
                color: color ?? const Color(0xFF3E3F49),
                fontSize: 16,
                fontWeight: FontWeight.w600))
      ]);
}
