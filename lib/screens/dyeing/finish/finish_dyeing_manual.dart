// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:textile_tracking/screens/finish/%5Bfinish_process_id%5D.dart';
import 'package:textile_tracking/screens/dyeing/model/dyeing.dart';

class FinishDyeingManual extends StatefulWidget {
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
  final woId;
  final forSewing;
  final forHemming;
  final finishedItemOptions;
  final finishedItemOptionGrb;

  const FinishDyeingManual(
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
      this.woId,
      this.finishedItemOptions,
      this.finishedItemOptionGrb});

  @override
  State<FinishDyeingManual> createState() => _FinishDyeingManualState();
}

class _FinishDyeingManualState extends State<FinishDyeingManual> {
  final DyeingService _dyeingService = DyeingService();

  final TextEditingController _noteController = TextEditingController();
  final TextEditingController _qtyController = TextEditingController();
  final TextEditingController _lengthController = TextEditingController();
  final TextEditingController _widthController = TextEditingController();

  late List<dynamic> workOrderOption = [];
  late List<dynamic> unitOption = [];

  Map<String, dynamic> woData = {};
  Map<String, dynamic> dyeingData = {};

  var dyeingId = '';

  @override
  void initState() {
    _qtyController.text = widget.form?['qty']?.toString() ?? '';
    _lengthController.text = widget.form?['length']?.toString() ?? '0';
    _widthController.text = widget.form?['width']?.toString() ?? '0';
    _noteController.text = widget.form?['notes']?.toString() ?? '';

    if (widget.data != null) {
      woData = widget.data!;
    }

    widget.form?['length'] ??= '0';
    widget.form?['width'] ??= '0';
    widget.form?['qty'] ??= '0';

    super.initState();
  }

  @override
  void dispose() {
    if (widget.form != null) {
      widget.form!.clear();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FinishProcessManual(
      title: 'Selesai Dyeing',
      id: widget.id,
      label: 'Dyeing',
      data: widget.data,
      form: widget.form,
      handleSubmit: widget.handleSubmit,
      fetchWorkOrder: (service) => service.fetchFinishOptions(),
      fetchItemGrade: (service) => service.fetchOptions(),
      fetchFinishItem: (service) => service.fetchOptions(),
      getWorkOrderOptions: (service) => service.dataListOption,
      getFinishedItemOptions: (service) => service.dataListOption,
      processService: _dyeingService,
      handleChangeInput: widget.handleChangeInput,
      idProcess: 'dyeing_id',
      processId: widget.processId,
      forDyeing: widget.forDyeing,
      withItemGrade: widget.withItemGrade,
      withQtyAndWeight: widget.withQtyAndWeight,
      forPacking: widget.forPacking,
      forSewing: widget.forSewing,
      forHemming: widget.forHemming,
      woId: widget.woId,
      finishedItemOptions: widget.finishedItemOptions,
      finishedItemOptionGrb: widget.finishedItemOptionGrb,
    );
  }
}
