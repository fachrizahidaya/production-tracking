// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:textile_tracking/screens/work-order/process/components/item_list.dart';

class CardContent extends StatefulWidget {
  final data;
  final isTablet;
  final processKey;

  const CardContent({super.key, this.data, this.isTablet, this.processKey});

  @override
  State<CardContent> createState() => _CardContentState();
}

class _CardContentState extends State<CardContent> {
  bool isExpandedRework = false;

  @override
  Widget build(BuildContext context) {
    final bool isList = widget.data is List;

    final Map<String, dynamic> mainData = isList
        ? widget.data.last
        : widget.data; // ambil latest (cycle terakhir)

    final List allData = isList ? widget.data : [widget.data];

    final processNumber = getProcessNumber(mainData, widget.processKey);

    return ItemList(
      allData: allData,
      hasProductionItems: _hasProductionItems,
      isExpandedRework: isExpandedRework,
      onToggleRework: () {
        setState(() {
          isExpandedRework = !isExpandedRework;
        });
      },
      isTablet: widget.isTablet,
      mainData: mainData,
      processKey: widget.processKey,
      processNumber: processNumber,
    );
  }

  bool _hasProductionItems(Map<String, dynamic> data) {
    return (data['items'] != null && (data['items'] as List).isNotEmpty) ||
        (data['semifinished_products'] != null &&
            (data['semifinished_products'] as List).isNotEmpty) ||
        (data['finished_products'] != null &&
            (data['finished_products'] as List).isNotEmpty);
  }

  String? getProcessNumber(Map<String, dynamic> data, String processKey) {
    switch (processKey) {
      case 'dyeing':
        return data['dyeing_no'];
      case 'press':
        return data['press_no'];
      case 'tumbler':
        return data['tumbler_no'];
      case 'stenter':
        return data['stenter_no'];
      case 'long_slitting':
        return data['ls_no'];
      case 'long_hemming':
        return data['lh_no'];
      case 'cross_cutting':
        return data['cc_no'];
      case 'sewing':
        return data['sewing_no'];
      case 'embroidery':
        return data['emb_no'];
      case 'printing':
        return data['print_no'];
      case 'sorting':
        return data['sorting_no'];
      case 'packing':
        return data['packing_no'];
      default:
        return null;
    }
  }
}
