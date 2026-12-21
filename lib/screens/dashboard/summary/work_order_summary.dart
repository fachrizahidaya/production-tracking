import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';
import 'package:textile_tracking/screens/dashboard/summary/category.dart';
import 'package:textile_tracking/screens/dashboard/summary/content.dart';
import 'package:textile_tracking/screens/dashboard/summary/header.dart';

class WorkOrderSummary extends StatefulWidget {
  final data;
  final greigeData;
  final handleRefetch;
  final dariTanggal;
  final sampaiTanggal;
  final filterWidget;
  final isFetching;
  final bool isMobile;
  final void Function(String startDate, String endDate)? onDateRangeSelected;

  const WorkOrderSummary({
    super.key,
    this.data,
    this.greigeData,
    this.handleRefetch,
    this.dariTanggal,
    this.filterWidget,
    this.sampaiTanggal,
    this.isFetching,
    this.isMobile = true,
    this.onDateRangeSelected,
  });

  @override
  State<WorkOrderSummary> createState() => _WorkOrderSummaryState();
}

class _WorkOrderSummaryState extends State<WorkOrderSummary>
    with TickerProviderStateMixin {
  String selectedProcess = 'All';
  late TabController _tabController;
  int selectedIndex = 0;
  String selectedCategory = 'production';

  @override
  void initState() {
    _tabController = TabController(
      length: processFilters.length,
      vsync: this,
    );

    _tabController.addListener(() {
      if (_tabController.indexIsChanging) return;

      setState(() {
        selectedIndex = _tabController.index;
      });

      _refetchByTab(_tabController.index);
    });
    super.initState();
  }

  void _refetchByTab(int index) {
    final status = _mapStatusFilter(processFilters[index]);

    widget.handleRefetch(
      status: status,
      fromDate: widget.dariTanggal,
      toDate: widget.sampaiTanggal,
    );
  }

  String? _mapStatusFilter(String filter) {
    switch (filter) {
      case 'Semua':
        return '';
      case 'Selesai':
        return 'completed';
      case 'Dilewati':
        return 'skipped';
      case 'Diproses':
        return 'in_progress';
      case 'Menunggu Diproses':
        return 'waiting';
      default:
        return '';
    }
  }

  final List<String> processFilters = [
    'Semua',
    'Selesai',
    'Dilewati',
    'Diproses',
    'Menunggu Diproses',
  ];

  Future<void> _selectDateRange(BuildContext sheetContext) async {
    final now = DateTime.now();
    final start =
        _parseDate(widget.dariTanggal) ?? DateTime(now.year, now.month, 1);
    final end = _parseDate(widget.sampaiTanggal) ?? now;

    final picked = await showDateRangePicker(
      context: sheetContext,
      firstDate: DateTime(2020),
      lastDate: DateTime(2101),
      initialDateRange: DateTimeRange(start: start, end: end),
    );

    if (picked == null) return;

    widget.onDateRangeSelected?.call(
      _toApiDate(picked.start),
      _toApiDate(picked.end),
    );

    if (sheetContext.mounted) {
      Navigator.pop(sheetContext);
    }
  }

  void _openDateFilterSheet() {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      enableDrag: true,
      isDismissible: true,
      isScrollControlled: true,
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(sheetContext).viewInsets.bottom,
          ),
          child: Container(
            padding: const EdgeInsets.fromLTRB(0, 16.0, 0, 64.0),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: CustomTheme().padding('card-detail'),
                  child: Text(
                    'Filter Proses Produksi',
                    style: TextStyle(
                      height: 1,
                      fontSize: CustomTheme().fontSize('xl'),
                      fontWeight: CustomTheme().fontWeight('bold'),
                    ),
                  ),
                ),
                const Divider(),
                Container(
                  padding: CustomTheme().padding('card-detail'),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tanggal',
                        style: TextStyle(
                          fontSize: CustomTheme().fontSize('md'),
                          fontWeight: CustomTheme().fontWeight('semibold'),
                          color: Colors.grey[700],
                        ),
                      ),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: () => _selectDateRange(sheetContext),
                        child: Container(
                          width: double.infinity,
                          decoration: CustomTheme().cardTheme(),
                          padding: const EdgeInsets.all(12),
                          child: Text(
                            '${_formatDate(widget.dariTanggal)} - '
                            '${_formatDate(widget.sampaiTanggal)}',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ].separatedBy(CustomTheme().vGap('xl')),
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  bool get _isGreigeActive => selectedCategory == 'greige';

  bool get _isDateFiltered {
    final now = DateTime.now();
    final defaultStart = DateTime(now.year, now.month, 1);
    final start = _parseDate(widget.dariTanggal);
    final end = _parseDate(widget.sampaiTanggal);

    if (start == null || end == null) return false;

    final sameStart = start.year == defaultStart.year &&
        start.month == defaultStart.month &&
        start.day == defaultStart.day;
    final sameEnd =
        end.year == now.year && end.month == now.month && end.day == now.day;

    return !(sameStart && sameEnd);
  }

  List<dynamic> get _activeData {
    final data = _isGreigeActive ? widget.greigeData : widget.data;
    return data is List ? data : [];
  }

  bool get _showProgress {
    final filter = processFilters[selectedIndex];
    return filter == 'Semua';
  }

  Map<String, dynamic> _mapApiToSummaryCard(Map<String, dynamic> item) {
    final waitingList = item['waiting'] as List? ?? [];
    final onProgressList = item['in_progress'] as List? ?? [];
    final finishedList = item['completed'] as List? ?? [];
    final skippedList = item['skipped'] as List? ?? [];

    return {
      'name': item['process_name'],
      'summary': {
        'completed': finishedList.length,
        'in_progress': onProgressList.length,
        'waiting': waitingList.length,
        'skipped': skippedList.length,
      },
      'waiting': waitingList,
      'in_progress': onProgressList,
      'completed': finishedList,
      'skipped': skippedList,
      'hasOverdueWaiting': _hasOverdueWaiting(waitingList),
    };
  }

  String? _processRoute(String? name) {
    if (name == null || name.isEmpty) return null;

    final key = name.trim().toLowerCase();

    const routes = {
      'dyeing': '/dyeings',
      'press': '/press',
      'tumbler': '/tumblers',
      'stenter': '/stenters',
      'long slitting': '/long-slittings',
      'long sitting': '/long-slittings',
      'long hemming': '/long-hemmings',
      'cross cutting': '/cross-cuttings',
      'sewing': '/sewings',
      'embroidery': '/embroideries',
      'sorting': '/sortings',
      'packing': '/packings',
      'printing': '/printings',
      'weaving': '/weavings',
      'sizing': '/sizings',
      'warping': '/warpings',
      'shearing': '/shearings',
      'dyeing preparation': '/dyeing-preparations',
      'persiapan dyeing': '/dyeing-preparations',
    };

    return routes[key];
  }

  void _navigateToProcess(BuildContext context, String? name) {
    final route = _processRoute(name);
    if (route == null) return;
    Navigator.pushNamed(context, route);
  }

  bool _hasOverdueWaiting(List waiting) {
    return waiting.any((wo) => wo['overdue'] == true);
  }

  String _formatDate(dynamic date) {
    if (date == null) return '-';

    DateTime? parsedDate;

    if (date is DateTime) {
      parsedDate = date;
    } else {
      parsedDate = DateTime.tryParse(date.toString());
    }

    if (parsedDate == null) {
      return date.toString();
    }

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

    return '${parsedDate.day} ${months[parsedDate.month - 1]} ${parsedDate.year}';
  }

  String _toApiDate(DateTime date) {
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
  }

  DateTime? _parseDate(dynamic date) {
    if (date == null) return null;
    if (date is DateTime) return date;
    return DateTime.tryParse(date.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Header(
              isMobile: widget.isMobile,
              handleRefetch: widget.handleRefetch,
              isDateFiltered: _isDateFiltered,
              isGreigeActive: _isGreigeActive,
              openDateFilterSheet: _openDateFilterSheet,
              openFilter: _openFilter,
            ),
            Category(
              selectedCategory: selectedCategory,
            ),
          ],
        ),
        const SizedBox(height: 12),
        Content(
          isMobile: widget.isMobile,
          activeData: _activeData,
          isFetching: widget.isFetching,
          isGreigeActive: _isGreigeActive,
          mapApiToSummaryCard: _mapApiToSummaryCard,
          navigateToProcess: _navigateToProcess,
          processFilters: processFilters,
          selectedIndex: selectedIndex,
          showProgress: _showProgress,
        ),
      ],
    );
  }

  void _openFilter() {
    if (widget.filterWidget == null) return;

    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      enableDrag: true,
      isDismissible: true,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return widget.filterWidget!;
      },
    );
  }
}
