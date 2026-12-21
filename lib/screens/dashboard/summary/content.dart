import 'package:flutter/material.dart';
import 'package:textile_tracking/components/home/dashboard/work-order/summary/summary_card.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';

class Content extends StatefulWidget {
  final bool isFetching;
  final bool isMobile;
  final activeData;
  final mapApiToSummaryCard;
  final bool showProgress;
  final processFilters;
  final selectedIndex;
  final isGreigeActive;
  final navigateToProcess;

  const Content(
      {super.key,
      this.isFetching = false,
      this.activeData,
      this.isGreigeActive,
      this.mapApiToSummaryCard,
      this.navigateToProcess,
      this.processFilters,
      this.selectedIndex,
      this.showProgress = false,
      this.isMobile = false});

  @override
  State<Content> createState() => _ContentState();
}

class _ContentState extends State<Content> {
  @override
  Widget build(BuildContext context) {
    final isTablet = !widget.isMobile;
    final listHeight = isTablet
        ? (widget.showProgress ? 220.0 : 150.0)
        : (widget.showProgress ? 170.0 : 140.0);

    if (widget.isFetching == true) {
      return SizedBox(
        height: 120,
        child: Center(
          child: Padding(
            padding: CustomTheme().padding('content'),
            child: CircularProgressIndicator(),
          ),
        ),
      );
    }

    if (widget.activeData.isEmpty) {
      return const SizedBox(
        height: 120,
        child: NoData(),
      );
    }

    return SizedBox(
      height: listHeight,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cardWidth = (constraints.maxWidth * (isTablet ? 0.55 : 0.68))
              .clamp(
                isTablet ? 360.0 : 220.0,
                isTablet ? 440.0 : 260.0,
              )
              .toDouble();

          return ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: widget.activeData.length,
            itemBuilder: (context, index) {
              final mappedItem =
                  widget.mapApiToSummaryCard(widget.activeData[index]);
              final isLast = index == widget.activeData.length - 1;

              return SizedBox(
                width: cardWidth,
                child: Padding(
                  padding: EdgeInsets.fromLTRB(16, 0, isLast ? 16 : 0, 0),
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: SummaryCard(
                      data: mappedItem,
                      showProgress: widget.showProgress,
                      filter: widget.processFilters[widget.selectedIndex],
                      isGreige: widget.isGreigeActive,
                      onTap: () => widget.navigateToProcess(
                        context,
                        mappedItem['name']?.toString(),
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
