// ignore_for_file: file_names, use_build_context_synchronously, prefer_final_fields

import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/appbar/custom_app_bar.dart';
import 'package:textile_tracking/components/work-order/tab/greige_order_tab.dart';
import 'package:textile_tracking/components/work-order/tab/wo_info_tab.dart';
import 'package:textile_tracking/components/work-order/tab/note_tab.dart';
import 'package:textile_tracking/components/work-order/tab/process_tab.dart';
import 'package:textile_tracking/models/master/work_order.dart';

class WorkOrderDetail extends StatefulWidget {
  final String id;

  const WorkOrderDetail({
    super.key,
    required this.id,
  });

  @override
  State<WorkOrderDetail> createState() => _WorkOrderDetailState();
}

class _WorkOrderDetailState extends State<WorkOrderDetail>
    with SingleTickerProviderStateMixin {
  final WorkOrderService _workOrderService = WorkOrderService();
  late final TabController _tabController;
  bool _firstLoading = true;

  int page = 0;
  Map<String, String> params = {'search': '', 'page': '0'};

  Map<String, dynamic> data = {};

  static const _tabs = [
    'Informasi',
    'Proses Produksi',
    'Order Greige',
    'Catatan',
  ];

  Future<void> _getDataView() async {
    setState(() {
      _firstLoading = true;
    });

    await _workOrderService.getDataView(widget.id);

    setState(() {
      data = _workOrderService.dataView;
      _firstLoading = false;
    });
  }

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

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width <= 600;

    return Scaffold(
      backgroundColor: const Color(0xFFf9fafc),
      appBar: CustomAppBar(
        title: 'Detail Work Order',
        onReturn: () {
          Navigator.pop(context);
        },
      ),
      body: SafeArea(
        child: Column(
          children: [
            isMobile ? _buildMobileBadgeTabs() : _buildDesktopTabs(),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  WoInfoTab(
                    data: data,
                    isLoading: _firstLoading,
                  ),
                  ProcessTab(
                    data: data,
                  ),
                  GreigeOrderTab(
                    data: data,
                  ),
                  NoteTab(
                    data: data,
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
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
        child: Row(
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
