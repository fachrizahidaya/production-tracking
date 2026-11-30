// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/card/list_item.dart';
import 'package:textile_tracking/components/master/container/template.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class ItemTab extends StatefulWidget {
  final data;
  final handleSpk;
  final refetch;
  final hasMore;
  final label;
  final withSpk;

  const ItemTab(
      {super.key,
      this.data,
      this.handleSpk,
      this.refetch,
      this.hasMore,
      this.label,
      this.withSpk = false});

  @override
  State<ItemTab> createState() => _ItemTabState();
}

class _ItemTabState extends State<ItemTab> {
  @override
  Widget build(BuildContext context) {
    final List items = widget.data['items'] ?? [];
    final int totalQty = items.fold<int>(
      0,
      (sum, item) => sum + (item['qty'] ?? 0) as int,
    );

    final double totalBerat = items.fold<double>(
      0,
      (sum, item) => sum + ((item['weight'] ?? 0) as num).toDouble(),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet = constraints.maxWidth > 600;

        return TemplateCard(
          title: 'Material',
          icon: Icons.inventory_2_outlined,
          child: widget.data.isEmpty || items.isEmpty
              ? NoData()
              : Column(
                  children: [
                    _buildProdukJadiHeader(totalQty, totalBerat, isTablet),
                    SizedBox(height: 16),
                    Column(
                      children: List.generate(items.length, (index) {
                        return Column(
                          children: [
                            ListItem(
                              item: items[index],
                              label: widget.label,
                              index: index,
                              withSpk: widget.withSpk,
                            ),
                            if (index != items.length - 1) SizedBox(height: 12),
                          ].separatedBy(CustomTheme().vGap('xl')),
                        );
                      }),
                    ),
                  ],
                ),
        );
      },
    );
  }

  Widget _buildProdukJadiHeader(
    dynamic totalQty,
    dynamic totalBerat,
    bool isTablet,
  ) {
    final boxes = [
      _buildSummaryBox(
        title: 'Total Material',
        value: '${widget.data['items']?.length ?? 0}',
        icon: Icons.inventory_2_outlined,
        isTablet: isTablet,
      ),
      _buildSummaryBox(
        title: 'Total Qty',
        value:
            '${formatNumber(totalQty)} ${widget.data['items'][0]['unit']?['code'] ?? ''}',
        icon: Icons.format_list_numbered_outlined,
        isTablet: isTablet,
      ),
      _buildSummaryBox(
        title: 'Total Berat',
        value:
            '${formatNumber(totalBerat)} ${widget.data['greige_unit']?['code'] ?? ''}',
        icon: Icons.scale_outlined,
        isTablet: isTablet,
      ),
    ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isTablet ? 16 : 0,
        vertical: isTablet ? 12 : 0,
      ),
      child: isTablet
          ? Row(
              children: boxes
                  .map((box) => Expanded(child: box))
                  .toList()
                  .separatedBy(CustomTheme().hGap('xl')),
            )
          : Column(
              children: boxes.separatedBy(CustomTheme().vGap('sm')),
            ),
    );
  }

  Widget _buildSummaryBox({
    required String title,
    required String value,
    required IconData icon,
    required bool isTablet,
  }) {
    return Container(
      padding: EdgeInsets.all(isTablet ? 16 : 10),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(isTablet ? 10 : 8),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),
      child: isTablet
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  icon,
                  size: CustomTheme().iconSize('lg'),
                  color: CustomTheme().buttonColor('primary'),
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: CustomTheme().fontSize('sm'),
                    color: Colors.grey[600],
                    fontWeight: CustomTheme().fontWeight('medium'),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: CustomTheme().fontSize('xl'),
                    fontWeight: CustomTheme().fontWeight('bold'),
                    color: Colors.grey[800],
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            )
          : Row(
              children: [
                Icon(
                  icon,
                  size: CustomTheme().iconSize('md'),
                  color: CustomTheme().buttonColor('primary'),
                ),
                CustomTheme().hGap('md'),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: CustomTheme().fontSize('xs'),
                          color: Colors.grey[600],
                          fontWeight: CustomTheme().fontWeight('medium'),
                        ),
                      ),
                      Text(
                        value,
                        style: TextStyle(
                          fontSize: CustomTheme().fontSize('md'),
                          fontWeight: CustomTheme().fontWeight('bold'),
                          color: Colors.grey[800],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
