import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/appbar/custom_app_bar.dart';
import 'package:textile_tracking/components/master/button/cancel_button.dart';
import 'package:textile_tracking/components/master/button/form_button.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/screens/update/detail_work_order.dart';
import 'package:textile_tracking/helpers/util/attachment_picker.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';
import 'package:textile_tracking/screens/update/list/machine.dart';
import 'package:textile_tracking/screens/update/list/maklon.dart';
import 'package:textile_tracking/screens/update/list/packing_form.dart';
import 'package:textile_tracking/screens/update/list/packing_info.dart';
import 'package:textile_tracking/screens/update/list/process_no.dart';
import 'package:textile_tracking/screens/update/list/rework_form.dart';
import 'package:textile_tracking/screens/update/process/cutting_sewing.dart';
import 'package:textile_tracking/screens/update/process/long_hemming.dart';
import 'package:textile_tracking/screens/update/process/sorting_edit.dart';

class DetailList extends StatefulWidget {
  final label;
  final id;
  final data;
  final form;
  final maklon;
  final isMaklon;
  final ValueChanged<bool>? onMaklonChanged;
  final withMaklon;
  final handleSubmit;
  final handleCancel;
  final woData;
  final withQtyAndWeight;
  final forDyeing;
  final handleChangeInput;
  final isSubmitting;
  final service;
  final fetchMachine;
  final getMachineOptions;
  final calculateLongHemmingWeight;
  final allAttachments;
  final pickAttachments;
  final handleDeleteAttachment;
  final showImageDialog;
  final gradeASourceInvalid;
  final ValueChanged<bool>? onGradeASourceInvalid;
  final formatId;
  final isReworkDyeing;
  final woItems;

  const DetailList({
    super.key,
    this.label,
    this.id,
    this.data,
    this.withMaklon,
    this.form,
    this.handleCancel,
    this.handleSubmit,
    this.forDyeing,
    this.withQtyAndWeight,
    this.woData,
    this.handleChangeInput,
    this.isSubmitting,
    this.maklon,
    this.isMaklon,
    this.onMaklonChanged,
    this.service,
    this.fetchMachine,
    this.getMachineOptions,
    this.allAttachments,
    this.calculateLongHemmingWeight,
    this.gradeASourceInvalid,
    this.onGradeASourceInvalid,
    this.handleDeleteAttachment,
    this.pickAttachments,
    this.showImageDialog,
    this.formatId,
    this.isReworkDyeing,
    this.woItems,
  });

  @override
  State<DetailList> createState() => _DetailListState();
}

class _DetailListState extends State<DetailList> {
  double parseInput(dynamic value) {
    if (value == null) return 0;

    if (value is num) {
      return value.toDouble();
    }

    String str = value.toString().trim();

    if (str.isEmpty) return 0;

    final ribuanRegex = RegExp(r'^\d{1,3}(\.\d{3})+$');

    if (ribuanRegex.hasMatch(str)) {
      str = str.replaceAll('.', '');
      return double.tryParse(str) ?? 0;
    }

    if (str.contains(',')) {
      str = str.replaceAll('.', '');
      str = str.replaceAll(',', '.');
    }

    return double.tryParse(str) ?? 0;
  }

  String getSpkNo(Map<String, dynamic> item) {
    final woItemId = item['wo_item_id'];
    final itemCode = item['finished_product']?['code'];

    final matched = widget.woItems.cast<Map<String, dynamic>?>().firstWhere(
          (e) => e?['id'] == woItemId && e?['item_code'] == itemCode,
          orElse: () => null,
        );

    return matched?['spk_no']?.toString() ?? woItemId.toString();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: Scaffold(
            backgroundColor: Color(0xFFf9fafc),
            appBar: CustomAppBar(
              title: 'Edit ${widget.label}',
              onReturn: () => widget.handleCancel(context),
              id: widget.id,
            ),
            body: SafeArea(
              child: Column(
                children: [
                  Container(
                    color: Colors.white,
                    child: TabBar(tabs: [
                      Tab(
                        text: 'Form Edit',
                      ),
                      Tab(
                        text: 'Info WO',
                      ),
                    ]),
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        SingleChildScrollView(
                            child: Container(
                          padding: CustomTheme().padding('content'),
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ProcessNo(
                                  data: widget.data,
                                  label: widget.label,
                                ),
                                if (widget.data['machines'] == null &&
                                    widget.data['maklon'] != null)
                                  Maklon(
                                    data: widget.data,
                                    form: widget.form,
                                    isMaklon: widget.isMaklon,
                                    onMaklonChanged: widget.onMaklonChanged,
                                    maklon: widget.maklon,
                                    withMaklon: widget.withMaklon,
                                  ),
                                if (!widget.isMaklon &&
                                    widget.label != 'Sorting' &&
                                    widget.label != 'Packing')
                                  Machine(
                                    data: widget.data,
                                    form: widget.form,
                                    label: widget.label,
                                    service: widget.service,
                                    fetchMachine: widget.fetchMachine,
                                    getMachineOptions: widget.getMachineOptions,
                                  ),
                                if (widget.label == 'Long Hemming')
                                  LongHemmingWeightSection(
                                    items: widget.form['items'] ?? [],
                                    workOrders: widget.data['work_orders']
                                            ?['items'] ??
                                        [],
                                    onChange: (index, key, value) {
                                      final items =
                                          List<Map<String, dynamic>>.from(
                                              widget.form['items']);

                                      items[index][key] = value;

                                      widget.handleChangeInput('items', items);
                                    },
                                    onRecalculate:
                                        widget.calculateLongHemmingWeight,
                                  ),
                                if (widget.label == 'Cross Cutting' ||
                                    widget.label == 'Sewing')
                                  CuttingSewingQtySection(
                                    label: widget.label,
                                    items: widget.form['items'] ?? [],
                                    workOrders: widget.data['work_orders']
                                            ?['items'] ??
                                        [],
                                    onChange: (index, key, value) {
                                      final items =
                                          List<Map<String, dynamic>>.from(
                                        widget.form['items'],
                                      );

                                      items[index][key] = value;

                                      widget.handleChangeInput(
                                        'items',
                                        items,
                                      );
                                    },
                                  ),
                                if (widget.label == 'Sorting')
                                  SortingEditSection(
                                    form: widget.form,
                                    data: widget.data,
                                    handleChangeInput: widget.handleChangeInput,
                                    onSourceQtyInvalid: (invalid) {
                                      widget.onGradeASourceInvalid
                                          ?.call(invalid);
                                    },
                                  ),
                                if (widget.isReworkDyeing)
                                  ReworkForm(
                                    data: widget.data,
                                    form: widget.form,
                                    handleChangeInput: widget.handleChangeInput,
                                  ),
                                if (widget.label == 'Packing')
                                  PackingInfo(
                                    data: widget.data,
                                    form: widget.form,
                                    parseInput: parseInput,
                                    formatId: widget.formatId,
                                  ),
                                if (widget.label == 'Packing')
                                  PackingForm(
                                    data: widget.data,
                                    form: widget.form,
                                    getSpkNo: getSpkNo,
                                    onGradeASourceInvalid:
                                        widget.onGradeASourceInvalid,
                                    handleChangeInput: widget.handleChangeInput,
                                    parseInput: parseInput,
                                    woData: widget.woData,
                                  ),
                                if (widget.label == 'Packing')
                                  AttachmentPicker(
                                    attachments: widget.allAttachments,
                                    onAddAttachment: widget.pickAttachments,
                                    onDeleteAttachment:
                                        widget.handleDeleteAttachment,
                                    onPreviewImage: (isNew, filePath) {
                                      widget.showImageDialog(
                                        context,
                                        isNew,
                                        filePath,
                                      );
                                    },
                                  ),
                              ].separatedBy(CustomTheme().vGap('xl'))),
                        )),
                        DetailWorkOrder(
                          data: widget.woData,
                          form: widget.form,
                          withQtyAndWeight: widget.withQtyAndWeight,
                          label: widget.label,
                          forDyeing: widget.forDyeing,
                          withNote: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            bottomNavigationBar: SafeArea(
              child: Container(
                color: Colors.white,
                padding: CustomTheme().padding('content'),
                child: ValueListenableBuilder<bool>(
                  valueListenable: widget.isSubmitting,
                  builder: (context, isSubmitting, _) {
                    return Row(
                      children: [
                        Expanded(
                          child: CancelButton(
                            label: 'Batal',
                            onPressed: () => widget.handleCancel(context),
                            customHeight: 56.0,
                            fontSize: CustomTheme().fontSize('xl'),
                          ),
                        ),
                        Expanded(
                            child: FormButton(
                          label: 'Simpan',
                          isDisabled: (widget.label == 'Sorting' ||
                                  widget.label == 'Packing') &&
                              widget.gradeASourceInvalid,
                          onPressed: () {
                            widget.handleSubmit(context);
                          },
                          customHeight: 56.0,
                          fontSize: CustomTheme().fontSize('xl'),
                        ))
                      ].separatedBy(CustomTheme().hGap('xl')),
                    );
                  },
                ),
              ),
            ),
          )),
    );
  }
}
