import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/container/template.dart';
import 'package:textile_tracking/components/master/form/text_form.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class LongHemmingWeightSection extends StatefulWidget {
  final List<dynamic> items;
  final Function(int index, String key, dynamic value) onChange;
  final VoidCallback onRecalculate;
  final workOrders;

  const LongHemmingWeightSection(
      {super.key,
      required this.items,
      required this.onChange,
      required this.onRecalculate,
      this.workOrders});

  @override
  State<LongHemmingWeightSection> createState() =>
      _LongHemmingWeightSectionState();
}

class _LongHemmingWeightSectionState extends State<LongHemmingWeightSection> {
  final Map<int, TextEditingController> _goodControllers = {};
  final Map<int, TextEditingController> _bsControllers = {};

  @override
  void initState() {
    super.initState();

    for (int i = 0; i < widget.items.length; i++) {
      final item = widget.items[i];

      _goodControllers[i] = TextEditingController(
        text: item['good_weight']?.toString() ?? '0',
      );

      _bsControllers[i] = TextEditingController(
        text: item['bs_weight']?.toString() ?? '0',
      );
    }
  }

  void _handleGoodWeight(int index, String value) {
    final safeValue = value.toString().trim().isEmpty ? '0' : value.toString();

    widget.onChange(index, 'good_weight', safeValue);

    widget.onRecalculate();

    setState(() {});
  }

  void _handleBsWeight(int index, String value) {
    final safeValue = value.toString().trim().isEmpty ? '0' : value.toString();

    widget.onChange(index, 'bs_weight', safeValue);

    widget.onRecalculate();

    setState(() {});
  }

  @override
  void dispose() {
    for (final controller in _goodControllers.values) {
      controller.dispose();
    }

    for (final controller in _bsControllers.values) {
      controller.dispose();
    }

    super.dispose();
  }

  Widget _buildItemContent(
    BuildContext context,
    int index,
    dynamic item,
  ) {
    final semiFinished = item['semifinished_product'];
    final finished = item['finished_product'];

    final woItems = widget.workOrders;

    String getSpkNo(Map<String, dynamic> item) {
      final woItemId = item['wo_item_id'];
      final itemCode = item['finished_product']?['code'];

      final matched = woItems.cast<Map<String, dynamic>?>().firstWhere(
            (e) => e?['id'] == woItemId && e?['item_code'] == itemCode,
            orElse: () => null,
          );

      return matched?['spk_no']?.toString() ?? woItemId.toString();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Semi Finished
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Colors.orange.shade100,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Produk Setengah Jadi',
                      style: TextStyle(
                        fontWeight: CustomTheme().fontWeight('semibold'),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      semiFinished?['code'] ?? '-',
                    ),
                    Text(
                      semiFinished?['name'] ?? '-',
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            /// Finished Product
            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Colors.green.shade100,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Produk Jadi',
                      style: TextStyle(
                        fontWeight: CustomTheme().fontWeight('semibold'),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      finished?['code'] ?? '-',
                    ),
                    Text(
                      finished?['name'] ?? '-',
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Colors.green.shade100,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'No. SPK',
                      style: TextStyle(
                        fontWeight: CustomTheme().fontWeight('semibold'),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      getSpkNo(item) ?? '-',
                    ),
                  ],
                ),
              ),
            ),
          ].separatedBy(CustomTheme().hGap('xl')),
        ),

        Row(
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width > 700
                  ? (MediaQuery.of(context).size.width - 80) / 2
                  : double.infinity,
              child: TextForm(
                label: 'Berat Bagus (KG)',
                controller: _goodControllers[index],
                initialValue: item['good_weight']?.toString() ?? '0',
                req: false,
                isNumber: true,
                isSorting: true,
                handleChange: (value) => _handleGoodWeight(index, value),
              ),
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width > 700
                  ? (MediaQuery.of(context).size.width - 80) / 2
                  : double.infinity,
              child: TextForm(
                label: 'Berat BS (KG)',
                controller: _bsControllers[index],
                initialValue: item['bs_weight']?.toString() ?? '0',
                req: false,
                isNumber: true,
                isSorting: true,
                handleChange: (value) => _handleBsWeight(index, value),
              ),
            ),
          ].separatedBy(CustomTheme().hGap('xl')),
        ),
      ].separatedBy(CustomTheme().vGap('xl')),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) {
      return NoData();
    }

    /// SINGLE ITEM
    if (widget.items.length == 1) {
      return TemplateCard(
        title: 'Berat Produk',
        icon: Icons.scale_outlined,
        child: _buildItemContent(
          context,
          0,
          widget.items.first,
        ),
      );
    }

    /// MULTIPLE ITEMS
    return DefaultTabController(
      length: widget.items.length,
      child: Column(
        children: [
          Container(
            height: 50,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 6),
              child: TabBar(
                isScrollable: true,
                dividerColor: Colors.transparent,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.black,
                indicatorColor: Colors.white,
                indicator: BoxDecoration(
                  color: Colors.blue[800],
                  borderRadius: BorderRadius.circular(6),
                ),
                tabAlignment: TabAlignment.start,
                tabs: widget.items.asMap().entries.map((entry) {
                  final index = entry.key;
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 315dbb9f (fix: material di tab)
=======
>>>>>>> 143fc05c (long hemming - packing (#36))
                  final item = entry.value;
                  final itemCode = item['semifinished_product']?['code'] ??
                      item['finished_product']?['code'] ??
                      item['item_code'] ??
                      'Item ${index + 1}';
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> bb29b60b (fix: clear warning)
=======
>>>>>>> 315dbb9f (fix: material di tab)
=======
>>>>>>> 143fc05c (long hemming - packing (#36))

                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 8,
                    ),
                    child: Tab(
                      text: itemCode.toString(),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          SizedBox(
            height: 420,
            child: TabBarView(
              children: widget.items.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;

                return SingleChildScrollView(
                  padding: EdgeInsets.only(top: 16),
                  child: _buildItemContent(
                    context,
                    index,
                    item,
                  ),
                );
              }).toList(),
            ),
          ),
        ].separatedBy(CustomTheme().vGap('lg')),
      ),
    );
  }
}
