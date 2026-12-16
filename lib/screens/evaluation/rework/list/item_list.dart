import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/screens/evaluation/rework/list/item_card.dart';

class ItemList extends StatefulWidget {
  final searchController;
  final scrollController;
  final loadReworkList;
  final status;
  final onSearchChanged;
  final onSearchCleared;
  final onStatusChanged;
  final items;
  final refreshReworkList;
  final loading;
  final loadingMore;
  final pendingCount;
  final completedCount;
  final allCount;
  final pendingCountLoading;
  final completedCountLoading;
  final allCountLoading;
  final openReworkDetail;

  const ItemList(
      {super.key,
      this.searchController,
      this.loadReworkList,
      this.status,
      this.scrollController,
      this.onSearchChanged,
      this.onSearchCleared,
      this.onStatusChanged,
      this.items,
      this.refreshReworkList,
      this.loading,
      this.loadingMore,
      this.completedCount,
      this.pendingCount,
      this.allCount,
      this.allCountLoading,
      this.completedCountLoading,
      this.pendingCountLoading,
      this.openReworkDetail});

  @override
  State<ItemList> createState() => _ItemListState();
}

class _ItemListState extends State<ItemList> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Column(
            children: [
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
                            icon: const Icon(Icons.close),
                          )
                        : null,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(12),
                  ),
                  onChanged: (value) {
                    setState(() {});
                    widget.onSearchChanged(value);
                  },
                ),
              ),
              _buildStatusTabs(),
            ],
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: widget.refreshReworkList,
            child: widget.loading
                ? ListView(
                    controller: widget.scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: const [
                      SizedBox(
                        height: 240,
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    ],
                  )
                : widget.items.isEmpty
                    ? ListView(
                        controller: widget.scrollController,
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: const [
                          SizedBox(
                            height: 600,
                            child: NoData(),
                          ),
                        ],
                      )
                    : Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                        child: ListView.builder(
                          controller: widget.scrollController,
                          physics: const AlwaysScrollableScrollPhysics(),
                          itemCount: widget.items.length +
                              (widget.loadingMore ? 1 : 0),
                          padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                          itemBuilder: (context, index) {
                            if (index >= widget.items.length) {
                              return const Padding(
                                padding: EdgeInsets.all(16),
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              );
                            }

                            final item = widget.items[index];

                            return ItemCard(
                              isFirst: index == 0,
                              item: item,
                              openReworkDetail: widget.openReworkDetail,
                              status: _itemStatus(item),
                            );
                          },
                        ),
                      ),
          ),
        ),
        const SizedBox(height: 4),
      ],
    );
  }

  String _itemStatus(dynamic item) {
    final itemStatus = item?.status?.toString().trim() ?? '';
    return itemStatus.isNotEmpty ? itemStatus : widget.status;
  }

  Widget _buildStatusTabs() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 12, 0, 0),
      child: SizedBox(
        width: double.infinity,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildStatusTab(
                label: 'Menunggu',
                status: 'Menunggu',
                count: widget.pendingCountLoading ? null : widget.pendingCount,
              ),
              const SizedBox(width: 8),
              _buildStatusTab(
                label: 'Direview',
                status: 'Direview',
                count:
                    widget.completedCountLoading ? null : widget.completedCount,
              ),
              const SizedBox(width: 8),
              _buildStatusTab(
                label: 'Semua',
                status: 'all',
                count: widget.allCountLoading ? null : widget.allCount,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusTab({
    required String label,
    required String status,
    int? count,
  }) {
    final selected = widget.status == status;
    final color = CustomTheme().colors('primary');

    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: selected ? null : () => widget.onStatusChanged(status),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? color : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                color: selected ? Colors.white : Colors.grey.shade700,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (count != null) ...[
              const SizedBox(width: 6),
              Text(
                '($count)',
                style: TextStyle(
                  color: selected ? Colors.white : Colors.grey.shade700,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
