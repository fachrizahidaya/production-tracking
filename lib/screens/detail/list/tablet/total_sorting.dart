import 'package:flutter/material.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class TotalSorting extends StatelessWidget {
  final data;
  const TotalSorting({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    int totalRepair = 0;

    int totalGradeA = 0;
    int totalGradeAAdditional = 0;
    int totalGradeATaken = 0;
    int totalGradeB = 0;
    int totalGradeBS = 0;

    final grades = data['grades'] ?? [];

    for (final grade in grades) {
      final String code =
          (grade['item_grade']?['code'] ?? '').toString().toUpperCase();

      final List items = grade['items'] ?? [];

      for (final item in items) {
        final int qty = parseSafe(
          code == 'A' ? (item['available_qty'] ?? item['qty']) : item['qty'],
        ).toInt();

        if (code == 'A') {
          totalGradeA += qty;
          totalGradeAAdditional += parseSafe(item['qty_in']).toInt();
          totalGradeATaken += parseSafe(item['qty_out']).toInt();
        } else if (code == 'B') {
          totalGradeB += qty;
        } else if (code == 'BS') {
          final List defects = item['defects'] ?? [];

          final int totalDefects = defects.fold<int>(
            0,
            (int sum, defect) {
              final int defectQty = parseSafe(
                defect['qty'],
              ).toInt();

              return sum + defectQty;
            },
          );

          totalGradeBS += totalDefects;
        }

        final int spraying = parseSafe(
          item['spraying'],
        ).toInt();

        final int rework = parseSafe(
          item['rework_long_hemming'],
        ).toInt();

        final int combing = parseSafe(
          item['combing'],
        ).toInt();

        totalRepair += spraying + rework + combing;
      }
    }

    final totalSorting = totalGradeA + totalGradeB + totalGradeBS + totalRepair;

    return Row(
      children: [
        _buildSummaryItem(
          'Grade A',
          totalGradeA,
        ),
        _buildSummaryItem(
          'Grade B',
          totalGradeB,
        ),
        _buildSummaryItem(
          'Tipe BS',
          totalGradeBS,
        ),
        _buildSummaryItem(
          'Perbaikan',
          totalRepair,
        ),
        _buildSummaryItem(
          'Grade A Tambahan',
          totalGradeAAdditional,
          valuePrefix: '+',
        ),
        _buildSummaryItem(
          'Grade A Diambil',
          totalGradeATaken,
          valuePrefix: '-',
          valueColor: Colors.red,
        ),
        _buildSummaryItem(
          'Hasil Sortir',
          totalSorting,
        ),
      ].separatedBy(
        SizedBox(width: 12),
      ),
    );
  }

  Widget _buildSummaryItem(
    String title,
    dynamic value, {
    String valuePrefix = '',
    Color? valueColor,
  }) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.grey.shade300,
          ),
          borderRadius: BorderRadius.circular(
            12,
          ),
        ),
        child: Column(
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
              ),
            ),
            SizedBox(height: 8),
            Text(
              '$valuePrefix${formatNumber(value)}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: valueColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  double parseSafe(dynamic value) {
    if (value == null) {
      return 0;
    }

    if (value is int) {
      return value.toDouble();
    }

    if (value is double) {
      return value;
    }

    return double.tryParse(
          value.toString(),
        ) ??
        0;
  }
}
