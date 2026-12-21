import 'package:flutter/material.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';

class PackingInfo extends StatelessWidget {
  final Map data;
  final Map form;
  final double Function(dynamic) parseInput;
  final formatId;

  const PackingInfo({
    super.key,
    required this.data,
    required this.form,
    required this.parseInput,
    this.formatId,
  });

  double _gradeAQty(Map gradeItem) =>
      parseInput(gradeItem['qty']) +
      parseInput(gradeItem['qty_in']) -
      parseInput(gradeItem['qty_out']);

  double get totalGradeASorting {
    final grades = data['sorting']?['grades'] ?? [];
    double total = 0;
    for (final grade in grades) {
      if (grade['item_grade']?['code']?.toString().trim() != 'A') continue;
      final items = grade['items'] ?? [];
      for (final item in items) {
        if (item is Map) total += _gradeAQty(item);
      }
    }
    return total;
  }

  double get totalAllSorting {
    final grades = data['sorting']?['grades'] ?? [];
    double total = 0;
    for (final grade in grades) {
      final code = grade['item_grade']?['code']?.toString().trim();
      if (code == 'A') {
        final items = grade['items'] ?? [];
        for (final item in items) {
          if (item is Map) total += _gradeAQty(item);
        }
      } else if (code == 'B' || code == 'BS') {
        total += parseInput(grade['qty']);
      }
    }
    return total;
  }

  List get _packingItems => data['items'] ?? form['items'] ?? [];

  double get totalPackingInput => _packingItems.fold<double>(
        0,
        (total, item) => total + parseInput(item['qty']),
      );

  double get totalWeightGradeAAll => _packingItems.fold<double>(
        0,
        (total, item) => total + parseInput(item['weight_grade_a']),
      );

  double get totalWeightAll => _packingItems.fold<double>(
        0,
        (total, item) => total + parseInput(item['total_weight']),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.blue.shade100,
        ),
      ),
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          _buildSummaryItem(
            'Total Grade A Sortir',
            formatNumber(totalGradeASorting),
          ),
          _buildSummaryItem(
            'Total Keseluruhan Sortir',
            formatNumber(totalAllSorting),
          ),
          _buildSummaryItem(
            'Total Packing',
            formatNumber(totalPackingInput),
          ),
          _buildSummaryItem(
            'Total Berat Grade A',
            formatId(totalWeightGradeAAll),
          ),
          _buildSummaryItem(
            'Total Berat Keseluruhan',
            formatId(totalWeightAll),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(
    String title,
    String value,
  ) {
    return Container(
      width: 220,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
          SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
