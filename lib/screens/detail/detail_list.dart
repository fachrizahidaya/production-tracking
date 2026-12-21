// ignore_for_file: deprecated_member_use, unnecessary_null_comparison, unnecessary_to_list_in_spreads

import 'package:flutter/material.dart';
import 'package:textile_tracking/screens/detail/list/mobile/mobile_layout.dart';
import 'package:textile_tracking/screens/detail/list/tablet/tablet_layout.dart';
import 'package:textile_tracking/screens/detail/list/work-order/work_order_info.dart';

class DetailList extends StatefulWidget {
  final dynamic data;
  final no;
  final onRefresh;
  final withItemGrade;
  final withQtyAndWeight;
  final label;
  final forDyeing;
  final maklon;

  final form;

  const DetailList({
    super.key,
    required this.data,
    this.onRefresh,
    this.no,
    this.forDyeing = false,
    this.label,
    this.withItemGrade = false,
    this.withQtyAndWeight = false,
    this.maklon,
    this.form,
  });

  @override
  State<DetailList> createState() => _DetailListState();
}

class _DetailListState extends State<DetailList> with TickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
  }

  String capitalizeWords(String text) {
    return text.toLowerCase().split(' ').map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1);
    }).join(' ');
  }

  double parseSafe(dynamic value) {
    if (value == null) {
      return 0;
    }

    if (value is int) {
      return value.toDouble();
    }

    if (value is double) {
      return value;
    }

    return double.tryParse(
          value.toString(),
        ) ??
        0;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet = constraints.maxWidth > 600;

        return RefreshIndicator(
          onRefresh: () async => widget.onRefresh(),
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(0, 0, 0, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WorkOrderInfo(
                  isTablet: isTablet,
                  data: widget.data,
                ),

                // Main Content
                if (isTablet)
                  TabletLayout(
                    data: widget.data,
                    forDyeing: widget.forDyeing,
                    label: widget.label,
                    no: widget.no,
                    withItemGrade: widget.withItemGrade,
                    withQtyAndWeight: widget.withQtyAndWeight,
                  )
                else
                  MobileLayout(
                    data: widget.data,
                    forDyeing: widget.forDyeing,
                    label: widget.label,
                    no: widget.no,
                    withItemGrade: widget.withItemGrade,
                    withQtyAndWeight: widget.withQtyAndWeight,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
