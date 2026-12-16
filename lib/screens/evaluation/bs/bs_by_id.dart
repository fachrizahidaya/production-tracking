import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/appbar/custom_app_bar.dart';
import 'package:textile_tracking/components/master/container/template.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/screens/evaluation/bs/bs_edit.dart';
import 'package:textile_tracking/screens/evaluation/bs/detail/category.dart';
import 'package:textile_tracking/screens/evaluation/bs/detail/info.dart';
import 'package:textile_tracking/screens/evaluation/evaluation_attachments.dart';
import 'package:textile_tracking/screens/evaluation/bs/bs_list.dart';
import 'package:textile_tracking/services/report_service.dart';

class BsDetailLoadingScreen extends StatefulWidget {
  final dynamic id;
  final bool returnToList;

  const BsDetailLoadingScreen({
    super.key,
    required this.id,
    this.returnToList = false,
  });

  @override
  State<BsDetailLoadingScreen> createState() => _BsDetailLoadingScreenState();
}

class _BsDetailLoadingScreenState extends State<BsDetailLoadingScreen> {
  final ReportService _reportService = ReportService();
  Object? _error;

  @override
  void initState() {
    super.initState();
    _loadDetail();
  }

  Future<void> _loadDetail() async {
    setState(() => _error = null);

    try {
      final data = await _reportService.getBsDetail(widget.id);
      if (!mounted) return;

      final status = data['status']?.toString().toLowerCase() ?? '';
      final isWaiting = status == 'menunggu' || status == 'waiting';

      final message = await Navigator.push<String>(
        context,
        MaterialPageRoute(
          builder: (context) =>
              isWaiting ? BsEditScreen(data: data) : BsDetailScreen(data: data),
        ),
      );

      if (!mounted) return;
      if (widget.returnToList) {
        _replaceWithBsList(message: message);
      } else {
        Navigator.pop(context, message);
      }
    } catch (error) {
      if (!mounted) return;
      setState(() => _error = error);
    }
  }

  void _replaceWithBsList({String? message}) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => BsList(
          savedMessage: message,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Detail Evaluasi BS',
        onReturn: widget.returnToList
            ? _replaceWithBsList
            : () => Navigator.pop(context),
      ),
      backgroundColor: const Color(0xFFf9fafc),
      body: Center(
        child: _error == null
            ? const CircularProgressIndicator()
            : Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Gagal mengambil detail BS',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _loadDetail,
                      child: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

class BsDetailScreen extends StatefulWidget {
  final Map<String, dynamic> data;

  const BsDetailScreen({super.key, required this.data});

  @override
  State<BsDetailScreen> createState() => _BsDetailScreenState();
}

class _BsDetailScreenState extends State<BsDetailScreen> {
  final TextEditingController _reasonController = TextEditingController();
  final TextEditingController _preventivePlanController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    _reasonController.text = widget.data['reason']?.toString() ?? '';
    _preventivePlanController.text =
        widget.data['preventivePlan']?.toString() ?? '';
  }

  @override
  void dispose() {
    _reasonController.dispose();
    _preventivePlanController.dispose();
    super.dispose();
  }

  bool get _isCompleted {
    final status = widget.data['status']?.toString().toLowerCase();
    return status == 'direview' ||
        status == 'reviewed' ||
        status == 'selesai' ||
        status == 'completed';
  }

  Future<void> _openEditScreen() async {
    final message = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => BsEditScreen(data: widget.data),
      ),
    );

    if (message != null && message.trim().isNotEmpty && mounted) {
      Navigator.pop(context, message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Detail Evaluasi BS',
        onReturn: () => Navigator.pop(context),
        onEdit: _isCompleted ? _openEditScreen : null,
      ),
      backgroundColor: const Color(0xFFf9fafc),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(0, 16, 0, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                child: BsInfo(data: widget.data),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                child: BsCategory(data: widget.data),
              ),
              const SizedBox(height: 16),
              _buildReadOnlyCard(
                'Alasan dan Penyebab',
                _reasonController.text,
                updatedAt: widget.data['reason_updated_at']?.toString(),
                historyField: 'reason',
              ),
              const SizedBox(height: 16),
              _buildReadOnlyCard(
                'Rencana Pencegahan',
                _preventivePlanController.text,
                updatedAt:
                    widget.data['preventive_plan_updated_at']?.toString(),
                historyField: 'preventive_plan',
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                child: EvaluationAttachmentGallery(
                  attachments: widget.data['attachments'],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReadOnlyCard(
    String label,
    String value, {
    String? updatedAt,
    String? historyField,
  }) {
    final hasUpdatedAt =
        updatedAt != null && updatedAt.trim().isNotEmpty && updatedAt != '-';
    final current = value.isEmpty ? '-' : value;
    final historyItems = historyField == null
        ? const <Map<String, dynamic>>[]
        : _fieldHistoryItems(historyField);
    final versions = _historyVersions(historyItems);
    final previousVersions = versions.length > 1
        ? versions.sublist(0, versions.length - 1)
        : const <Map<String, dynamic>>[];
    final latestVersion = versions.isNotEmpty ? versions.last : null;
    final latestMeta = latestVersion != null
        ? _historyActorMeta(latestVersion)
        : (hasUpdatedAt ? _formatDateTime(updatedAt!) : null);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: TemplateCard(
        title: label,
        icon: Icons.description_outlined,
        child: Align(
          alignment: Alignment.centerLeft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final previous in previousVersions) ...[
                Text(
                  previous['value'].toString(),
                  style: TextStyle(
                    fontSize: CustomTheme().fontSize('base'),
                    color: Colors.grey.shade500,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _historyActorMeta(previous),
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 12),
              ],
              Text(
                current,
                style: TextStyle(
                  fontSize: CustomTheme().fontSize('base'),
                  fontWeight: CustomTheme().fontWeight('semibold'),
                  color: Colors.grey[800],
                ),
              ),
              if (latestMeta != null) ...[
                const SizedBox(height: 8),
                Text(
                  latestMeta,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  List<Map<String, dynamic>> get _histories {
    final raw = widget.data['histories'];
    if (raw is! List) return [];
    return raw
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }

  String _historyFieldLabel(String? field) {
    switch (field) {
      case 'reason':
        return 'Alasan dan Penyebab';
      case 'action_plan':
        return 'Rencana Tindakan';
      case 'preventive_plan':
        return 'Rencana Pencegahan';
      default:
        return field?.toString() ?? '-';
    }
  }

  List<Map<String, dynamic>> _fieldHistoryItems(String field) {
    Map<String, dynamic>? group;
    final expectedLabel = _historyFieldLabel(field).toLowerCase();
    for (final history in _histories) {
      final historyField = history['field']?.toString();
      final label = history['label']?.toString().trim().toLowerCase() ?? '';
      if (historyField == field || label == expectedLabel) {
        group = history;
        break;
      }
    }
    if (group == null) return [];

    final items = List<Map<String, dynamic>>.from(_historyItems(group));
    items.sort((a, b) {
      final aDate = DateTime.tryParse(a['created_at']?.toString() ?? '');
      final bDate = DateTime.tryParse(b['created_at']?.toString() ?? '');
      if (aDate == null || bDate == null) return 0;
      return aDate.compareTo(bDate);
    });
    return items;
  }

  List<Map<String, dynamic>> _historyItems(Map<String, dynamic> group) {
    final raw = group['items'];
    if (raw is! List) return [];
    return raw
        .whereType<Map>()
        .where((item) => item['new_value'] != null)
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }

  List<Map<String, dynamic>> _historyVersions(
    List<Map<String, dynamic>> historyItems,
  ) {
    final versions = <Map<String, dynamic>>[];
    for (final item in historyItems) {
      final text = _historyDisplayValue(item['new_value']);
      if (text.isEmpty) continue;
      versions.add({
        'value': text,
        'isInitial': item['old_value'] == null,
        'changed_by': item['changed_by'],
        'created_at': item['created_at'],
      });
    }
    return versions;
  }

  String _personName(dynamic person) {
    if (person is Map) {
      final name = person['name'] ?? person['full_name'];
      if (name != null && name.toString().trim().isNotEmpty)
        return name.toString();
    }
    return '-';
  }

  String _formatDateTime(String value) {
    final date = DateTime.tryParse(value);
    if (date == null) return value;
    final local = date.toLocal();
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
      'Des'
    ];
    return '${local.day} ${months[local.month - 1]} ${local.year}, '
        '${local.hour.toString().padLeft(2, '0')}.${local.minute.toString().padLeft(2, '0')}';
  }

  String _historyActorMeta(Map<String, dynamic> version) {
    final isInitial = version['isInitial'] == true;
    final prefix = isInitial ? 'Diisi oleh' : 'Diubah oleh';
    return '$prefix ${_personName(version['changed_by'])}, '
        '${_formatDateTime(version['created_at']?.toString() ?? '-')}';
  }

  String _historyDisplayValue(dynamic value) {
    if (value == null) return '';
    if (value is List) {
      return value.map((item) => item.toString()).join(', ').trim();
    }
    return value.toString().trim();
  }
}
