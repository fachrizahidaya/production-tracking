import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/screens/work-order/%5Bwork_order_id%5D.dart';

class SortingResultListCard extends StatefulWidget {
  final formatNumber;
  final isFirst;
  final item;

  const SortingResultListCard({
    super.key,
    this.formatNumber,
    this.isFirst,
    this.item,
  });

  @override
  State<SortingResultListCard> createState() => _SortingResultListCardState();
}

class _SortingResultListCardState extends State<SortingResultListCard> {
  @override
  Widget build(BuildContext context) {
    final workOrderId = widget.item.workOrderId?.toString() ?? '';

    return Padding(
      padding: EdgeInsets.fromLTRB(0, widget.isFirst ? 12 : 0, 0, 12),
      child: Container(
        decoration: CustomTheme().cardTheme(),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: workOrderId.isEmpty
                  ? null
                  : () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => WorkOrderDetail(
                            id: workOrderId,
                          ),
                        ),
                      );
                    },
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.item.woNo,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 14),
                    _buildSortingInfo(
                      'Grade A',
                      widget.formatNumber(widget.item.gradeA),
                      unit: 'PCS',
                      percentage: _getGradePercentage(
                          widget.item.gradeA, widget.item.totalQty),
                    ),
                    const SizedBox(height: 12),
                    _buildSortingInfo(
                      'Grade B',
                      widget.formatNumber(widget.item.gradeB),
                      unit: 'PCS',
                      percentage: _getGradePercentage(
                          widget.item.gradeB, widget.item.totalQty),
                    ),
                    const SizedBox(height: 12),
                    _buildSortingInfo(
                      'Grade BS',
                      widget.formatNumber(widget.item.gradeBS),
                      unit: 'PCS',
                      percentage: _getGradePercentage(
                          widget.item.gradeBS, widget.item.totalQty),
                    ),
                    const SizedBox(height: 12),
                    _buildSortingInfo(
                      'Total Qty',
                      widget.formatNumber(widget.item.totalQty),
                      unit: 'PCS',
                    ),
                    const SizedBox(height: 12),
                    _buildSortingInfo(
                      'Qty WO',
                      widget.formatNumber(widget.item.woQty),
                      unit: 'PCS',
                    ),
                    const SizedBox(height: 12),
                    _buildSortingInfo(
                      'Selisih',
                      widget.formatNumber(widget.item.diff),
                      unit: 'PCS',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSortingInfo(
    String label,
    String value, {
    String? unit,
    double? percentage,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Flexible(
                child: Text(
                  unit == null ? value : '$value $unit',
                  textAlign: TextAlign.end,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              if (percentage != null) ...[
                const SizedBox(width: 8),
                _buildPercentageBadge(percentage),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPercentageBadge(double percentage) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: Colors.blue.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        '${percentage.toStringAsFixed(2)}%',
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.blue,
        ),
      ),
    );
  }

  double _getGradePercentage(dynamic gradeQty, dynamic totalQty) {
    final grade = double.tryParse(gradeQty?.toString() ?? '') ?? 0;
    final total = double.tryParse(totalQty?.toString() ?? '') ?? 0;

    if (total == 0) return 0;

    return grade / total * 100;
  }
}
