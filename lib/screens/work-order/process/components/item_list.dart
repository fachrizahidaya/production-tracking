import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';
import 'package:textile_tracking/screens/work-order/process/components/grade.dart';
import 'package:textile_tracking/screens/work-order/process/components/info.dart';
import 'package:textile_tracking/screens/work-order/process/components/production_item.dart';
import 'package:textile_tracking/screens/work-order/process/components/rework.dart';
import 'package:textile_tracking/screens/work-order/process/components/time.dart';

class ItemList extends StatelessWidget {
  final mainData;
  final processNumber;
  final isExpandedRework;
  final onToggleRework;
  final hasProductionItems;
  final processKey;
  final isTablet;
  final allData;

  const ItemList(
      {super.key,
      this.mainData,
      this.processNumber,
      this.isExpandedRework,
      this.onToggleRework,
      this.hasProductionItems,
      this.isTablet,
      this.processKey,
      this.allData});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: CustomTheme().padding('content'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (processNumber != null)
            _buildProcessNumber(processNumber, isTablet),

          /// ✅ PROSES PRODUKSI
          if (hasProductionItems(mainData) && processKey != 'dyeing')
            ProductionItem(
              data: mainData,
              isTablet: isTablet,
              processKey: processKey,
            ),

          if (mainData['start_time'] != null || mainData['end_time'] != null)
            _buildTimeSection(mainData, isTablet),

          if (processKey != 'packing')
            _buildQuantitySection(
              mainData,
              isTablet,
              processKey,
            ),

          if (processKey == 'dyeing') _buildDyeingSection(mainData, isTablet),

          if (['dyeing', 'press', 'tumbler'].contains(processKey))
            Rework(
              allData: allData,
              isExpandedRework: isExpandedRework,
              onToggle: onToggleRework,
              isTablet: isTablet,
              processKey: processKey,
            ),

          if (processKey == 'sorting') _buildSortingSection(mainData, isTablet),
        ].separatedBy(CustomTheme().vGap('xl')),
      ),
    );
  }

  Widget _buildProcessNumber(String value, bool isTablet) {
    return Container(
      padding: CustomTheme().padding('process-content'),
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.confirmation_number_outlined,
            size: isTablet ? 16 : 14,
            color: Colors.grey[700],
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: CustomTheme().fontSize('md'),
                fontWeight: CustomTheme().fontWeight('bold'),
                color: Colors.grey[800],
              ),
            ),
          ),
        ].separatedBy(CustomTheme().hGap('md')),
      ),
    );
  }

  Widget _buildTimeSection(Map<String, dynamic> data, bool isTablet) {
    final isNarrow = !isTablet;

    return Container(
      padding: CustomTheme().padding('process-content'),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue.withOpacity(0.2)),
      ),
      child: isNarrow
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (data['start_time'] != null)
                  Time(
                    icon: Icons.access_time_outlined,
                    label: 'Waktu Mulai',
                    value: _formatTime(data['start_time']),
                    color: Colors.green,
                    isTablet: isTablet,
                  ),
                if (data['start_time'] != null && data['end_time'] != null)
                  if (data['end_time'] != null)
                    Time(
                      icon: Icons.task_alt_outlined,
                      label: 'Waktu Selesai',
                      value: _formatTime(data['end_time']),
                      color: Colors.red,
                      isTablet: isTablet,
                    ),
              ].separatedBy(CustomTheme().vGap('xl')),
            )
          : Row(
              children: [
                if (data['start_time'] != null)
                  Expanded(
                    child: Time(
                      icon: Icons.play_circle_outline,
                      label: 'Waktu Mulai',
                      value: _formatTime(data['start_time']),
                      color: CustomTheme().buttonColor('primary'),
                      isTablet: isTablet,
                    ),
                  ),
                if (data['start_time'] != null && data['end_time'] != null)
                  Padding(
                    padding: CustomTheme().padding('list-card'),
                    child: Icon(Icons.arrow_forward, color: Colors.grey[400]),
                  ),
                if (data['end_time'] != null)
                  Expanded(
                    child: Time(
                      icon: Icons.check_circle_outline,
                      label: 'Waktu Selesai',
                      value: _formatTime(data['end_time']),
                      color: Colors.green,
                      isTablet: isTablet,
                    ),
                  ),
              ],
            ),
    );
  }

  Widget _buildQuantitySection(
    Map<String, dynamic> data,
    bool isTablet,
    String processKey,
  ) {
    // 🔹 DEFAULT (existing logic)
    return Row(
      children: [
        if (data['qty'] != null || data['item_qty'] != null)
          Expanded(
            child: Info(
              icon: Icons.inventory_2_outlined,
              label: 'Qty',
              value: formatNumber(data['qty'] ?? data['item_qty']),
              unit: data['item_unit'] != null
                  ? data['item_unit']['code'].toString()
                  : data['unit']?['code']?.toString(),
              color: Colors.purple,
              isTablet: isTablet,
            ),
          ),
        if (data['weight'] != null)
          Expanded(
            child: Info(
              icon: Icons.scale_outlined,
              label: 'Berat',
              value: formatNumber(data['weight']),
              unit: data['weight_unit']?['code']?.toString(),
              color: Colors.orange,
              isTablet: isTablet,
            ),
          ),
      ].separatedBy(CustomTheme().hGap('lg')),
    );
  }

  Widget _buildSortingSection(
    Map<String, dynamic> data,
    bool isTablet,
  ) {
    final List grades = data['grades'] ?? [];

    final int rework = data['rework_long_hemming'] ?? 0;
    final int spraying = data['spraying'] ?? 0;
    final int combing = data['combing'] ?? 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(
          icon: Icons.sort_outlined,
          title: 'Hasil Sortir',
          isTablet: isTablet,
        ),
        SizedBox(
          height: 16,
        ),
        ...grades
            .map((item) {
              final List itemGrades = item['grades'] ?? [];

              num gradeA = 0;
              num gradeB = 0;
              num gradeBS = 0;

              for (final g in itemGrades) {
                final grade = g['grade'];

                if (grade == 'A') {
                  gradeA = (g['qty'] ?? 0) as num;
                } else if (grade == 'B') {
                  gradeB = (g['qty'] ?? 0) as num;
                } else if (grade == 'BS') {
                  final rawBs = (g['qty'] ?? 0) as num;

                  /// BS = qty / 10
                  gradeBS = rawBs;
                }
              }

              final totalItem =
                  rework + spraying + combing + gradeA + gradeB + gradeBS;

              return Container(
                padding: CustomTheme().padding('process-content'),
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.03),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.grey.withOpacity(0.15),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// 🔹 ITEM HEADER
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.inventory_2_outlined,
                          color: Colors.indigo,
                          size: isTablet ? 18 : 16,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['item_code'] ?? '-',
                                style: TextStyle(
                                  fontWeight: CustomTheme().fontWeight('bold'),
                                ),
                              ),
                              Text(
                                item['item_name'] ?? '-',
                                style: TextStyle(
                                  fontSize: CustomTheme().fontSize('sm'),
                                  color: Colors.grey[700],
                                ),
                              ),
                            ].separatedBy(
                              CustomTheme().vGap('sm'),
                            ),
                          ),
                        ),
                      ].separatedBy(CustomTheme().hGap('lg')),
                    ),

                    /// 🔹 SORTING RESULT
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        Grade(
                          label: 'Permak Long Hemming',
                          value: rework,
                          color: Colors.orange,
                          icon: Icons.refresh,
                          isTablet: isTablet,
                        ),
                        Grade(
                          label: 'Semprotan',
                          value: spraying,
                          color: Colors.blue,
                          icon: Icons.water_drop_outlined,
                          isTablet: isTablet,
                        ),
                        Grade(
                          label: 'Sisiran',
                          value: combing,
                          color: Colors.teal,
                          icon: Icons.cleaning_services_outlined,
                          isTablet: isTablet,
                        ),
                        Grade(
                          label: 'Grade A',
                          value: gradeA,
                          color: Colors.green,
                          icon: Icons.grade,
                          isTablet: isTablet,
                        ),
                        Grade(
                          label: 'Grade B',
                          value: gradeB,
                          color: Colors.amber,
                          icon: Icons.grade_outlined,
                          isTablet: isTablet,
                        ),
                        Grade(
                          label: 'Tipe BS',
                          value: gradeBS,
                          color: Colors.red,
                          icon: Icons.cancel_outlined,
                          isTablet: isTablet,
                        ),
                      ],
                    ),

                    /// 🔹 TOTAL ITEM
                    Info(
                      icon: Icons.calculate_outlined,
                      label: 'Total',
                      value: formatNumber(totalItem),
                      unit: 'PCS',
                      color: Colors.indigo,
                      isTablet: isTablet,
                    ),
                  ].separatedBy(CustomTheme().vGap('lg')),
                ),
              );
            })
            .toList()
            .separatedBy(CustomTheme().vGap('lg')),
      ],
    );
  }

  Widget _buildDyeingSection(Map<String, dynamic> data, bool isTablet) {
    final List semifinishedProducts = data['semifinished_products'] ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// 🔹 SEMI FINISHED PRODUCTS
        if (semifinishedProducts.isNotEmpty) ...[
          _buildSectionTitle(
            icon: Icons.inventory_2_outlined,
            title: 'Semi Finished Products',
            isTablet: isTablet,
          ),
          ...semifinishedProducts
              .map((item) {
                return Container(
                  padding: CustomTheme().padding('process-content'),
                  decoration: BoxDecoration(
                    color: Colors.indigo.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Colors.indigo.withOpacity(0.15),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.category_outlined,
                        color: Colors.indigo,
                        size: isTablet ? 18 : 16,
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item['code'] ?? '-',
                              style: TextStyle(
                                fontWeight: CustomTheme().fontWeight('bold'),
                              ),
                            ),
                            Text(
                              item['name'] ?? '-',
                              style: TextStyle(
                                fontSize: CustomTheme().fontSize('sm'),
                                color: Colors.grey[700],
                              ),
                            ),
                          ].separatedBy(
                            CustomTheme().vGap('sm'),
                          ),
                        ),
                      ),
                    ].separatedBy(CustomTheme().hGap('lg')),
                  ),
                );
              })
              .toList()
              .separatedBy(CustomTheme().vGap('md')),
        ],
      ].separatedBy(CustomTheme().vGap('lg')),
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
}
