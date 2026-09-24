import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/appbar/custom_app_bar.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/models/report/sorting_result.dart';
import 'package:textile_tracking/screens/report/service.dart';
<<<<<<< HEAD
<<<<<<< HEAD
import 'package:textile_tracking/screens/work-order/%5Bwork_order_id%5D.dart';
=======
>>>>>>> 951ed051 (feat:)
=======
import 'package:textile_tracking/screens/work-order/%5Bwork_order_id%5D.dart';
>>>>>>> 08f228c3 (fix: report)

class SortingResultDetailScreen extends StatefulWidget {
  final DateTime startDate;
  final DateTime endDate;
  final String sort;
  final String search;
  final dynamic formatNumber;

  const SortingResultDetailScreen({
    super.key,
    required this.startDate,
    required this.endDate,
    required this.sort,
    this.search = '',
    this.formatNumber,
  });

  @override
  State<SortingResultDetailScreen> createState() =>
      _SortingResultDetailScreenState();
}

class _SortingResultDetailScreenState extends State<SortingResultDetailScreen> {
  final ReportService _reportService = ReportService();
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  final List<SortingResultItem> _items = [];

  Timer? _searchDebounce;
  late DateTime _startDate;
  late DateTime _endDate;
  late String _sort;
  String _search = '';
  int _page = 1;
  bool _loading = false;
  bool _loadingMore = false;
  bool _hasMore = false;

  @override
  void initState() {
    super.initState();

    _startDate = widget.startDate;
    _endDate = widget.endDate;
    _sort = widget.sort;
    _search = widget.search;
    _searchController.text = widget.search;

    _scrollController.addListener(_onScroll);
    _loadSortingResult();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    _searchDebounce?.cancel();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final position = _scrollController.position;

    if (position.pixels >= position.maxScrollExtent - 100) {
      _loadMoreSortingResult();
    }
  }

  void _onSearchChanged(String value) {
    _searchDebounce?.cancel();

    _searchDebounce = Timer(
      const Duration(milliseconds: 500),
      () async {
        final search = value.trim();

        if (search == _search) {
          return;
        }

        _search = search;

        await _loadSortingResult();
      },
    );
  }

  Future<void> _loadSortingResult() async {
    if (_loading) return;

    setState(() {
      _loading = true;
      _page = 1;
      _hasMore = true;
      _items.clear();
    });

    try {
      final result = await _reportService.getSortingResult(
        startDate: _startDate,
        endDate: _endDate,
        page: 1,
        perPage: 20,
        sort: _sort,
        search: _search,
      );

      if (!mounted) return;

      setState(() {
        _items.addAll(result.data);
        _page = result.currentPage;
        _hasMore = result.currentPage < result.lastPage;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _loading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal mengambil data laporan: $e')),
      );
    }
  }

  Future<void> _loadMoreSortingResult() async {
    if (_loading || _loadingMore || !_hasMore) {
      return;
    }

    setState(() {
      _loadingMore = true;
    });

    try {
      final nextPage = _page + 1;

      final result = await _reportService.getSortingResult(
        startDate: _startDate,
        endDate: _endDate,
        page: nextPage,
        perPage: 20,
        sort: _sort,
        search: _search,
      );

      if (!mounted) return;

      setState(() {
        _items.addAll(result.data);
        _page = result.currentPage;
        _hasMore = result.currentPage < result.lastPage;
        _loadingMore = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _loadingMore = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Gagal mengambil data berikutnya: $e',
          ),
        ),
      );
    }
  }

  Future<void> _showFilter() async {
    DateTime tempStartDate = _startDate;
    DateTime tempEndDate = _endDate;
    String tempSort = _sort;

    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
              ),
              child: SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Filter Hasil Sortir',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(Icons.close),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Periode Tanggal',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    InkWell(
                      onTap: () async {
                        final picked = await showDateRangePicker(
                          context: context,
                          firstDate: DateTime(2020),
                          lastDate: DateTime.now(),
                          initialDateRange: DateTimeRange(
                            start: tempStartDate,
                            end: tempEndDate,
                          ),
                        );

                        if (picked != null) {
                          setModalState(() {
                            tempStartDate = picked.start;
                            tempEndDate = picked.end;
                          });
                        }
                      },
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.grey.shade300,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.date_range_outlined,
                              size: 20,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Tanggal',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${DateFormat('dd MMM yyyy').format(tempStartDate)}'
                                    ' - '
                                    '${DateFormat('dd MMM yyyy').format(tempEndDate)}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(
                              Icons.keyboard_arrow_down,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Urutkan Berdasarkan',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.grey.shade300,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        children: [
                          RadioListTile<String>(
                            value: 'wo_date',
                            groupValue: tempSort,
                            title: const Text(
                              'Tanggal WO',
                            ),
                            subtitle: const Text(
                              'Urutan default',
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 8,
                            ),
                            onChanged: (value) {
                              if (value == null) return;

                              setModalState(() {
                                tempSort = value;
                              });
                            },
                          ),
                          const Divider(
                            height: 1,
                          ),
                          RadioListTile<String>(
                            value: 'diff_qty_abs',
                            groupValue: tempSort,
                            title: const Text(
                              'Minus Qty Terbanyak',
                            ),
                            subtitle: const Text(
                              'Selisih qty terbesar terlebih dahulu',
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 8,
                            ),
                            onChanged: (value) {
                              if (value == null) return;

                              setModalState(() {
                                tempSort = value;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(
                            context,
                            {
                              'start': tempStartDate,
                              'end': tempEndDate,
                              'sort': tempSort,
                            },
                          );
                        },
                        child: const Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 12,
                          ),
                          child: Text('Terapkan'),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    if (result == null) return;

    setState(() {
      _startDate = result['start'];
      _endDate = result['end'];
      _sort = result['sort'];
    });

    await _loadSortingResult();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Hasil Sortir per WO',
        onReturn: () => Navigator.pop(context),
      ),
      backgroundColor: const Color(0xFFf9fafc),
      body: SafeArea(
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 344414d5 (fix: report)
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              color: Colors.white,
              padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Row(
<<<<<<< HEAD
=======
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
>>>>>>> 951ed051 (feat:)
=======
>>>>>>> 344414d5 (fix: report)
                children: [
                  Expanded(
                    flex: 5,
                    child: Container(
                      decoration: CustomTheme().cardTheme(),
                      child: TextField(
                        controller: _searchController,
                        textInputAction: TextInputAction.search,
                        decoration: InputDecoration(
                          hintText: 'Cari...',
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: _searchController.text.isNotEmpty
                              ? IconButton(
                                  onPressed: () async {
                                    _searchController.clear();
                                    setState(() {
                                      _search = '';
                                    });
                                    await _loadSortingResult();
                                  },
                                  icon: const Icon(Icons.close),
                                )
                              : null,
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.all(12),
                        ),
                        onChanged: (value) {
                          setState(() {});
                          _onSearchChanged(value);
                        },
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: _showFilter,
                      child: Container(
<<<<<<< HEAD
<<<<<<< HEAD
                        height: 51,
                        decoration: CustomTheme().cardTheme(),
                        child: Padding(
=======
                        decoration: CustomTheme().cardTheme(),
                        child: const Padding(
>>>>>>> 951ed051 (feat:)
=======
                        height: 51,
                        decoration: CustomTheme().cardTheme(),
                        child: Padding(
>>>>>>> 344414d5 (fix: report)
                          padding: EdgeInsets.all(12),
                          child: Icon(
                            Icons.tune_outlined,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 344414d5 (fix: report)
            ),
            Expanded(
              child: _loading
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : _items.isEmpty
                      ? const NoData()
                      : Padding(
                          padding: EdgeInsets.fromLTRB(16, 0, 16, 0),
                          child: ListView.builder(
<<<<<<< HEAD
                            controller: _scrollController,
                            physics: const AlwaysScrollableScrollPhysics(),
                            itemCount: _items.length + (_loadingMore ? 1 : 0),
                            padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
=======
              const SizedBox(
                height: 8,
              ),
              Expanded(
                child: _loading
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : _items.isEmpty
                        ? const NoData()
                        : ListView.builder(
                            controller: _scrollController,
                            physics: const AlwaysScrollableScrollPhysics(),
                            itemCount: _items.length + (_loadingMore ? 1 : 0),
                            padding: const EdgeInsets.fromLTRB(0, 6, 0, 0),
>>>>>>> 951ed051 (feat:)
=======
                            controller: _scrollController,
                            physics: const AlwaysScrollableScrollPhysics(),
                            itemCount: _items.length + (_loadingMore ? 1 : 0),
                            padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
>>>>>>> 344414d5 (fix: report)
                            itemBuilder: (context, index) {
                              if (index >= _items.length) {
                                return const Padding(
                                  padding: EdgeInsets.all(16),
                                  child: Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                );
                              }

<<<<<<< HEAD
<<<<<<< HEAD
                              return _buildSortingResultCard(_items[index],
                                  isFirst: index == 0);
                            },
                          ),
                        ),
=======
                              return _buildSortingResultCard(_items[index]);
=======
                              return _buildSortingResultCard(_items[index],
                                  isFirst: index == 0);
>>>>>>> 344414d5 (fix: report)
                            },
                          ),
                        ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSortingResultCard(SortingResultItem item, {isFirst = false}) {
    final workOrderId = item.workOrderId?.toString() ?? '';

    return Padding(
      padding: EdgeInsets.fromLTRB(0, isFirst ? 12 : 0, 0, 12),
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
                      item.woNo,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 14),
                    _buildSortingInfo(
                      'Grade A',
                      widget.formatNumber(item.gradeA),
                      unit: 'PCS',
                      percentage:
                          _getGradePercentage(item.gradeA, item.totalQty),
                    ),
                    const SizedBox(height: 12),
                    _buildSortingInfo(
                      'Grade B',
                      widget.formatNumber(item.gradeB),
                      unit: 'PCS',
                      percentage:
                          _getGradePercentage(item.gradeB, item.totalQty),
                    ),
                    const SizedBox(height: 12),
                    _buildSortingInfo(
                      'Grade BS',
                      widget.formatNumber(item.gradeBS),
                      unit: 'PCS',
                      percentage:
                          _getGradePercentage(item.gradeBS, item.totalQty),
                    ),
                    const SizedBox(height: 12),
                    _buildSortingInfo(
                      'Total Qty',
                      widget.formatNumber(item.totalQty),
                      unit: 'PCS',
                    ),
                    const SizedBox(height: 12),
                    _buildSortingInfo(
                      'Qty WO',
                      widget.formatNumber(item.woQty),
                      unit: 'PCS',
                    ),
                    const SizedBox(height: 12),
                    _buildSortingInfo(
                      'Selisih',
                      widget.formatNumber(item.diff),
                      unit: 'PCS',
                    ),
                  ],
                ),
              ),
            ),
<<<<<<< HEAD
            const SizedBox(height: 14),
            _buildSortingInfo(
              'Grade A',
              widget.formatNumber(item.gradeA),
              unit: 'PCS',
              percentage: _getGradePercentage(item.gradeA, item.totalQty),
            ),
<<<<<<< HEAD
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _buildSortingInfo(
                    'Total Qty',
                    widget.formatNumber(item.totalQty),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildSortingInfo(
                    'Qty WO',
                    widget.formatNumber(item.woQty),
                  ),
                ),
                Expanded(
                  child: _buildSortingInfo(
                    'Selisih',
                    widget.formatNumber(item.diff),
                  ),
                ),
              ],
>>>>>>> 951ed051 (feat:)
=======
            const SizedBox(height: 12),
            _buildSortingInfo(
              'Grade B',
              widget.formatNumber(item.gradeB),
              unit: 'PCS',
              percentage: _getGradePercentage(item.gradeB, item.totalQty),
            ),
            const SizedBox(height: 12),
            _buildSortingInfo(
              'Grade BS',
              widget.formatNumber(item.gradeBS),
              unit: 'PCS',
              percentage: _getGradePercentage(item.gradeBS, item.totalQty),
            ),
            const SizedBox(height: 12),
            _buildSortingInfo(
              'Total Qty',
              widget.formatNumber(item.totalQty),
              unit: 'PCS',
            ),
            const SizedBox(height: 12),
            _buildSortingInfo(
              'Qty WO',
              widget.formatNumber(item.woQty),
              unit: 'PCS',
            ),
            const SizedBox(height: 12),
            _buildSortingInfo(
              'Selisih',
              widget.formatNumber(item.diff),
              unit: 'PCS',
>>>>>>> 344414d5 (fix: report)
            ),
          ],
=======
          ),
>>>>>>> 08f228c3 (fix: report)
        ),
      ),
    );
  }

<<<<<<< HEAD
<<<<<<< HEAD
  Widget _buildSortingResultCard(SortingResultItem item, {isFirst = false}) {
    final workOrderId = item.workOrderId?.toString() ?? '';

    return Padding(
      padding: EdgeInsets.fromLTRB(0, isFirst ? 12 : 0, 0, 12),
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
                      item.woNo,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 14),
                    _buildSortingInfo(
                      'Grade A',
                      widget.formatNumber(item.gradeA),
                      unit: 'PCS',
                      percentage:
                          _getGradePercentage(item.gradeA, item.totalQty),
                    ),
                    const SizedBox(height: 12),
                    _buildSortingInfo(
                      'Grade B',
                      widget.formatNumber(item.gradeB),
                      unit: 'PCS',
                      percentage:
                          _getGradePercentage(item.gradeB, item.totalQty),
                    ),
                    const SizedBox(height: 12),
                    _buildSortingInfo(
                      'Grade BS',
                      widget.formatNumber(item.gradeBS),
                      unit: 'PCS',
                      percentage:
                          _getGradePercentage(item.gradeBS, item.totalQty),
                    ),
                    const SizedBox(height: 12),
                    _buildSortingInfo(
                      'Total Qty',
                      widget.formatNumber(item.totalQty),
                      unit: 'PCS',
                    ),
                    const SizedBox(height: 12),
                    _buildSortingInfo(
                      'Qty WO',
                      widget.formatNumber(item.woQty),
                      unit: 'PCS',
                    ),
                    const SizedBox(height: 12),
                    _buildSortingInfo(
                      'Selisih',
                      widget.formatNumber(item.diff),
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

=======
>>>>>>> 344414d5 (fix: report)
  double _getGradePercentage(dynamic gradeQty, dynamic totalQty) {
    final grade = double.tryParse(gradeQty?.toString() ?? '') ?? 0;
    final total = double.tryParse(totalQty?.toString() ?? '') ?? 0;

    if (total == 0) return 0;

    return grade / total * 100;
  }

<<<<<<< HEAD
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
=======
=======
>>>>>>> 344414d5 (fix: report)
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
<<<<<<< HEAD
        const SizedBox(height: 4),
        Text(
          value.toString(),
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
>>>>>>> 951ed051 (feat:)
=======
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
>>>>>>> 344414d5 (fix: report)
          ),
        ),
      ],
    );
  }
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 344414d5 (fix: report)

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
<<<<<<< HEAD
=======
>>>>>>> 951ed051 (feat:)
=======
>>>>>>> 344414d5 (fix: report)
}
