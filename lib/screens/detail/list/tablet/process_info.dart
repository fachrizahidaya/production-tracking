import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class ProcessInfo extends StatelessWidget {
  final dynamic data;
  final String label;
  final bool forDyeing;
  final bool withQtyAndWeight;

  const ProcessInfo({
    super.key,
    required this.data,
    required this.label,
    this.forDyeing = false,
    this.withQtyAndWeight = false,
  });

  @override
  Widget build(BuildContext context) {
    final isFinished = data['status'] == 'Selesai';
    final isLongHemming = label == 'Long Hemming';
    final isCrossCuttingOrSewing =
        label == 'Cross Cutting' || label == 'Sewing';
    final items = <Map<String, String>>[];

    String valueWithUnit(dynamic value, dynamic unit) {
      final unitCode = unit?['code']?.toString() ?? '';
      return '${formatNumber(value ?? 0)}${unitCode.isEmpty ? '' : ' $unitCode'}';
    }

    if (forDyeing && isFinished) {
      items.add({
        'label': 'Qty Hasil $label',
        'value': valueWithUnit(data['qty'], data['unit']),
      });
      items.add({
        'label': 'No. Lot Celup',
        'value': data['lot_celup_no']?.toString() ?? '-',
      });
    } else {
      final showProcessQty =
          isCrossCuttingOrSewing || (withQtyAndWeight && isFinished);
      if (showProcessQty) {
        items.add({
          'label': 'Qty Hasil $label',
          'value': valueWithUnit(data['item_qty'], data['item_unit']),
        });
      }

      if (isLongHemming) {
        items.addAll([
          {
            'label': 'Berat Bagus',
            'value': valueWithUnit(
              data['good_weight'],
              data['good_weight_unit'],
            ),
          },
          {
            'label': 'Berat BS',
            'value': valueWithUnit(data['bs_weight'], data['bs_weight_unit']),
          },
        ]);
      } else if (isFinished &&
          !forDyeing &&
          (withQtyAndWeight || !isCrossCuttingOrSewing)) {
        items.add({
          'label': 'Berat',
          'value': valueWithUnit(data['weight'], data['weight_unit']),
        });
      }
    }

    return Column(
      children: items.map((item) => _buildInfoItem(item)).toList(),
    );
  }

  Widget _buildInfoItem(Map<String, String> item) {
    return Container(
      width: double.infinity,
      padding: CustomTheme().padding('card'),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item['label']!,
            style: TextStyle(fontSize: 11, color: Colors.grey[600]),
          ),
          Text(
            item['value']!,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey[800],
            ),
          ),
        ].separatedBy(CustomTheme().vGap('sm')),
      ),
    );
  }
}
