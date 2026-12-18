import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/card/custom_badge.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';

class Machine extends StatelessWidget {
  final data;

  const Machine({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    final machines = data['machines'] as List? ?? [];

    if (machines.isEmpty) return NoData();

    return Wrap(
      alignment: WrapAlignment.start,
      runAlignment: WrapAlignment.start,
      spacing: 16,
      runSpacing: 16,
      children: machines.map((machine) {
        return Container(
            width: machines.length > 1
                ? (MediaQuery.of(context).size.width - 80) / 2
                : double.infinity,
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (machine['machine'] != null)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${machine['machine']['code']} - ${machine['machine']['name']}',
                              maxLines: 2,
                              softWrap: true,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontWeight: FontWeight.w500),
                            ),
                            Text(
                              'Lokasi: ${machine['location']}',
                            ),
                          ],
                        ),
                      ),
                      CustomBadge(
                        title: machine['status'],
                        rework: true,
                        status: machine['status'] == 'Selesai'
                            ? 'Selesai'
                            : 'Diproses',
                        withStatus: true,
                      )
                    ],
                  ),
                Divider(),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Mulai: ${machine['start_time'] != null ? DateFormat('dd MMM yyyy, HH:mm').format(DateTime.parse(machine['start_time']).toLocal()) : '-'}',
                    ),
                    Text(
                      'Selesai: ${machine['end_time'] != null ? DateFormat('dd MMM yyyy, HH:mm').format(DateTime.parse(machine['end_time']).toLocal()) : '-'}',
                    ),
                  ],
                ),
              ],
            ));
      }).toList(),
    );
  }
}
