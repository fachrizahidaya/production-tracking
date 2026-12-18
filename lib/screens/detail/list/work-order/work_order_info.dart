import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';
import 'package:textile_tracking/screens/work-order/%5Bwork_order_id%5D.dart';

class WorkOrderInfo extends StatelessWidget {
  final data;
  final isTablet;
  const WorkOrderInfo({super.key, this.data, this.isTablet});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: CustomTheme().padding('content'),
      child: Container(
        padding: CustomTheme().padding('card'),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              CustomTheme().buttonColor('primary'),
              CustomTheme().buttonColor('primary').withOpacity(0.8),
            ],
          ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: CustomTheme().buttonColor('primary').withOpacity(0.3),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'No. WO',
                        style: TextStyle(
                          fontSize: CustomTheme().fontSize('lg'),
                          fontWeight: CustomTheme().fontWeight('semibold'),
                          color: Colors.grey[300],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => WorkOrderDetail(
                                id: data['work_orders']?['id'].toString() ??
                                    '-',
                              ),
                            ),
                          );
                        },
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              data['work_orders']?['wo_no'] ?? '-',
                              style: TextStyle(
                                fontSize: isTablet ? 22 : 18,
                                fontWeight: CustomTheme().fontWeight('bold'),
                                color: Colors.white,
                              ),
                            ),
                            Icon(
                              Icons.chevron_right,
                              size: 24,
                              color: Colors.white,
                            )
                          ].separatedBy(CustomTheme().hGap('md')),
                        ),
                      ),
                    ].separatedBy(CustomTheme().vGap('sm')),
                  ),
                ),
              ],
            ),
            Container(
              padding: EdgeInsets.all(isTablet ? 16 : 12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.scale_outlined,
                          size: isTablet ? 20 : 18,
                          color: Colors.white,
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Qty Greige',
                          style: TextStyle(
                            fontSize: CustomTheme().fontSize('sm'),
                            color: Colors.grey[300],
                            fontWeight: CustomTheme().fontWeight('semibold'),
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          data['work_orders']?['greige_qty'] != null
                              ? '${formatNumber(data['work_orders']['greige_qty'])} ${data['work_orders']['greige_unit']?['code'] ?? ''}'
                              : '-',
                          style: TextStyle(
                            fontSize: CustomTheme().fontSize('base'),
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _buildVerticalDivider(true),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: isTablet ? 20 : 18,
                          color: Colors.white,
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Tanggal WO',
                          style: TextStyle(
                            fontSize: CustomTheme().fontSize('sm'),
                            color: Colors.grey[300],
                            fontWeight: CustomTheme().fontWeight('semibold'),
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          DateFormat('dd MMM yyyy').format(
                            DateTime.parse(
                              data['work_orders']['wo_date'],
                            ).toLocal(),
                          ),
                          style: TextStyle(
                            fontSize: CustomTheme().fontSize('base'),
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ].separatedBy(CustomTheme().vGap('lg')),
        ),
      ),
    );
  }

  Widget _buildVerticalDivider(isWo) {
    return Container(
      width: 1,
      height: 40,
      margin: EdgeInsets.symmetric(horizontal: 8),
      color: isWo == true
          ? Colors.white.withOpacity(0.2)
          : Colors.grey.withOpacity(0.2),
    );
  }
}
