import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class Rework extends StatefulWidget {
  final allData;
  final isTablet;
  final processKey;
  final isExpandedRework;

  const Rework(
      {super.key,
      this.allData,
      this.isTablet,
      this.processKey,
      this.isExpandedRework});

  @override
  State<Rework> createState() => _ReworkState();
}

class _ReworkState extends State<Rework> {
  bool isExpandedRework = false;

  @override
  Widget build(BuildContext context) {
    List reworks = [];

    if (widget.processKey == 'dyeing') {
      for (var item in widget.allData) {
        if (item['reworks'] != null) {
          reworks.addAll(item['reworks']);
        }
      }
    } else if (['press', 'tumbler'].contains(widget.processKey)) {
      for (var item in widget.allData) {
        if ((item['cycle_no'] ?? 1) > 1) {
          reworks.add(item);
        }
      }
    }

    if (reworks.isEmpty) return SizedBox();

    final preview = reworks.take(1).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// 🔹 HEADER
        GestureDetector(
          onTap: () {
            setState(() {
              isExpandedRework = !widget.isExpandedRework;
            });
          },
          child: Row(
            children: [
              Expanded(
                child: _buildSectionTitle(
                  icon: Icons.refresh,
                  title: 'Rework (${reworks.length})',
                  isTablet: widget.isTablet,
                ),
              ),
              Icon(
                widget.isExpandedRework ? Icons.expand_less : Icons.expand_more,
              ),
            ],
          ),
        ),

        /// 🔹 CONTENT
        AnimatedCrossFade(
          duration: Duration(milliseconds: 250),
          crossFadeState: widget.isExpandedRework
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,

          /// COLLAPSE
          firstChild: Column(
            children: preview
                .map<Widget>((rw) {
                  return _buildReworkItem(
                      rw, widget.isTablet, widget.processKey);
                })
                .toList()
                .separatedBy(CustomTheme().vGap('xl')),
          ),

          /// EXPAND
          secondChild: widget.isTablet
              ? SizedBox(
                  height: 300,
                  child: ListView.separated(
                    itemCount: reworks.length,
                    separatorBuilder: (_, __) => CustomTheme().vGap('xl'),
                    itemBuilder: (context, i) {
                      return _buildReworkItem(
                        reworks[i],
                        widget.isTablet,
                        widget.processKey,
                      );
                    },
                  ),
                )
              : Column(
                  children: reworks
                      .map<Widget>(
                        (rw) => _buildReworkItem(
                            rw, widget.isTablet, widget.processKey),
                      )
                      .toList()
                      .separatedBy(CustomTheme().vGap('xl')),
                ),
        ),
      ].separatedBy(CustomTheme().vGap('lg')),
    );
  }

  Widget _buildReworkItem(
      Map<String, dynamic> item, bool isTablet, String processKey) {
    final no =
        item['dyeing_no'] ?? item['press_no'] ?? item['tumbler_no'] ?? '-';

    final qty = item['qty'] ?? item['weight'];

    final unit = item['unit']?['code'] ?? item['weight_unit']?['code'] ?? '';

    return Container(
      padding: CustomTheme().padding('process-content'),
      decoration: BoxDecoration(
        color: Colors.orange.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.orange.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔹 NO
          Text(
            no,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),

          // 🔹 TIME
          if (item['start_time'] != null)
            Text('Mulai: ${_formatTime(item['start_time'])}'),

          if (item['end_time'] != null)
            Text('Selesai: ${_formatTime(item['end_time'])}'),

          // 🔹 QTY / WEIGHT
          if (qty != null) Text('Qty: ${formatNumber(qty)} $unit'),
        ].separatedBy(CustomTheme().vGap('sm')),
      ),
    );
  }

  Widget _buildSectionTitle({
    required IconData icon,
    required String title,
    required bool isTablet,
  }) {
    return Row(
      children: [
        Container(
          padding: CustomTheme().padding('badge'),
          decoration: BoxDecoration(
            color: CustomTheme().buttonColor('primary').withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            size: isTablet ? 16 : 14,
            color: CustomTheme().buttonColor('primary'),
          ),
        ),
        Text(
          title,
          style: TextStyle(
            fontSize: CustomTheme().fontSize('md'),
            fontWeight: CustomTheme().fontWeight('semibold'),
            color: Colors.grey[700],
          ),
        ),
        Expanded(
          child: Divider(
            color: Colors.grey[300],
            thickness: 1,
          ),
        ),
      ].separatedBy(CustomTheme().hGap('lg')),
    );
  }

  String _formatTime(dynamic time) {
    if (time == null) return '-';

    try {
      final dateTime = DateTime.parse(time.toString());

      const months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'Mei',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Des',
      ];

      final day = dateTime.day.toString().padLeft(2, '0');
      final month = months[dateTime.month - 1];
      final year = dateTime.year;

      final hour = dateTime.hour.toString().padLeft(2, '0');
      final minute = dateTime.minute.toString().padLeft(2, '0');

      return '$day $month $year, $hour.$minute';
    } catch (e) {
      return time.toString();
    }
  }
}
