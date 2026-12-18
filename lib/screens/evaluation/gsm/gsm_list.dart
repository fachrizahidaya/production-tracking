import 'dart:async';

import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/appbar/custom_app_bar.dart';
import 'package:textile_tracking/helpers/result/show_alert_dialog.dart';
import 'package:textile_tracking/screens/evaluation/gsm/model/gsm.dart';
import 'package:textile_tracking/screens/evaluation/gsm/gsm_by_id.dart';
import 'package:textile_tracking/screens/evaluation/gsm/list/item_list.dart';
import 'package:textile_tracking/services/report_service.dart';

class GsmList extends StatefulWidget {
  final DateTime? startDate;
  final DateTime? endDate;
  final String sort;
  final String search;
  final String status;
  final String? savedMessage;

  const GsmList(
      {super.key,
      this.startDate,
      this.endDate,
      this.sort = 'created_at',
      this.search = '',
      this.status = '',
      this.savedMessage});

  @override
  State<GsmList> createState() => _GsmListState();
}

class _GsmListState extends State<GsmList> {
  final ReportService _reportService = ReportService();
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  final List<GsmListItem> _items = [];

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
    _loadGsmList();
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
      _loadMoreGsmList();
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

        await _loadGsmList();
      },
    );
  }

  Future<void> _loadGsmList() async {
    final requestId = ++_requestId;

    if (!mounted) return;
    setState(() {
      _loading = true;
      _page = 1;
      _hasMore = true;
      _items.clear();
    });

    try {
      final result = await _reportService.getGsmList(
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
        SnackBar(content: Text('Gagal mengambil data GSM: $e')),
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
      final counts = await _reportService.getGsmStatusCounts();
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

  Future<void> _loadMoreGsmList() async {
    if (_loading || _loadingMore || !_hasMore) {
      return;
    }

    setState(() {
      _loadingMore = true;
    });

    try {
      final nextPage = _page + 1;

      final result = await _reportService.getGsmList(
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

  Future<void> _refreshGsmList() async {
    await Future.wait([
      _loadGsmList(),
      _loadPendingCount(),
    ]);
  }

  void _clearSearch() {
    _searchDebounce?.cancel();
    _searchController.clear();
    _search = '';
    _loadGsmList();
  }

  Future<void> _changeStatus(String status) async {
    if (_status == status) return;
    setState(() => _status = status);
    await _loadGsmList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
          title: 'Evaluasi GSM', onReturn: () => Navigator.pop(context)),
      backgroundColor: const Color(0xFFf9fafc),
      body: SafeArea(
        child: GsmItemList(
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
          onRefresh: _refreshGsmList,
          onItemTap: _openGsmDetail,
        ),
      ),
    );
  }

  Future<void> _openGsmDetail(GsmListItem item) async {
    if (item.id == null || item.id.toString().trim().isEmpty) return;

    final message = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => GsmDetailLoadingScreen(id: item.id),
      ),
    );

    if (message != null && message.trim().isNotEmpty && mounted) {
      await _loadGsmList();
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
