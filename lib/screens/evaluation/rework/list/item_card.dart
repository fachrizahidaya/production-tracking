import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/screens/evaluation/rework/model/rework.dart';

class ItemCard extends StatelessWidget {
  final openReworkDetail;
  final item;
  final isFirst;
  final status;

  const ItemCard({
    super.key,
    this.openReworkDetail,
    this.item,
    this.isFirst,
    this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(0, isFirst ? 12 : 0, 0, 12),
      child: InkWell(
        onTap: () => openReworkDetail(item),
        child: Container(
          decoration: CustomTheme().cardTheme().copyWith(
                color: _getStatusColor(status),
                border: Border.all(
                  color: _getStatusBadgeColor(status).withOpacity(0.35),
                  width: 1,
                ),
              ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(12, 12, 12, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        _workOrderNo(item),
                        style: const TextStyle(
                          color: Color(0xFF234393),
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right,
                      color: Color(0xFF9AA1B2),
                      size: 28,
                    ),
                  ],
                ),
              ),
              Divider(height: 24, color: Colors.grey.shade300),
              Padding(
                padding: EdgeInsets.fromLTRB(12, 0, 12, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildReferenceLine(item),
                    const SizedBox(height: 12),
                    _buildSubmittedByItem(
                      name: _isWaitingStatus(status) ? '-' : _submittedBy(item),
                      time: _isWaitingStatus(status)
                          ? null
                          : _formatDateTime(item.endDate),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Tanggal Rework',
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                _formatDateTime(item.startDate),
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                        _buildStatusBadge(status),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReferenceLine(ReworkListItem item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildReferenceItem(
          icon: Icons.replay_outlined,
          label: 'Rework Dyeing',
          value: _dyeingNo(item),
          valueColor: const Color(0xFF234393),
        ),
        const SizedBox(height: 12),
        _buildReferenceItem(
          icon: Icons.link_outlined,
          label: 'Referensi Dyeing',
          value: _reworkReferenceNo(item),
        ),
        const SizedBox(height: 12),
        _buildMaterialItem(item),
      ],
    );
  }

  Widget _buildReferenceItem({
    required IconData icon,
    required String label,
    required String value,
    Color? valueColor,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: valueColor ?? const Color(0xFF3E3F49),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMaterialItem(ReworkListItem item) {
    final code = _itemCode(item);
    final name = _itemName(item);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Material',
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          code,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Color(0xFF3E3F49),
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (name != '-') ...[
          const SizedBox(height: 2),
          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 13,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildStatusBadge(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: _getStatusBadgeColor(status),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: _getStatusBadgeTextColor(status),
        ),
      ),
    );
  }

  Color _getStatusBadgeColor(String status) {
    switch (status.toLowerCase()) {
      case 'direview':
      case 'reviewed':
      case 'selesai':
      case 'completed':
        return CustomTheme().colors('primary');
      case 'menunggu':
      case 'waiting':
        return const Color(0xFFFFD54F);
      default:
        return Colors.grey.shade600;
    }
  }

  Color _getStatusBadgeTextColor(String status) {
    switch (status.toLowerCase()) {
      case 'menunggu':
      case 'waiting':
      default:
        return Colors.white;
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'direview':
      case 'reviewed':
      case 'selesai':
      case 'completed':
        return const Color(0xFFF2F7FF);
      case 'menunggu':
      case 'waiting':
        return const Color(0xFFFFFBEA);
      case 'dilewati':
      case 'skipped':
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }

  String _formatDateTime(dynamic value) {
    if (value == null || value.toString().isEmpty) return '-';
    final parsed = DateTime.tryParse(value.toString());
    if (parsed == null) return _display(value);

    final local = parsed.toLocal();
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];
    return '${local.day} ${months[local.month - 1]} ${local.year}, '
        '${_twoDigits(local.hour)}.${_twoDigits(local.minute)}';
  }

  Widget _buildSubmittedByItem({
    required String name,
    String? time,
  }) {
    final hasTime = time != null && time.trim().isNotEmpty && time != '-';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Diisi oleh',
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 3),
        Row(
          children: [
            if (name != '-' || !hasTime)
              Text(
                name == '-' ? '-' : '$name${hasTime ? ', ' : ''}',
                style: const TextStyle(
                  color: Color(0xFF3E3F49),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            if (hasTime)
              Text(
                time,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 16,
                ),
              ),
          ],
        ),
      ],
    );
  }

  String _twoDigits(int number) => number.toString().padLeft(2, '0');
  String _display(dynamic value) =>
      value?.toString().trim().isNotEmpty == true ? value.toString() : '-';
  String _dyeingNo(ReworkListItem item) =>
      _display(_map(item.dyeing)['dyeing_no'] ?? _map(item.dyeing)['no']);
  Map<String, dynamic> _map(dynamic value) =>
      value is Map ? Map<String, dynamic>.from(value) : {};
  bool _isWaitingStatus(String status) {
    final normalized = status.toLowerCase();
    return normalized == 'menunggu' || normalized == 'waiting';
  }

  String _itemCode(ReworkListItem item) =>
      _display(_materialItem(item)['code']);

  String _itemName(ReworkListItem item) =>
      _display(_materialItem(item)['name']);
  Map<String, dynamic> _materialItem(ReworkListItem item) {
    final woItems = _map(item.wo)['items'];
    if (woItems is List && woItems.isNotEmpty) {
      return _map(woItems.first);
    }
    return _map(item.item);
  }

  String _workOrderNo(ReworkListItem item) => _display(
      _map(item.wo)['wo_no'] ?? _map(item.wo)['number'] ?? _map(item.wo)['no']);
  String _submittedBy(ReworkListItem item) {
    final submitted = _map(item.submitted);
    return _display(submitted['name'] ??
        submitted['full_name'] ??
        submitted['username'] ??
        item.submitted);
  }

  String _reworkReferenceNo(ReworkListItem item) {
    final reference = _map(item.reworkReference).isNotEmpty
        ? _map(item.reworkReference)
        : _map(_map(item.dyeing)['rework_reference']);
    return _display(reference['dyeing_no'] ??
        reference['no'] ??
        reference['reference_no'] ??
        item.reworkReference);
  }
}
