import 'dart:async';

import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/appbar/custom_app_bar.dart';
import 'package:textile_tracking/helpers/result/show_alert_dialog.dart';
import 'package:textile_tracking/screens/evaluation/bs/model/bs.dart';
import 'package:textile_tracking/screens/evaluation/bs/bs_by_id.dart';
import 'package:textile_tracking/screens/evaluation/bs/list/item_list.dart';
import 'package:textile_tracking/services/report_service.dart';

class BsList extends StatefulWidget {
  final DateTime? startDate;
  final DateTime? endDate;
  final String sort;
  final String search;
  final String status;
  final String? savedMessage;

  const BsList(
      {super.key,
      this.startDate,
      this.endDate,
      this.sort = 'created_at',
      this.search = '',
      this.status = '',
      this.savedMessage});

  @override
  State<BsList> createState() => _BsListState();
}

class _BsListState extends State<BsList> {
  final ReportService _reportService = ReportService();
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  final List<BsListItem> _items = [];

  Timer? _searchDebounce;
  late DateTime _startDate;
  late DateTime _endDate;
  late String _sort;
  String _search = '';
  String _status = '';
  int _page = 1;
  bool _loading = false;
  bool _loadingMore = false;
  bool _hasMore = false;
  int? _pendingCount;
  int? _completedCount;
  int? _allCount;
  bool _pendingCountLoading = true;
  bool _completedCountLoading = true;
  bool _allCountLoading = true;
  bool _showSavedDialogAfterLoad = false;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _startDate = widget.startDate ?? DateTime(now.year, now.month - 2, 1);
    _endDate = widget.endDate ?? DateTime(now.year, now.month, now.day);
    _sort = widget.sort;
    _search = widget.search;
    _status = widget.status.trim().isEmpty ? 'Menunggu' : widget.status.trim();
    _showSavedDialogAfterLoad = widget.savedMessage?.trim().isNotEmpty == true;
    _searchController.text = widget.search;

    _scrollController.addListener(_onScroll);
    _loadBsList();
    _loadPendingCount();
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
      _loadMoreBsList();
    }
  }

  void _onSearchChanged(String value) {
    _searchDebounce?.cancel();

    _searchDebounce = Timer(
      Duration(milliseconds: 500),
      () async {
        final search = value.trim();

        if (search == _search) {
          return;
        }

        _search = search;

        await _loadBsList();
      },
    );
  }

  Future<void> _loadBsList() async {
    final requestId = ++_requestId;

    if (!mounted) return;
    setState(() {
      _loading = true;
      _page = 1;
      _hasMore = true;
      _items.clear();
    });

    try {
      final result = await _reportService.getBsList(
          startDate: _startDate,
          endDate: _endDate,
          page: 1,
          perPage: 20,
          sort: _sort,
          search: _search,
          status: _status);

      if (!mounted || requestId != _requestId) return;

      setState(() {
        _items.addAll(result.data);
        _page = result.currentPage;
        _hasMore = result.currentPage < result.lastPage;
        _loading = false;
      });

      if (_showSavedDialogAfterLoad) {
        _showSavedDialogAfterLoad = false;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _showSavedDialog(widget.savedMessage!);
        });
      }
    } catch (e) {
      if (!mounted || requestId != _requestId) return;

      setState(() {
        _loading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal mengambil data BS: $e')),
      );
    }
  }

  Future<void> _loadPendingCount() async {
    if (mounted) {
      setState(() {
        _pendingCountLoading = true;
        _completedCountLoading = true;
        _allCountLoading = true;
      });
    }

    try {
      final counts = await _reportService.getBsStatusCounts();
      if (!mounted) return;
      setState(() {
        _pendingCount = counts['pending'];
        _completedCount = counts['reviewed'];
        _allCount = counts['all'];
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _pendingCount = null;
        _completedCount = null;
        _allCount = null;
      });
    } finally {
      if (mounted) {
        setState(() {
          _pendingCountLoading = false;
          _completedCountLoading = false;
          _allCountLoading = false;
        });
      }
    }
  }

  Future<void> _loadMoreBsList() async {
    if (_loading || _loadingMore || !_hasMore) {
      return;
    }

    setState(() {
      _loadingMore = true;
    });

    try {
      final nextPage = _page + 1;

      final result = await _reportService.getBsList(
          startDate: _startDate,
          endDate: _endDate,
          page: nextPage,
          perPage: 20,
          sort: _sort,
          search: _search,
          status: _status);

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

  Future<void> _refreshBsList() async {
    await Future.wait([
      _loadBsList(),
      _loadPendingCount(),
    ]);
  }

  void _clearSearch() {
    _searchDebounce?.cancel();
    _searchController.clear();
    _search = '';
    _loadBsList();
  }

  Future<void> _changeStatus(String status) async {
    if (_status == status) return;
    setState(() => _status = status);
    await _loadBsList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
          title: 'Evaluasi BS', onReturn: () => Navigator.pop(context)),
      backgroundColor: const Color(0xFFf9fafc),
      body: SafeArea(
        child: BsItemList(
          searchController: _searchController,
          scrollController: _scrollController,
          status: _status,
          items: _items,
          loading: _loading,
          loadingMore: _loadingMore,
          pendingCount: _pendingCount,
          completedCount: _completedCount,
          allCount: _allCount,
          pendingCountLoading: _pendingCountLoading,
          completedCountLoading: _completedCountLoading,
          allCountLoading: _allCountLoading,
          onSearchChanged: _onSearchChanged,
          onSearchCleared: _clearSearch,
          onStatusChanged: _changeStatus,
          onRefresh: _refreshBsList,
          onItemTap: _openBsDetail,
        ),
      ),
    );
  }

  Future<void> _openBsDetail(BsListItem item) async {
    if (item.id == null || item.id.toString().trim().isEmpty) return;

    final message = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => BsDetailLoadingScreen(id: item.id),
      ),
    );

    if (message != null && message.trim().isNotEmpty && mounted) {
      await _loadBsList();
      await _loadPendingCount();
      if (mounted) {
        await _showSavedDialog(message);
      }
    }
  }

  Future<void> _showSavedDialog(String message) {
    return showAlertDialog(
      context: context,
      title: 'Perubahan Tersimpan',
      message: message,
    );
  }
}
