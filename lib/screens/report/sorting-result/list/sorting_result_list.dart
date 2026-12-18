import 'dart:async';

import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/appbar/custom_app_bar.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/screens/report/sorting-result/model/sorting_result.dart';
import 'package:textile_tracking/services/report_service.dart';
import 'package:textile_tracking/screens/report/sorting-result/list/sorting_result_list_card.dart';
import 'package:textile_tracking/screens/report/sorting-result/list/sorting_result_list_filter.dart';

class SortingResultListScreen extends StatefulWidget {
  final DateTime startDate;
  final DateTime endDate;
  final String sort;
  final String search;
  final dynamic formatNumber;

  const SortingResultListScreen({
    super.key,
    required this.startDate,
    required this.endDate,
    required this.sort,
    this.search = '',
    this.formatNumber,
  });

  @override
  State<SortingResultListScreen> createState() =>
      _SortingResultListScreenState();
}

class _SortingResultListScreenState extends State<SortingResultListScreen> {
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
  int _requestId = 0;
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
    final requestId = ++_requestId;

    setState(() {
      _loading = true;
      _loadingMore = false;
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

      if (!mounted || requestId != _requestId) return;

      setState(() {
        _items.addAll(result.data);
        _page = result.currentPage;
        _hasMore = result.currentPage < result.lastPage;
        _loading = false;
      });
    } catch (e) {
      if (!mounted || requestId != _requestId) return;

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

    final requestId = _requestId;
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

      if (!mounted || requestId != _requestId) return;

      setState(() {
        _items.addAll(result.data);
        _page = result.currentPage;
        _hasMore = result.currentPage < result.lastPage;
        _loadingMore = false;
      });
    } catch (e) {
      if (!mounted || requestId != _requestId) return;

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
    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => SortingResultListFilter(
        startDate: _startDate,
        endDate: _endDate,
        sort: _sort,
      ),
    );

    if (result == null || !mounted) return;

    setState(() {
      _startDate = result['start'] as DateTime;
      _endDate = result['end'] as DateTime;
      _sort = result['sort'] as String;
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              color: Colors.white,
              padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Row(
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
                                    _searchDebounce?.cancel();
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
                        height: 51,
                        decoration: CustomTheme().cardTheme(),
                        child: Padding(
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
                            controller: _scrollController,
                            physics: const AlwaysScrollableScrollPhysics(),
                            itemCount: _items.length + (_loadingMore ? 1 : 0),
                            padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
                            itemBuilder: (context, index) {
                              if (index >= _items.length) {
                                return const Padding(
                                  padding: EdgeInsets.all(16),
                                  child: Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                );
                              }

                              return SortingResultListCard(
                                item: _items[index],
                                isFirst: index == 0,
                                formatNumber: widget.formatNumber,
                              );
                            },
                          ),
                        ),
            ),
          ],
        ),
      ),
    );
  }
}
