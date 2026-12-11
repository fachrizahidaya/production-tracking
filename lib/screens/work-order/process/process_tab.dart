import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/screens/work-order/process/process_item.dart';

class ProcessTab extends StatefulWidget {
  final dynamic data;

  const ProcessTab({super.key, this.data});

  @override
  State<ProcessTab> createState() => _ProcessTabState();
}

class _ProcessTabState extends State<ProcessTab> {
  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> items =
        (widget.data?['processes'] ?? []).cast<Map<String, dynamic>>();
    final isMobile = MediaQuery.sizeOf(context).width <= 600;

    if (items.isEmpty) {
      return const Center(child: Text('No Data'));
    }

    if (isMobile) {
      return ListView.separated(
        padding: CustomTheme().padding('content'),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          return ProcessItem(
            item: items[index],
            allProcesses: items,
          );
        },
      );
    }

    return GridView.builder(
      padding: CustomTheme().padding('content'),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 520,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.9,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return ProcessItem(
          item: items[index],
          allProcesses: items,
        );
      },
    );
  }
}
