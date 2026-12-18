import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/screens/report/wo-list/model/wo_list.dart';
import 'package:textile_tracking/screens/work-order/%5Bwork_order_id%5D.dart';

class WoListCard extends StatefulWidget {
  final formatNumber;
  final formatDate;
  final isFirst;
  final item;

  const WoListCard(
      {super.key, this.formatDate, this.formatNumber, this.isFirst, this.item});

  @override
  State<WoListCard> createState() => _WoListCardState();
}

class _WoListCardState extends State<WoListCard> {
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            widget.item.woNo,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        _buildStatusBadge(widget.item.status),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildInfoItem(
                      'Tanggal',
                      widget.formatDate(DateTime.parse(widget.item.date)),
                    ),
                    const SizedBox(height: 12),
                    _buildInfoItem(
                      'Qty WO',
                      widget.formatNumber(widget.item.woQty),
                      unit: 'PCS',
                    ),
                    const SizedBox(height: 12),
                    _buildInfoItem(
                      'Grade A',
                      widget
                          .formatNumber(_getSortingGradeQty(widget.item, 'A')),
                      unit: 'PCS',
                      percentage: _getSortingGradePercentage(widget.item, 'A'),
                    ),
                    const SizedBox(height: 12),
                    _buildInfoItem(
                      'Grade BS',
                      widget
                          .formatNumber(_getSortingGradeQty(widget.item, 'BS')),
                      unit: 'PCS',
                      percentage: _getSortingGradePercentage(widget.item, 'BS'),
                    ),
                    const SizedBox(height: 12),
                    _buildInfoItem(
                      'Total Sortir',
                      widget.formatNumber(widget.item.sortingQty),
                      unit: 'PCS',
                    ),
                    const SizedBox(height: 12),
                    _buildInfoItem(
                      'Total Packing',
                      widget.formatNumber(widget.item.packingQty),
                      unit: 'PCS',
                    ),
                    const SizedBox(height: 12),
                    _buildInfoItem(
                      'Berat 1 Lusin',
                      widget.formatNumber(widget.item.weightPerDozen),
                      unit: 'KG',
                    ),
                    const SizedBox(height: 12),
                    _buildInfoItem(
                      'Gramasi',
                      widget.formatNumber(widget.item.gsm),
                      unit: 'GSM',
                    ),
                    const SizedBox(height: 12),
                    _buildInfoItem(
                      'Berat Grade A',
                      widget.formatNumber(widget.item.gradeAWeight),
                      unit: 'KG',
                    ),
                    const SizedBox(height: 12),
                    _buildInfoItem(
                      'Total Berat',
                      widget.formatNumber(widget.item.weight),
                      unit: 'KG',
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

  Widget _buildInfoItem(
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

  Widget _buildStatusBadge(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: _getStatusColor(status).withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: _getStatusColor(status),
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'selesai':
      case 'completed':
        return Colors.green;
      case 'diproses':
      case 'in_progress':
        return Colors.orange;
      case 'menunggu diproses':
      case 'waiting':
        return Colors.blue;
      case 'dilewati':
      case 'skipped':
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }

  dynamic _getSortingGradeQty(WoListItem item, String grade) {
    if (item.sortingGrades is! List) return 0;

    for (final sortingGrade in item.sortingGrades) {
      if (sortingGrade is Map &&
          sortingGrade['grade']?.toString().trim().toUpperCase() == grade) {
        return sortingGrade['qty'] ?? 0;
      }
    }

    return 0;
  }

  double _getSortingGradePercentage(WoListItem item, String grade) {
    final gradeQty = double.tryParse(
          _getSortingGradeQty(item, grade).toString(),
        ) ??
        0;
    final totalSorting =
        double.tryParse(item.sortingQty?.toString() ?? '') ?? 0;

    if (totalSorting == 0) return 0;

    return gradeQty / totalSorting * 100;
  }
}
