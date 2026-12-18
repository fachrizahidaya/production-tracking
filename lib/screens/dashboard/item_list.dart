import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:textile_tracking/components/home/dashboard/filter/process_filter.dart';
import 'package:textile_tracking/components/home/dashboard/filter/summary_filter.dart';
import 'package:textile_tracking/screens/dashboard/machine/active_machine.dart';
import 'package:textile_tracking/screens/dashboard/process/work_order_process.dart';
import 'package:textile_tracking/screens/dashboard/summary/work_order_summary.dart';
import 'package:textile_tracking/screens/dashboard/stats/work_order_stats.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';
import 'package:textile_tracking/services/dashboard/work_order_process.dart';

class ItemList extends StatefulWidget {
  final statsList;
  final isStatsLoading;
  final isMobile;
  final dashboardWidgets;
  final summaryList;
  final greigeSummaryList;
  final handleFetchSummary;
  final handleFetchMachine;
  final isSummaryLoading;
  final summaryParams;
  final dariTanggalSummary;
  final sampaiTanggalSummary;
  final isDashboardWidgetsLoading;
  final VoidCallback onShowDashboardWidgetSettings;
  final isFiltered;
  final handleSummaryDateRange;
  final handleSummaryFilter;
  final shouldHideActiveMachine;
  final machineList;
  final isMachineLoading;
  final menuProcessNames;
  final handleProcessDateRange;
  final dataList;
  final handleSearch;
  final firstLoading;
  final hasMore;
  final loadMore;
  final refetch;
  final isLoadMore;
  final params;
  final search;
  final handleProcessFilter;

  const ItemList(
      {super.key,
      this.dariTanggalSummary,
      this.dashboardWidgets,
      this.greigeSummaryList,
      this.handleFetchSummary,
      this.isDashboardWidgetsLoading,
      required this.onShowDashboardWidgetSettings,
      this.isFiltered,
      this.isMobile,
      this.isStatsLoading,
      this.isSummaryLoading,
      this.statsList,
      this.summaryList,
      this.summaryParams,
      this.sampaiTanggalSummary,
      this.handleSummaryDateRange,
      this.handleSummaryFilter,
      this.shouldHideActiveMachine,
      this.machineList,
      this.handleFetchMachine,
      this.isMachineLoading,
      this.menuProcessNames,
      this.dataList,
      this.firstLoading,
      this.handleProcessDateRange,
      this.handleSearch,
      this.hasMore,
      this.isLoadMore,
      this.loadMore,
      this.refetch,
      this.params,
      this.search,
      this.handleProcessFilter});

  @override
  State<ItemList> createState() => _ItemListState();
}

class _ItemListState extends State<ItemList> {
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: EdgeInsetsGeometry.fromLTRB(0, 0, 0, 0),
          sliver: SliverList(
            delegate: SliverChildListDelegate(
              [
                _buildDashboardSettingsButton(),
                WorkOrderStats(
                  data: widget.statsList,
                  isFetching: widget.isStatsLoading,
                  isMobile: widget.isMobile,
                ),
                if (widget.dashboardWidgets['process_summary'] ?? false)
                  WorkOrderSummary(
                    data: widget.summaryList,
                    greigeData: widget.greigeSummaryList,
                    handleRefetch: widget.handleFetchSummary,
                    isFetching: widget.isSummaryLoading,
                    isMobile: widget.isMobile,
                    dariTanggal: widget.summaryParams['start_date'] ??
                        widget.dariTanggalSummary,
                    sampaiTanggal: widget.summaryParams['end_date'] ??
                        widget.sampaiTanggalSummary,
                    onDateRangeSelected:
                        widget.isMobile ? widget.handleSummaryDateRange : null,
                    filterWidget: SummaryFilter(
                      dariTanggal: widget.dariTanggalSummary,
                      sampaiTanggal: widget.sampaiTanggalSummary,
                      onHandleFilter: widget.handleSummaryFilter,
                      params: widget.summaryParams,
                    ),
                  ),
                if ((widget.dashboardWidgets['machine_status'] ?? false) &&
                    !widget.shouldHideActiveMachine)
                  ActiveMachine(
                    data: widget.machineList,
                    available: widget.machineList['available'],
                    unavailable: widget.machineList['unavailable'],
                    handleRefetch: widget.handleFetchMachine,
                    isFetching: widget.isMachineLoading,
                    processNames: widget.menuProcessNames,
                    isMobile: widget.isMobile,
                  ),
                if (widget.dashboardWidgets['wo_list'] ?? false)
                  WorkOrderProcessScreen(
                    data: widget.dataList,
                    search: widget.search,
                    handleSearch: widget.handleSearch,
                    firstLoading: widget.firstLoading,
                    hasMore: widget.hasMore,
                    handleLoadMore: widget.loadMore,
                    handleRefetch: widget.refetch,
                    isLoadMore: widget.isLoadMore,
                    isMobile: widget.isMobile,
                    filterWidget: ProcessFilter(
                      params: widget.params,
                      onHandleFilter: widget.handleProcessFilter,
                      onDateRangeSelected: widget.isMobile
                          ? widget.handleProcessDateRange
                          : null,
                    ),
                    handleFetchData: (params) async {
                      final service = Provider.of<WorkOrderProcessService>(
                        context,
                        listen: false,
                      );
                      await service.getDataList(context, params);
                      return service.items;
                    },
                    service: WorkOrderProcessService(),
                    isFiltered: widget.isFiltered,
                  ),
              ].separatedBy(CustomTheme().vGap('2xl')),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDashboardSettingsButton() {
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: widget.isDashboardWidgetsLoading
            ? null
            : widget.onShowDashboardWidgetSettings,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: CustomTheme().cardTheme(),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Widget Dashboard',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
              widget.isDashboardWidgetsLoading
                  ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Icon(Icons.dashboard_customize_outlined),
            ],
          ),
        ),
      ),
    );
  }
}
