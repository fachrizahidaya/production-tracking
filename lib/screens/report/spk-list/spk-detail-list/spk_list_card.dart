import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/screens/spk/%5Bspk_id%5D.dart';

class SpkListCard extends StatefulWidget {
  final formatNumber;
  final formatDate;
  final isFirst;
  final item;

  const SpkListCard(
      {super.key, this.formatNumber, this.isFirst, this.item, this.formatDate});

  @override
  State<SpkListCard> createState() => _SpkListCardState();
}

class _SpkListCardState extends State<SpkListCard> {
  @override
  Widget build(BuildContext context) {
    final spkId = widget.item.spkId?.toString() ?? '';

    return Padding(
      padding: EdgeInsets.fromLTRB(0, widget.isFirst ? 12 : 0, 0, 12),
      child: Container(
        decoration: CustomTheme().cardTheme(),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: spkId.isEmpty
                  ? null
                  : () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SpkDetail(
                            id: spkId,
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            widget.item.spkNo,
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
                    _buildInfo(
                      'Tanggal',
                      widget.formatDate(DateTime.parse(widget.item.date)),
                    ),
                    const SizedBox(height: 12),
                    _buildInfo(
                      'Qty WO',
                      widget.formatNumber(widget.item.woQty),
                      unit: 'PCS',
                    ),
                    const SizedBox(height: 12),
                    _buildInfo(
                      'Total Sortir',
                      widget.formatNumber(widget.item.sortingQty),
                      unit: 'PCS',
                    ),
                    const SizedBox(height: 12),
                    _buildInfo(
                      'Total Packing',
                      widget.formatNumber(widget.item.packingQty),
                      unit: 'PCS',
                    ),
                    const SizedBox(height: 12),
                    _buildInfo(
                      'Grade A',
                      widget.formatNumber(widget.item.gradeA),
                      unit: 'PCS',
                      percentage: _getGradePercentage(
                          widget.item.gradeA, widget.item.sortingQty),
                    ),
                    const SizedBox(height: 12),
                    _buildInfo(
                      'Grade B',
                      widget.formatNumber(widget.item.gradeB),
                      unit: 'PCS',
                      percentage: _getGradePercentage(
                          widget.item.gradeB, widget.item.sortingQty),
                    ),
                    const SizedBox(height: 12),
                    _buildInfo(
                      'Grade BS',
                      widget.formatNumber(widget.item.gradeBs),
                      unit: 'PCS',
                      percentage: _getGradePercentage(
                          widget.item.gradeBs, widget.item.sortingQty),
                    ),
                    const SizedBox(height: 12),
                    _buildInfo(
                      'Berat 1 Lusin',
                      widget.formatNumber(widget.item.dozenWeight),
                      unit: 'KG',
                    ),
                    const SizedBox(height: 12),
                    _buildInfo(
                      'Berat Grade A',
                      widget.formatNumber(widget.item.gradeAWeight),
                      unit: 'KG',
                    ),
                    const SizedBox(height: 12),
                    _buildInfo(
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

  double _getGradePercentage(dynamic gradeQty, dynamic totalSorting) {
    final grade = double.tryParse(gradeQty?.toString() ?? '') ?? 0;
    final total = double.tryParse(totalSorting?.toString() ?? '') ?? 0;

    if (total == 0) return 0;

    return grade / total * 100;
  }

  Widget _buildInfo(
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
    final color = _getStatusColor(status);

    return Container(
      constraints: const BoxConstraints(maxWidth: 130),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        status,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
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
}
