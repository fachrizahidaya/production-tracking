import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/screens/evaluation/gsm/model/gsm.dart';
import 'package:textile_tracking/screens/evaluation/gsm/list/item_card.dart';

class GsmItemList extends StatefulWidget {
  final TextEditingController searchController;
  final ScrollController scrollController;
  final String status;
  final List<GsmListItem> items;
  final bool loading, loadingMore;
  final int? pendingCount, completedCount, allCount;
  final bool pendingCountLoading, completedCountLoading, allCountLoading;
  final ValueChanged<String> onSearchChanged, onStatusChanged;
  final VoidCallback onSearchCleared;
  final Future<void> Function() onRefresh;
  final ValueChanged<GsmListItem> onItemTap;

  const GsmItemList(
      {super.key,
      required this.searchController,
      required this.scrollController,
      required this.status,
      required this.items,
      required this.loading,
      required this.loadingMore,
      required this.onSearchChanged,
      required this.onStatusChanged,
      required this.onSearchCleared,
      required this.onRefresh,
      required this.onItemTap,
      this.pendingCount,
      this.completedCount,
      this.allCount,
      this.pendingCountLoading = false,
      this.completedCountLoading = false,
      this.allCountLoading = false});

  @override
  State<GsmItemList> createState() => _GsmItemListState();
}

class _GsmItemListState extends State<GsmItemList> {
  @override
  Widget build(BuildContext context) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Column(children: [
              Container(
                  decoration: CustomTheme().cardTheme(),
                  child: TextField(
                      controller: widget.searchController,
                      textInputAction: TextInputAction.search,
                      decoration: InputDecoration(
                          hintText: 'Cari...',
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: widget.searchController.text.isNotEmpty
                              ? IconButton(
                                  onPressed: widget.onSearchCleared,
                                  icon: const Icon(Icons.close))
                              : null,
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.all(12)),
                      onChanged: (value) {
                        setState(() {});
                        widget.onSearchChanged(value);
                      })),
              _statusTabs(),
            ])),
        Expanded(
            child: RefreshIndicator(
                onRefresh: widget.onRefresh,
                child: widget.loading
                    ? ListView(
                        controller: widget.scrollController,
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: const [
                            SizedBox(
                                height: 240,
                                child:
                                    Center(child: CircularProgressIndicator()))
                          ])
                    : widget.items.isEmpty
                        ? ListView(
                            controller: widget.scrollController,
                            physics: const AlwaysScrollableScrollPhysics(),
                            children: const [
                                SizedBox(height: 600, child: NoData())
                              ])
                        : Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: ListView.builder(
                                controller: widget.scrollController,
                                physics: const AlwaysScrollableScrollPhysics(),
                                itemCount: widget.items.length +
                                    (widget.loadingMore ? 1 : 0),
                                itemBuilder: (context, index) => index >=
                                        widget.items.length
                                    ? const Padding(
                                        padding: EdgeInsets.all(16),
                                        child: Center(
                                            child: CircularProgressIndicator()))
                                    : GsmItemCard(
                                        item: widget.items[index],
                                        isFirst: index == 0,
                                        onTap: () => widget.onItemTap(
                                            widget.items[index])))))),
        const SizedBox(height: 4),
      ]);

  Widget _statusTabs() => Padding(
      padding: const EdgeInsets.only(top: 12),
      child: SizedBox(
          width: double.infinity,
          child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(children: [
                _tab('Menunggu', 'Menunggu',
                    widget.pendingCountLoading ? null : widget.pendingCount),
                const SizedBox(width: 8),
                _tab(
                    'Direview',
                    'Direview',
                    widget.completedCountLoading
                        ? null
                        : widget.completedCount),
                const SizedBox(width: 8),
                _tab('Semua', 'all',
                    widget.allCountLoading ? null : widget.allCount),
              ]))));

  Widget _tab(String label, String status, int? count) {
    final selected = widget.status == status;
    final color = CustomTheme().colors('primary');
    return InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: selected ? null : () => widget.onStatusChanged(status),
        child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
                color: selected ? color : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(24)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Text(label,
                  style: TextStyle(
                      color: selected ? Colors.white : Colors.grey.shade700,
                      fontWeight: FontWeight.w600)),
              if (count != null) ...[
                const SizedBox(width: 6),
                Text('($count)',
                    style: TextStyle(
                        color: selected ? Colors.white : Colors.grey.shade700,
                        fontWeight: FontWeight.w600))
              ]
            ])));
  }
}
