import 'package:flutter/material.dart';
import 'package:textile_tracking/screens/finish/%5Bfinish_process_id%5D.dart';
import 'package:textile_tracking/screens/long-hemming/model/long_hemming.dart';

class FinishLongHemmingManual extends StatefulWidget {
  final id;
  final Map<String, dynamic>? data;
  final Map<String, dynamic>? form;
  final handleSubmit;
  final handleChangeInput;
  final processId;
  final forPacking;
  final withItemGrade;
  final withQtyAndWeight;
  final forDyeing;
  final forSewing;
  final forHemming;
  final finishedItemOptions;
  final finishedItemOptionGrb;

  const FinishLongHemmingManual(
      {super.key,
      this.id,
      this.data,
      this.form,
      this.handleSubmit,
      this.handleChangeInput,
      this.processId,
      this.forDyeing,
      this.forPacking,
      this.withItemGrade,
      this.withQtyAndWeight,
      this.forHemming,
      this.forSewing,
      this.finishedItemOptions,
      this.finishedItemOptionGrb});

  @override
  State<FinishLongHemmingManual> createState() =>
      _FinishLongHemmingManualState();
}

class _FinishLongHemmingManualState extends State<FinishLongHemmingManual> {
  final LongHemmingService _longHemmingService = LongHemmingService();

  @override
  void initState() {
    widget.form?['length'] ??= '0';
    widget.form?['width'] ??= '0';
    widget.form?['weight'] ??= '0';

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FinishProcessManual(
      title: 'Selesai Long Hemming',
      id: widget.id,
      label: 'Long Hemming',
      data: widget.data,
      form: widget.form,
      handleSubmit: widget.handleSubmit,
      fetchWorkOrder: (service) => service.fetchHemmingFinishOptions(),
      getWorkOrderOptions: (service) => service.dataListOption,
      fetchFinishItem: (service) => service.fetchOptions(),
      getFinishedItemOptions: (service) => service.dataListOption,
      processService: _longHemmingService,
      handleChangeInput: widget.handleChangeInput,
      idProcess: 'long_hemming_id',
      processId: widget.processId,
      forDyeing: widget.forDyeing,
      withItemGrade: widget.withItemGrade,
      withQtyAndWeight: widget.withQtyAndWeight,
      forPacking: widget.forPacking,
      forHemming: widget.forHemming,
      forSewing: widget.forSewing,
      finishedItemOptions: widget.finishedItemOptions,
      finishedItemOptionGrb: widget.finishedItemOptionGrb,
    );
  }
}
