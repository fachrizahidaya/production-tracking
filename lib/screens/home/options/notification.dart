import 'package:flutter/material.dart';

class NotificationOption extends StatefulWidget {
  final bsRateAnomalyCount;
  final packingGsmAnomalyCount;
  final processInputAnomalyCount;
  final stockPackingAnomalyCount;

  const NotificationOption(
      {super.key,
      this.bsRateAnomalyCount,
      this.packingGsmAnomalyCount,
      this.processInputAnomalyCount,
      this.stockPackingAnomalyCount});

  @override
  State<NotificationOption> createState() => _NotificationOptionState();
}

class _NotificationOptionState extends State<NotificationOption> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Text(
            'Jenis Anomali',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.warning_amber_outlined),
          title: const Text('BS melebihi 3%'),
          trailing: _buildWaitingCountBadge(widget.bsRateAnomalyCount),
          onTap: () => Navigator.pop(context, '/bs-anomalies'),
        ),
        ListTile(
          leading: const Icon(Icons.straighten_outlined),
          title: const Text('GSM Packing'),
          trailing: _buildWaitingCountBadge(widget.packingGsmAnomalyCount),
          onTap: () => Navigator.pop(context, '/gsm-anomalies'),
        ),
        ListTile(
          leading: const Icon(Icons.input_outlined),
          title: const Text('Input Proses'),
          trailing: _buildWaitingCountBadge(widget.processInputAnomalyCount),
          onTap: () => Navigator.pop(context, '/process-anomalies'),
        ),
        ListTile(
          leading: const Icon(Icons.input_outlined),
          title: const Text('Stok Packing dipakai'),
          trailing: _buildWaitingCountBadge(widget.stockPackingAnomalyCount),
          onTap: () => Navigator.pop(context, '/stock-usage-anomalies'),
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
