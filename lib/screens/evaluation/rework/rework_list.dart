import 'dart:async';

import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/appbar/custom_app_bar.dart';
import 'package:textile_tracking/helpers/result/show_alert_dialog.dart';
import 'package:textile_tracking/screens/evaluation/rework/model/rework.dart';
import 'package:textile_tracking/screens/evaluation/rework/list/item_list.dart';
import 'package:textile_tracking/screens/evaluation/rework/rework_by_id.dart';
import 'package:textile_tracking/screens/evaluation/rework/rework_edit.dart';
import 'package:textile_tracking/services/report_service.dart';

class ReworkList extends StatefulWidget {
  final DateTime? startDate;
  final DateTime? endDate;
  final String sort;
  final String search;
  final String status;
  final String? savedMessage;

  const ReworkList(
      {super.key,
      this.startDate,
      this.endDate,
      this.sort = 'created_at',
      this.search = '',
      this.status = '',
      this.savedMessage});

  @override
  State<ReworkList> createState() => _ReworkListState();
}

class _ReworkListState extends State<ReworkList> {
  final ReportService _reportService = ReportService();
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  final List<ReworkListItem> _items = [];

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
    _loadReworkList();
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
      _loadMoreReworkList();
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

        await _loadReworkList();
      },
    );
  }

  void _clearSearch() {
    _searchDebounce?.cancel();
    _searchController.clear();
    _search = '';
    _loadReworkList();
  }

  Future<void> _changeStatus(String status) async {
    if (_status == status) return;
    setState(() => _status = status);
    await _loadReworkList();
  }

  Future<void> _loadReworkList() async {
    final requestId = ++_requestId;

    if (!mounted) return;
    setState(() {
      _loading = true;
      _page = 1;
      _hasMore = true;
      _items.clear();
    });

    try {
      final result = await _reportService.getReworkList(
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
        SnackBar(content: Text('Gagal mengambil data rework: $e')),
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
      final counts = await _reportService.getReworkStatusCounts();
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

  Future<void> _loadMoreReworkList() async {
    if (_loading || _loadingMore || !_hasMore) {
      return;
    }

    setState(() {
      _loadingMore = true;
    });

    try {
      final nextPage = _page + 1;

      final result = await _reportService.getReworkList(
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

  Future<void> _refreshReworkList() async {
    await Future.wait([
      _loadReworkList(),
      _loadPendingCount(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Evaluasi Rework',
        onReturn: () => Navigator.pop(context),
      ),
      backgroundColor: const Color(0xFFf9fafc),
      body: SafeArea(
          child: ItemList(
        allCount: _allCount,
        allCountLoading: _allCountLoading,
        completedCount: _completedCount,
        completedCountLoading: _completedCountLoading,
        items: _items,
        loadReworkList: _loadReworkList,
        loading: _loading,
        loadingMore: _loadingMore,
        onSearchChanged: _onSearchChanged,
        onSearchCleared: _clearSearch,
        onStatusChanged: _changeStatus,
        openReworkDetail: _openReworkDetail,
        pendingCount: _pendingCount,
        pendingCountLoading: _pendingCountLoading,
        refreshReworkList: _refreshReworkList,
        scrollController: _scrollController,
        searchController: _searchController,
        status: _status,
      )),
    );
  }

  Future<void> _openReworkDetail(ReworkListItem item) async {
    if (item.id == null || item.id.toString().trim().isEmpty) return;

    final message = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => ReworkDetailLoadingScreen(id: item.id),
      ),
    );

    if (message != null && message.trim().isNotEmpty && mounted) {
      await _loadReworkList();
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

class ReworkDetailLoadingScreen extends StatefulWidget {
  final dynamic id;
  final bool returnToList;

  const ReworkDetailLoadingScreen({
    super.key,
    required this.id,
    this.returnToList = false,
  });

  @override
  State<ReworkDetailLoadingScreen> createState() =>
      _ReworkDetailLoadingScreenState();
}

class _ReworkDetailLoadingScreenState extends State<ReworkDetailLoadingScreen> {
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
      final data = await _reportService.getReworkDetail(widget.id);
      if (!mounted) return;

      final status = data['status']?.toString().toLowerCase() ?? '';
      final isWaiting = status == 'menunggu' || status == 'waiting';

      final message = await Navigator.push<String>(
        context,
        MaterialPageRoute(
          builder: (context) => isWaiting
              ? ReworkEditScreen(data: data)
              : ReworkDetailScreen(data: data),
        ),
      );

      if (!mounted) return;
      if (widget.returnToList) {
        _replaceWithReworkList(message: message);
      } else {
        Navigator.pop(context, message);
      }
    } catch (error) {
      if (!mounted) return;
      setState(() => _error = error);
    }
  }

  void _replaceWithReworkList({String? message}) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ReworkList(
          savedMessage: message,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Detail Evaluasi Rework',
        onReturn: widget.returnToList
            ? _replaceWithReworkList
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
                      'Gagal mengambil detail rework',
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
