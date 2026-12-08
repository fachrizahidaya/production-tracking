// ignore_for_file: file_names

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/appbar/custom_app_bar.dart';
import 'package:textile_tracking/components/master/container/template.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/components/process/create/greige_info_tab.dart';
import 'package:textile_tracking/helpers/util/format_html.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';
import 'package:textile_tracking/models/option/option_greige_order.dart';

class GreigeOrderDetail extends StatefulWidget {
  final String id;

  const GreigeOrderDetail({
    super.key,
    required this.id,
  });

  @override
  State<GreigeOrderDetail> createState() => _GreigeOrderDetailState();
}

class _GreigeOrderDetailState extends State<GreigeOrderDetail>
    with SingleTickerProviderStateMixin {
  final OptionGreigeOrderService _greigeOrderService =
      OptionGreigeOrderService();
  late final TabController _tabController;
  bool _firstLoading = true;
  String? _errorMessage;
  Map<String, dynamic> data = {};

  static const _tabs = [
    'Informasi',
    'Proses Greige',
    'Catatan',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
    _tabController.addListener(() {
      if (mounted) setState(() {});
    });
    _getDataView();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _getDataView() async {
    setState(() {
      _firstLoading = true;
      _errorMessage = null;
    });

    try {
      await _greigeOrderService.getDataView(widget.id);

      if (!mounted) return;
      setState(() {
        data = _greigeOrderService.dataView;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.toString();
      });
    } finally {
      if (mounted) {
        setState(() {
          _firstLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width <= 600;

    return Scaffold(
      backgroundColor: const Color(0xFFf9fafc),
      appBar: CustomAppBar(
        title: 'Detail Order Greige',
        onReturn: () {
          Navigator.pop(context);
        },
      ),
      body: SafeArea(
        child: Column(
          children: [
            isMobile ? _buildMobileBadgeTabs() : _buildDesktopTabs(),
            Expanded(
              child: _errorMessage != null
                  ? _ErrorView(
                      message: _errorMessage!,
                      onRetry: _getDataView,
                    )
                  : TabBarView(
                      controller: _tabController,
                      children: [
                        GreigeInfoTab(
                          data: data,
                          isLoading: _firstLoading,
                        ),
                        _GreigeOrderProcessTab(
                          data: data,
                          isLoading: _firstLoading,
                        ),
                        _GreigeOrderNoteTab(
                          data: data,
                          isLoading: _firstLoading,
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopTabs() {
    return Container(
      color: Colors.white,
      child: TabBar(
        controller: _tabController,
        isScrollable: false,
        tabs: _tabs.map((title) => Tab(text: title)).toList(),
      ),
    );
  }

  Widget _buildMobileBadgeTabs() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(0, 12, 0, 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            for (var index = 0; index < _tabs.length; index++) ...[
              if (index > 0) const SizedBox(width: 8),
              InkWell(
                onTap: () => _tabController.animateTo(index),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: _tabController.index == index
                        ? Colors.blue.shade800
                        : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _tabController.index == index
                          ? Colors.blue.shade800
                          : Colors.grey.shade300,
                    ),
                  ),
                  child: Text(
                    _tabs[index],
                    style: TextStyle(
                      color: _tabController.index == index
                          ? Colors.white
                          : Colors.grey.shade800,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _GreigeOrderProcessTab extends StatelessWidget {
  final Map<String, dynamic> data;
  final bool isLoading;

  const _GreigeOrderProcessTab({
    required this.data,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final processes = _buildProcessItems(data);
    final beamCode = data['beam_code']?.toString().trim() ?? '';
    final beamName = data['beam_name']?.toString().trim() ?? '';
    final hasBeam = beamCode.isNotEmpty || beamName.isNotEmpty;

    if (processes.isEmpty && !hasBeam) {
      return NoData();
    }

    return GridView.builder(
      padding: CustomTheme().padding('content'),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 520,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 1.25,
      ),
      itemCount: processes.length + (hasBeam ? 1 : 0),
      itemBuilder: (context, index) {
        if (hasBeam && index == 0) {
          return _GreigeBeamCard(
            beamCode: beamCode.isEmpty ? '-' : beamCode,
            beamName: beamName.isEmpty ? '-' : beamName,
          );
        }

        final processIndex = hasBeam ? index - 1 : index;
        return _GreigeProcessCard(item: processes[processIndex]);
      },
    );
  }

  List<Map<String, dynamic>> _buildProcessItems(Map<String, dynamic> source) {
    final rawProcesses = source['processes'];
    if (rawProcesses is List) {
      return rawProcesses
          .whereType<Map>()
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
    }

    const processKeys = {
      'warping': 'Warping',
      'sizing': 'Sizing',
      'weaving': 'Weaving',
      'shearing': 'Shearing',
    };

    return processKeys.entries
        .map((entry) {
          final value = source[entry.key] ?? source['${entry.key}s'];
          final items = _listValue(value);
          final direct =
              value is Map ? [Map<String, dynamic>.from(value)] : items;

          return {
            'key': entry.key,
            'label': entry.value,
            'data': direct,
          };
        })
        .where((item) => (item['data'] as List).isNotEmpty)
        .toList();
  }
}

class _GreigeBeamCard extends StatelessWidget {
  final String beamCode;
  final String beamName;

  const _GreigeBeamCard({
    required this.beamCode,
    required this.beamName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: CustomTheme()
                        .buttonColor('primary')
                        .withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.inventory_2_outlined,
                    color: CustomTheme().buttonColor('primary'),
                  ),
                ),
                Text(
                  'Beam',
                  style: TextStyle(
                    fontSize: CustomTheme().fontSize('lg'),
                    fontWeight: CustomTheme().fontWeight('bold'),
                    color: Colors.grey.shade800,
                  ),
                ),
              ].separatedBy(CustomTheme().hGap('md')),
            ),
            const Divider(height: 28),
            Text(
              beamCode,
              style: TextStyle(
                fontSize: CustomTheme().fontSize('md'),
                fontWeight: CustomTheme().fontWeight('semibold'),
                color: Colors.grey.shade800,
              ),
            ),
            Text(
              beamName,
              style: TextStyle(
                fontSize: CustomTheme().fontSize('md'),
                color: Colors.grey.shade700,
              ),
            ),
          ].separatedBy(CustomTheme().vGap('md')),
        ),
      ),
    );
  }
}

class _GreigeProcessCard extends StatelessWidget {
  final Map<String, dynamic> item;

  const _GreigeProcessCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final data = _listValue(item['data']);
    final first = data.isNotEmpty ? data.first : <String, dynamic>{};
    final label = item['label']?.toString() ?? _formatType(item['key']);
    final status = data.isEmpty
        ? 'Belum Diproses'
        : first['status']?.toString() ?? 'Belum Diproses';
    final number = first['${item['key']}_no'] ??
        first['process_no'] ??
        first['no'] ??
        first['code'] ??
        '-';

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: CustomTheme()
                        .buttonColor('primary')
                        .withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    _processIcon(label),
                    color: CustomTheme().buttonColor('primary'),
                  ),
                ),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: CustomTheme().fontSize('lg'),
                      fontWeight: CustomTheme().fontWeight('bold'),
                      color: Colors.grey.shade800,
                    ),
                  ),
                ),
                _StatusPill(status: status),
              ].separatedBy(CustomTheme().hGap('md')),
            ),
            const Divider(height: 28),
            _InfoLine('No. Proses', number.toString()),
            _InfoLine('Mulai', _formatDateTime(first['start_time'])),
            _InfoLine('Selesai', _formatDateTime(first['end_time'])),
            if (first['machine'] != null)
              _InfoLine('Mesin', _machineName(first['machine'])),
          ].separatedBy(CustomTheme().vGap('md')),
        ),
      ),
    );
  }

  IconData _processIcon(String label) {
    final lower = label.toLowerCase();
    if (lower.contains('warping')) return Icons.account_tree_outlined;
    if (lower.contains('sizing')) return Icons.straighten_outlined;
    if (lower.contains('weaving')) return Icons.grid_on_outlined;
    if (lower.contains('shearing')) return Icons.cut_outlined;
    return Icons.settings_outlined;
  }
}

class _GreigeOrderNoteTab extends StatelessWidget {
  final Map<String, dynamic> data;
  final bool isLoading;

  const _GreigeOrderNoteTab({
    required this.data,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final notes = _noteItems(data);

    if (notes.isEmpty) {
      return NoData();
    }

    return ListView.separated(
      padding: CustomTheme().padding('content'),
      separatorBuilder: (context, index) => CustomTheme().vGap('2xl'),
      itemCount: notes.length,
      itemBuilder: (context, index) {
        final item = notes[index];
        return TemplateCard(
          title: item['label']?.toString() ?? 'Catatan',
          icon: Icons.note_alt_outlined,
          child: Text(
            htmlToPlainText(item['content']?.toString() ?? '-'),
            style: TextStyle(
              fontSize: CustomTheme().fontSize('lg'),
              color: Colors.grey.shade800,
              height: 1.5,
            ),
          ),
        );
      },
    );
  }

  List<Map<String, dynamic>> _noteItems(Map<String, dynamic> source) {
    final rawNotes = source['notes'];
    if (rawNotes is List) {
      return rawNotes
          .whereType<Map>()
          .map((item) => Map<String, dynamic>.from(item))
          .where((item) => item['content']?.toString().isNotEmpty == true)
          .toList();
    }

    if (rawNotes != null && rawNotes.toString().isNotEmpty) {
      return [
        {
          'label': 'Catatan Order Greige',
          'content': rawNotes.toString(),
        }
      ];
    }

    return [];
  }
}

class _StatusPill extends StatelessWidget {
  final String status;

  const _StatusPill({required this.status});

  @override
  Widget build(BuildContext context) {
    final isDone = status.toLowerCase().contains('selesai');
    final color = isDone ? Colors.green : CustomTheme().buttonColor('primary');

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.24)),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontSize: CustomTheme().fontSize('xs'),
          fontWeight: CustomTheme().fontWeight('bold'),
        ),
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  final String label;
  final String value;

  const _InfoLine(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: CustomTheme().fontSize('sm'),
              fontWeight: CustomTheme().fontWeight('semibold'),
            ),
          ),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.grey.shade800,
              fontSize: CustomTheme().fontSize('sm'),
              fontWeight: CustomTheme().fontWeight('bold'),
            ),
          ),
        ),
      ].separatedBy(CustomTheme().hGap('md')),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, size: 42, color: Colors.red.shade400),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade700),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: onRetry,
              child: const Text('Coba Lagi'),
            ),
          ],
        ),
      ),
    );
  }
}

List<Map<String, dynamic>> _listValue(dynamic value) {
  if (value is List) {
    return value
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }

  return <Map<String, dynamic>>[];
}

String _formatDateTime(dynamic value) {
  if (value == null || value.toString().isEmpty) return '-';

  try {
    return DateFormat('dd MMM yyyy, HH.mm')
        .format(DateTime.parse(value.toString()).toLocal());
  } catch (_) {
    return value.toString();
  }
}

String _formatType(dynamic value) {
  if (value == null || value.toString().isEmpty) return '-';

  return value
      .toString()
      .split('_')
      .map((word) =>
          word.isEmpty ? word : '${word[0].toUpperCase()}${word.substring(1)}')
      .join(' ');
}

String _machineName(dynamic value) {
  if (value is! Map) return '-';

  final machine = Map<String, dynamic>.from(value);
  final code = machine['code']?.toString();
  final name = machine['name']?.toString();

  if ((code == null || code.isEmpty) && (name == null || name.isEmpty)) {
    return '-';
  }

  return [
    if (code != null && code.isNotEmpty) code,
    if (name != null && name.isNotEmpty) name,
  ].join(' - ');
}
