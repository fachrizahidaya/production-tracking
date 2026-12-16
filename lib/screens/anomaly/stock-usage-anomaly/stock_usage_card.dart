import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';

class StockUsageCard extends StatefulWidget {
  final item;
  final itemKey;
  final checkItem;
  final checkingIds;

  const StockUsageCard(
      {super.key, this.item, this.checkItem, this.checkingIds, this.itemKey});

  @override
  State<StockUsageCard> createState() => _StockUsageCardState();
}

class _StockUsageCardState extends State<StockUsageCard> {
  @override
  Widget build(BuildContext context) {
    final key = widget.itemKey(widget.item);
    final isChecking = widget.checkingIds.contains(key);

    Widget buildDescription() {
      final sorting = _asDouble(widget.item.fromSortingQty);
      final used = _asDouble(widget.item.qty);
      final percentage = sorting == 0 ? 0 : used / sorting * 100;
      return RichText(
        text: TextSpan(
          style: TextStyle(
            color: Colors.grey.shade700,
          ),
          children: [
            const TextSpan(text: 'Qty Packing sumber '),
            TextSpan(
                text: '${formatNumber(widget.item.fromPackingQty)} PCS',
                style: const TextStyle(
                    color: Color(0xFF3E3F49), fontWeight: FontWeight.w700)),
            const TextSpan(text: ' lebih rendah dari Sortir '),
            TextSpan(
                text: '${formatNumber(widget.item.fromSortingQty)} PCS',
                style: const TextStyle(
                    color: Color(0xFF3E3F49), fontWeight: FontWeight.w700)),
            const TextSpan(text: ' (selisih '),
            TextSpan(
                text:
                    '${formatNumber(widget.item.qty)} PCS, ${percentage.toStringAsFixed(2)}%',
                style: const TextStyle(
                    color: Color(0xFF3E3F49), fontWeight: FontWeight.w700)),
            const TextSpan(text: ').'),
          ],
        ),
      );
    }

    Widget buildCheckSection() {
      if (widget.item.isChecked) {
        final checkedAt = widget.item.checkedAt.isNotEmpty
            ? widget.item.checkedAt
            : widget.item.createdAt;
        return Text(
          'Dicek oleh ${widget.item.checkedBy} pada ${_formatDateTime(checkedAt)}',
          textAlign: TextAlign.right,
          style: TextStyle(
            color: Colors.grey.shade700,
            fontSize: 13,
          ),
        );
      }

      if (isChecking) {
        return const SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(strokeWidth: 2),
        );
      }

      return InkWell(
        onTap: () => widget.checkItem(widget.item),
        borderRadius: BorderRadius.circular(8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Checkbox(
              value: false,
              visualDensity: VisualDensity.compact,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              onChanged: (_) => widget.checkItem(widget.item),
            ),
            const Text('Sudah dicek', style: TextStyle(fontSize: 14)),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        decoration: CustomTheme().cardTheme(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Stok packing dipakai',
                    style: TextStyle(
                      color: Colors.red.shade700,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Text(_formatDate(widget.item.createdAt),
                    style: const TextStyle(fontSize: 16)),
              ],
            ),
            const SizedBox(height: 18),
            buildDescription(),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.item.itemCode,
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 2),
                      Text(widget.item.itemName,
                          style: TextStyle(
                            color: Colors.grey.shade600,
                          )),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                        child: _buildMetric(
                            'QTY SORTIR', widget.item.fromSortingQty)),
                    const SizedBox(width: 6),
                    Expanded(
                        child: _buildMetric(
                            'QTY PACKING', widget.item.fromPackingQty,
                            valueColor: Colors.red.shade600)),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                        child: _buildMetric('QTY DIPAKAI', widget.item.qty,
                            valueColor: Colors.red.shade600)),
                    const SizedBox(width: 6),
                    Expanded(
                        child: _buildMetric(
                            'QTY PACKING TUJUAN', widget.item.toPackingQty)),
                  ],
                )
              ],
            ),
            const SizedBox(height: 18),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildReferenceWithStatus('Packing', widget.item.fromPackingNo,
                    widget.item.fromPackingStatus),
                const SizedBox(height: 10),
                _buildReferenceWithStatus('Packing tujuan',
                    widget.item.toPackingNo, widget.item.toPackingStatus),
              ],
            ),
            const SizedBox(height: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildReferenceWithStatus(
                    'WO', widget.item.fromWoNo, widget.item.fromWoStatus),
                const SizedBox(height: 10),
                _buildReferenceWithStatus(
                    'WO tujuan', widget.item.toWoNo, widget.item.toWoStatus),
              ],
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: buildCheckSection(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetric(String label, dynamic value, {Color? valueColor}) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 12, 16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
          const SizedBox(height: 6),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                    text: formatNumber(value),
                    style: TextStyle(
                        color: valueColor ?? const Color(0xFF202124),
                        fontWeight: FontWeight.w600)),
                TextSpan(
                    text: ' PCS',
                    style: TextStyle(
                        color: Colors.grey.shade500,
                        fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReferenceWithStatus(String label, String value, String status) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 10,
      children: [
        Text(label,
            style: TextStyle(
              color: Colors.grey.shade600,
            )),
        Text(value,
            style: const TextStyle(
                color: Color(0xFF075E94), fontWeight: FontWeight.w600)),
        // _buildStatus(status),
      ],
    );
  }

  Widget _buildStatus(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        border: Border.all(color: Colors.green.shade200),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_circle_outline,
              color: Colors.green.shade700, size: 17),
          const SizedBox(width: 4),
          Text(status,
              style: TextStyle(color: Colors.green.shade700, fontSize: 14)),
        ],
      ),
    );
  }

  double _asDouble(dynamic value) => double.tryParse('$value') ?? 0;

  DateTime? _parseDate(String value) {
    final raw = value.trim();
    if (raw.isEmpty) return null;
    return DateTime.tryParse(raw) ??
        DateTime.tryParse(raw.replaceFirst(' ', 'T'));
  }

  String _formatDate(String value) {
    final date = _parseDate(value);
    if (date == null) return value.isEmpty ? '-' : value;
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return '${date.day.toString().padLeft(2, '0')} '
        '${months[date.month - 1]} ${date.year}';
  }

  String _formatDateTime(String value) {
    final date = _parseDate(value);
    if (date == null) return value.isEmpty ? '-' : value;
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return '${date.day.toString().padLeft(2, '0')} '
        '${months[date.month - 1]} ${date.year} '
        '${date.hour.toString().padLeft(2, '0')}.'
        '${date.minute.toString().padLeft(2, '0')}';
  }
}
