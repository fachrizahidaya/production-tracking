import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/models/report/wo_list.dart';

class WoListComp extends StatelessWidget {
  final List<WoListItem> items;
  final bool loading;
  final bool loadingMore;
  final TextEditingController searchController;
  final ScrollController scrollController;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;
  final VoidCallback showFilter;
  final dynamic formatDate;
  final dynamic formatNumber;
<<<<<<< HEAD
<<<<<<< HEAD
  final onSeeAll;

  const WoListComp(
      {super.key,
      required this.items,
      required this.loading,
      required this.loadingMore,
      required this.searchController,
      required this.scrollController,
      required this.onSearchChanged,
      required this.onClearSearch,
      required this.showFilter,
      required this.formatDate,
      required this.formatNumber,
      this.onSeeAll});

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
<<<<<<< HEAD
    final isTablet = MediaQuery.sizeOf(context).width >= 600;
    final listHeight = isTablet ? 250.0 : 280.0;
=======
    const double listHeight = 280;
>>>>>>> 2daf84ff (feat: spk)
=======
    final isTablet = MediaQuery.sizeOf(context).width >= 600;
    final listHeight = isTablet ? 250.0 : 280.0;
>>>>>>> eafae816 (fix: responsive size for report)

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Container(
        decoration: CustomTheme().cardTheme(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(12, 12, 12, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Work Order',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  InkWell(
                    onTap: onSeeAll,
                    child: const Row(
                      children: [
                        Text(
                          'Lihat semua ',
                          style: TextStyle(),
                        ),
                        Icon(Icons.chevron_right_outlined)
                      ],
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Row(
            //   children: [
            //     Expanded(
            //       flex: 5,
            //       child: Container(
            //         decoration: CustomTheme().cardTheme(),
            //         child: TextField(
            //           controller: searchController,
            //           textInputAction: TextInputAction.search,
            //           decoration: InputDecoration(
            //             hintText: 'Cari...',
            //             prefixIcon: const Icon(Icons.search),
            //             suffixIcon: searchController.text.isNotEmpty
            //                 ? IconButton(
            //                     onPressed: onClearSearch,
            //                     icon: const Icon(Icons.close),
            //                   )
            //                 : null,
            //             border: InputBorder.none,
            //             contentPadding: const EdgeInsets.all(12),
            //           ),
            //           onChanged: onSearchChanged,
            //         ),
            //       ),
            //     ),
            //     const SizedBox(width: 8),
            //     Expanded(
            //       child: InkWell(
            //         onTap: showFilter,
            //         child: Container(
            //           decoration: CustomTheme().cardTheme(),
            //           padding: const EdgeInsets.all(12),
            //           child: const Icon(Icons.tune_outlined, size: 18),
            //         ),
            //       ),
            //     ),
            //   ],
            // ),
            // const SizedBox(height: 8),
            SizedBox(
              height: loading || items.isEmpty ? 120 : listHeight,
              child: loading
                  ? const Center(child: CircularProgressIndicator())
<<<<<<< HEAD
                  : items.isEmpty
                      ? const NoData()
                      : LayoutBuilder(
                          builder: (context, constraints) {
                            final cardWidth =
                                (constraints.maxWidth * (isTablet ? 0.65 : 0.8))
                                    .clamp(
                                      isTablet ? 440.0 : 260.0,
                                      isTablet ? 520.0 : 300.0,
                                    )
                                    .toDouble();

                            return ScrollConfiguration(
                              behavior: ScrollConfiguration.of(context)
                                  .copyWith(scrollbars: false),
                              child: ListView.builder(
                                controller: scrollController,
                                physics: const AlwaysScrollableScrollPhysics(),
                                itemCount: items.length + (loadingMore ? 1 : 0),
                                padding: const EdgeInsets.fromLTRB(0, 6, 0, 0),
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context, index) {
                                  if (index >= items.length) {
                                    return SizedBox(
                                      width: cardWidth,
                                      child: const Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                    );
                                  }

                                  return SizedBox(
                                    width: cardWidth,
                                    child: _buildWoListCard(
                                      items[index],
                                      isTablet: isTablet,
                                      isLast: index == items.length - 1,
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }

  Widget _buildWoListCard(
    WoListItem item, {
    required bool isTablet,
    isLast = false,
  }) {
    return Padding(
      padding: EdgeInsets.fromLTRB(12, 0, isLast ? 16 : 0, 12),
      child: Container(
        decoration: CustomTheme().cardTheme(),
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    item.woNo,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
=======
=======
  final onSeeAll;
>>>>>>> 951ed051 (feat:)

  const WoListComp(
      {super.key,
      required this.items,
      required this.loading,
      required this.loadingMore,
      required this.searchController,
      required this.scrollController,
      required this.onSearchChanged,
      required this.onClearSearch,
      required this.showFilter,
      required this.formatDate,
      required this.formatNumber,
      this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    final bool isSingleSearchResult =
        searchController.text.isNotEmpty && items.length == 1;

    const double listHeight = 280;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Container(
        decoration: CustomTheme().cardTheme(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
<<<<<<< HEAD
            const Text(
              'Work Order',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  flex: 5,
                  child: Container(
                    decoration: CustomTheme().cardTheme(),
                    child: TextField(
                      controller: searchController,
                      textInputAction: TextInputAction.search,
                      decoration: InputDecoration(
                        hintText: 'Cari...',
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: searchController.text.isNotEmpty
                            ? IconButton(
                                onPressed: onClearSearch,
                                icon: const Icon(Icons.close),
                              )
                            : null,
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.all(12),
                      ),
                      onChanged: onSearchChanged,
>>>>>>> b4e72c28 (fix: laporan)
                    ),
                  ),
                ),
                const SizedBox(width: 8),
<<<<<<< HEAD
                _buildStatusBadge(item.status),
              ],
            ),
            const SizedBox(height: 12),
            ..._buildInfoRows(
              [
                MapEntry(
                  'Tanggal',
                  formatDate(DateTime.parse(item.date)),
                ),
                MapEntry('Qty WO', '${formatNumber(item.woQty)} PCS'),
                MapEntry(
                  'Total Sortir',
                  '${formatNumber(item.sortingQty)} PCS',
                ),
                MapEntry(
                  'Total Packing',
                  '${formatNumber(item.packingQty)} PCS',
                ),
                MapEntry(
                  'Berat 1 Lusin',
                  '${formatNumber(item.weightPerDozen)} KG',
                ),
                MapEntry('Gramasi', '${formatNumber(item.gsm)} GSM'),
                MapEntry(
                  'Berat Grade A',
                  '${formatNumber(item.gradeAWeight)} KG',
                ),
                MapEntry('Total Berat', '${formatNumber(item.weight)} KG'),
              ],
              isTablet ? 3 : 2,
=======
                Expanded(
                  child: InkWell(
                    onTap: showFilter,
                    child: Container(
                      decoration: CustomTheme().cardTheme(),
                      padding: const EdgeInsets.all(12),
                      child: const Icon(Icons.tune_outlined, size: 18),
                    ),
                  ),
                ),
              ],
=======
            Padding(
              padding: EdgeInsets.fromLTRB(12, 12, 12, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Work Order',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  InkWell(
                    onTap: onSeeAll,
                    child: const Row(
                      children: [
                        Text(
                          'Lihat semua ',
                          style: TextStyle(),
                        ),
                        Icon(Icons.chevron_right_outlined)
                      ],
                    ),
                  )
                ],
              ),
>>>>>>> 951ed051 (feat:)
            ),
            const SizedBox(height: 8),
            // Row(
            //   children: [
            //     Expanded(
            //       flex: 5,
            //       child: Container(
            //         decoration: CustomTheme().cardTheme(),
            //         child: TextField(
            //           controller: searchController,
            //           textInputAction: TextInputAction.search,
            //           decoration: InputDecoration(
            //             hintText: 'Cari...',
            //             prefixIcon: const Icon(Icons.search),
            //             suffixIcon: searchController.text.isNotEmpty
            //                 ? IconButton(
            //                     onPressed: onClearSearch,
            //                     icon: const Icon(Icons.close),
            //                   )
            //                 : null,
            //             border: InputBorder.none,
            //             contentPadding: const EdgeInsets.all(12),
            //           ),
            //           onChanged: onSearchChanged,
            //         ),
            //       ),
            //     ),
            //     const SizedBox(width: 8),
            //     Expanded(
            //       child: InkWell(
            //         onTap: showFilter,
            //         child: Container(
            //           decoration: CustomTheme().cardTheme(),
            //           padding: const EdgeInsets.all(12),
            //           child: const Icon(Icons.tune_outlined, size: 18),
            //         ),
            //       ),
            //     ),
            //   ],
            // ),
            // const SizedBox(height: 8),
            SizedBox(
              height: loading || items.isEmpty ? 120 : listHeight,
              child: loading
                  ? Center(child: CircularProgressIndicator())
=======
>>>>>>> 987fb185 (fix: report)
                  : items.isEmpty
                      ? const NoData()
                      : LayoutBuilder(
                          builder: (context, constraints) {
                            final cardWidth =
                                (constraints.maxWidth * (isTablet ? 0.65 : 0.8))
                                    .clamp(
                                      isTablet ? 440.0 : 260.0,
                                      isTablet ? 520.0 : 300.0,
                                    )
                                    .toDouble();

                            return ScrollConfiguration(
                              behavior: ScrollConfiguration.of(context)
                                  .copyWith(scrollbars: false),
                              child: ListView.builder(
                                controller: scrollController,
                                physics: const AlwaysScrollableScrollPhysics(),
                                itemCount: items.length + (loadingMore ? 1 : 0),
                                padding: const EdgeInsets.fromLTRB(0, 6, 0, 0),
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context, index) {
                                  if (index >= items.length) {
                                    return SizedBox(
                                      width: cardWidth,
                                      child: const Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                    );
                                  }

                                  return SizedBox(
                                    width: cardWidth,
                                    child: _buildWoListCard(
                                      items[index],
                                      isTablet: isTablet,
                                      isLast: index == items.length - 1,
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
>>>>>>> b4e72c28 (fix: laporan)
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
  List<Widget> _buildInfoRows(
    List<MapEntry<String, String>> items,
    int columnCount,
  ) {
    final rows = <Widget>[];

    for (var start = 0; start < items.length; start += columnCount) {
      if (rows.isNotEmpty) {
        rows.add(const SizedBox(height: 12));
      }

      rows.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: List.generate(columnCount * 2 - 1, (position) {
            if (position.isOdd) {
              return const SizedBox(width: 16);
            }

            final index = start + (position ~/ 2);
            return Expanded(
              child: index < items.length
                  ? _buildInfoItem(items[index].key, items[index].value)
                  : const SizedBox.shrink(),
            );
          }),
        ),
      );
    }

    return rows;
  }

  Widget _buildInfoItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          (value),
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
=======
  Widget _buildWoListCard(WoListItem item) {
=======
  Widget _buildWoListCard(WoListItem item, {isLast = false}) {
>>>>>>> 951ed051 (feat:)
=======
  Widget _buildWoListCard(
    WoListItem item, {
    required bool isTablet,
    isLast = false,
  }) {
>>>>>>> eafae816 (fix: responsive size for report)
    return Padding(
      padding: EdgeInsets.fromLTRB(12, 0, isLast ? 16 : 0, 12),
      child: Container(
        decoration: CustomTheme().cardTheme(),
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    item.woNo,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                _buildStatusBadge(item.status),
              ],
            ),
            const SizedBox(height: 12),
            ..._buildInfoRows(
              [
                MapEntry(
                  'Tanggal',
                  formatDate(DateTime.parse(item.date)),
                ),
                MapEntry('Qty WO', '${formatNumber(item.woQty)} PCS'),
                MapEntry(
                  'Total Sortir',
                  '${formatNumber(item.sortingQty)} PCS',
                ),
                MapEntry(
                  'Total Packing',
                  '${formatNumber(item.packingQty)} PCS',
                ),
                MapEntry(
                  'Berat 1 Lusin',
                  '${formatNumber(item.weightPerDozen)} KG',
                ),
                MapEntry('Gramasi', '${formatNumber(item.gsm)} GSM'),
                MapEntry(
                  'Berat Grade A',
                  '${formatNumber(item.gradeAWeight)} KG',
                ),
                MapEntry('Total Berat', '${formatNumber(item.weight)} KG'),
              ],
              isTablet ? 3 : 2,
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildInfoRows(
    List<MapEntry<String, String>> items,
    int columnCount,
  ) {
    final rows = <Widget>[];

    for (var start = 0; start < items.length; start += columnCount) {
      if (rows.isNotEmpty) {
        rows.add(const SizedBox(height: 12));
      }

      rows.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: List.generate(columnCount * 2 - 1, (position) {
            if (position.isOdd) {
              return const SizedBox(width: 16);
            }

            final index = start + (position ~/ 2);
            return Expanded(
              child: index < items.length
                  ? _buildInfoItem(items[index].key, items[index].value)
                  : const SizedBox.shrink(),
            );
          }),
        ),
      );
    }

    return rows;
  }

  Widget _buildInfoItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
<<<<<<< HEAD
          value,
          style: const TextStyle(fontWeight: FontWeight.w500),
>>>>>>> b4e72c28 (fix: laporan)
=======
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          (value),
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
>>>>>>> 951ed051 (feat:)
        ),
      ],
    );
  }

<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 951ed051 (feat:)
  Widget _buildStatusBadge(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
<<<<<<< HEAD
<<<<<<< HEAD
        color: _getStatusColor(status).withValues(alpha: 0.1),
=======
        color: _getStatusColor(status).withOpacity(0.1),
>>>>>>> 951ed051 (feat:)
=======
        color: _getStatusColor(status).withValues(alpha: 0.1),
>>>>>>> eafae816 (fix: responsive size for report)
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: _getStatusColor(status),
<<<<<<< HEAD
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'selesai':
      case 'completed':
        return Colors.green;
      case 'diproses':
      case 'in_progress':
        return Colors.orange;
      case 'menunggu diproses':
      case 'waiting':
        return Colors.blue;
      case 'dilewati':
      case 'skipped':
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }
=======
  Widget _buildNumberRow(String title, num value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title),
        Row(
          children: [
            Text(
              formatNumber(value),
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            const SizedBox(width: 2),
            const Text('PCS'),
          ],
=======
>>>>>>> 951ed051 (feat:)
        ),
      ),
    );
  }
<<<<<<< HEAD
>>>>>>> b4e72c28 (fix: laporan)
=======

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'selesai':
      case 'completed':
        return Colors.green;
      case 'diproses':
      case 'in_progress':
        return Colors.orange;
      case 'menunggu diproses':
      case 'waiting':
        return Colors.blue;
      case 'dilewati':
      case 'skipped':
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }
>>>>>>> 951ed051 (feat:)
}
