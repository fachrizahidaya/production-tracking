import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/screens/evaluation/bs/model/bs.dart';

class BsItemCard extends StatelessWidget {
  final BsListItem item;
  final bool isFirst;
  final VoidCallback onTap;

  const BsItemCard(
      {super.key,
      required this.item,
      required this.onTap,
      this.isFirst = false});

  String _text(dynamic value) =>
      value?.toString().trim().isNotEmpty == true ? value.toString() : '-';
  Map<String, dynamic> _map(dynamic value) =>
      value is Map ? Map<String, dynamic>.from(value) : {};

  @override
  Widget build(BuildContext context) {
    final status = _text(item.status);
    final normalized = status.toLowerCase();
    final completed =
        ['direview', 'reviewed', 'selesai', 'completed'].contains(normalized);
    final waiting = ['menunggu', 'waiting'].contains(normalized);
    final wo = _map(item.wo);
    final woNo = _text(wo['wo_no'] ?? wo['number'] ?? wo['no']);
    final sorting = _map(item.sorting);
    final sortingNo = _text(sorting['sorting_no'] ??
        sorting['no'] ??
        sorting['number'] ??
        item.sorting);
    final items = wo['items'];
    final material =
        items is List && items.isNotEmpty ? _map(items.first) : _map(item.item);
    final code =
        _text(material['code'] ?? item.topMaterialCode ?? item.material);
    final materialName = _text(material['name'] ?? item.topMaterialName);
    final submitted = _map(item.submitted);
    final submittedName = _text(submitted['name'] ??
        submitted['full_name'] ??
        submitted['username'] ??
        item.submitted);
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
                            child: Text(woNo,
                                style: const TextStyle(
                                    color: Color(0xFF234393),
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600))),
                        const Icon(Icons.chevron_right,
                            color: Color(0xFF9AA1B2), size: 28)
                      ]),
                      Divider(height: 24, color: Colors.grey.shade300),
                      _field('No. Sortir', sortingNo,
                          color: const Color(0xFF234393)),
                      const SizedBox(height: 12),
                      Row(children: [
                        Text('Qty BS  ',
                            style: TextStyle(color: Colors.grey.shade600)),
                        Text('${_text(item.qtyBs)} PCS',
                            style: const TextStyle(
                                color: Color(0xFFB42318),
                                fontWeight: FontWeight.w600)),
                        if (item.bsRate?.toString().trim().isNotEmpty == true)
                          Text('  ${item.bsRate} %',
                              style: const TextStyle(
                                  color: Color(0xFFB42318),
                                  fontWeight: FontWeight.w600))
                      ]),
                      const SizedBox(height: 12),
                      _field('Material', code),
                      if (materialName != '-') ...[
                        const SizedBox(height: 2),
                        Text(materialName,
                            style: TextStyle(color: Colors.grey.shade600))
                      ],
                      const SizedBox(height: 12),
                      _field('Diisi oleh', waiting ? '-' : submittedName),
                      const SizedBox(height: 12),
                      Row(children: [
                        Expanded(
                            child: _field(
                                'Tanggal Sortir', _date(item.startDate))),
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
          )),
    );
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

  String _date(dynamic value) {
    final parsed = DateTime.tryParse(value?.toString() ?? '');
    if (parsed == null) return _text(value);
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
}
