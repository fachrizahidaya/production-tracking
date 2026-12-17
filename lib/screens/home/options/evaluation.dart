import 'package:flutter/material.dart';

class Evaluation extends StatefulWidget {
  final canViewReworkEvaluation;
  final reworkNotificationCount;
  final canViewBsEvaluation;
  final bsNotificationCount;
  final canViewGsmEvaluation;
  final gsmNotificationCount;

  const Evaluation(
      {super.key,
      this.bsNotificationCount,
      this.canViewBsEvaluation,
      this.canViewGsmEvaluation,
      this.canViewReworkEvaluation,
      this.gsmNotificationCount,
      this.reworkNotificationCount});

  @override
  State<Evaluation> createState() => _EvaluationState();
}

class _EvaluationState extends State<Evaluation> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Text(
            'Pilih Evaluasi',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
        ),
        if (widget.canViewReworkEvaluation)
          ListTile(
            leading: const Icon(Icons.restart_alt_outlined),
            title: const Text('Evaluasi Rework'),
            trailing: _buildWaitingCountBadge(widget.reworkNotificationCount),
            onTap: () =>
                Navigator.pop(context, '/dyeing-rework-evaluations'),
          ),
        if (widget.canViewBsEvaluation)
          ListTile(
            leading: const Icon(Icons.report_gmailerrorred_outlined),
            title: const Text('Evaluasi BS'),
            trailing: _buildWaitingCountBadge(widget.bsNotificationCount),
            onTap: () => Navigator.pop(context, '/bs-evaluations'),
          ),
        if (widget.canViewGsmEvaluation)
          ListTile(
            leading: const Icon(Icons.straighten_outlined),
            title: const Text('Evaluasi GSM'),
            trailing: _buildWaitingCountBadge(widget.gsmNotificationCount),
            onTap: () => Navigator.pop(context, '/gsm-evaluations'),
          ),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget? _buildWaitingCountBadge(int count) {
    if (count <= 0) return null;

    return UnconstrainedBox(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          count > 99 ? '99+' : count.toString(),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
