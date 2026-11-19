import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/button/cancel_button.dart';
import 'package:textile_tracking/components/master/button/form_button.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class ProcessButton extends StatefulWidget {
  final data;
  final form;
  final isSubmitting;
  final labelProcess;
  final processId;
  final formKey;
  final handleSubmit;
  final handleCancel;
  final qtyWarning;
  final weightWarning;
  final weight;
  final qty;
  final bool Function() isQtyFullyDistributed;
  final withItemGrade;
  final withItemQtyAndWeight;
  final isAllMachineDone;
  final label;
  final hasItemQtyWarning;
<<<<<<< HEAD
<<<<<<< HEAD
  final attachments;
  final hasAttachment;
  final bool hasPackingGradeAStocks;
<<<<<<< HEAD
=======
>>>>>>> 0ea83b69 (fix: warning cross cutting, sewing)
=======
  final attachments;
  final hasAttachment;
>>>>>>> 2d04b2b6 (fix: attachment mandatory for packing)
=======
>>>>>>> b69cbd78 (fix: finish packing ambil stok)

  const ProcessButton(
      {super.key,
      this.processId,
      this.data,
      this.form,
      this.labelProcess,
      this.isSubmitting,
      this.handleSubmit,
      this.formKey,
      this.handleCancel,
      this.weightWarning,
      this.qtyWarning,
      this.weight,
      this.qty,
      required this.isQtyFullyDistributed,
      this.withItemGrade,
      this.withItemQtyAndWeight,
      this.isAllMachineDone,
      this.label,
<<<<<<< HEAD
<<<<<<< HEAD
      this.hasItemQtyWarning = false,
      this.attachments,
      this.hasAttachment,
      this.hasPackingGradeAStocks = false});
=======
      this.hasItemQtyWarning = false});
>>>>>>> 0ea83b69 (fix: warning cross cutting, sewing)
=======
      this.hasItemQtyWarning = false,
      this.attachments,
<<<<<<< HEAD
      this.hasAttachment});
>>>>>>> 2d04b2b6 (fix: attachment mandatory for packing)
=======
      this.hasAttachment,
      this.hasPackingGradeAStocks = false});
>>>>>>> b69cbd78 (fix: finish packing ambil stok)

  @override
  State<ProcessButton> createState() => _ProcessButtonState();
}

class _ProcessButtonState extends State<ProcessButton> {
  @override
  Widget build(BuildContext context) {
    final bool ignoresWarnings =
        widget.label == 'Sorting' || widget.label == 'Packing';
<<<<<<< HEAD
    final bool hasBasicError = !ignoresWarnings &&
=======
    final bool hasBasicError =
        !ignoresWarnings &&
>>>>>>> 0bf6ae33 (fix: lepas warning sortir dan packing)
        (widget.weightWarning != null || widget.qtyWarning != null);

<<<<<<< HEAD
<<<<<<< HEAD
    final bool isDyeingRework =
        widget.label == 'Dyeing' && widget.data?['rework'] == true;
=======
    final bool isNeedMachineValidation = [
      'dyeing',
      'press',
      'tumbler',
      'long slitting',
      'long hemming',
      'sewing',
      'cross cutting'
    ].contains(widget.label.toLowerCase());
>>>>>>> 26308054 (feat: multi mesin dyeing - long slitting)

<<<<<<< HEAD
=======
    final machines = widget.data?['machines'] ?? widget.form?['machines'] ?? [];
    final result = widget.isAllMachineDone(machines);
=======
>>>>>>> a52c5bbe (fix: hilangkan cek status mesin saat selesai)
    final bool isDyeingRework =
        widget.label == 'Dyeing' && widget.data?['rework'] == true;

>>>>>>> a5bfa759 (fix: kondisi button finish process)
    bool hasDyeingReworkError() {
      if (!isDyeingRework) {
        return false;
      }

      final reworkCategory = widget.form?['rework_category']?.toString();
      final reworkType = widget.form?['rework_type'] as List? ?? [];
      final reworkMethod = widget.form?['rework_method'] as List? ?? [];

      return reworkCategory == null ||
          reworkCategory.isEmpty ||
          (reworkCategory == 'perbaikan' && reworkType.isEmpty) ||
          (reworkType.contains('perbaikan_warna') && reworkMethod.isEmpty);
    }
<<<<<<< HEAD
=======

<<<<<<< HEAD
    bool hasMachineError() {
      if (!isNeedMachineValidation) {
        return false;
      }

      if (isDyeingRework) {
        return machines.isNotEmpty && !result;
      }

      return !result;
    }
>>>>>>> a5bfa759 (fix: kondisi button finish process)

=======
>>>>>>> a52c5bbe (fix: hilangkan cek status mesin saat selesai)
    double parseSafeWeight(dynamic value) {
      if (value == null) return 0;

      if (value is num) return value.toDouble();

      String str = value.toString().trim();

      if (str.isEmpty) return 0;

      str = str.replaceAll('.', '');
      str = str.replaceAll(',', '.');

      return double.tryParse(str) ?? 0;
    }

    bool hasInvalidWeightItems() {
      final items = widget.form?['items'];

      if (items == null || items is! List || items.isEmpty) {
        return true;
      }

      return items.any((item) {
        final goodWeight = parseSafeWeight(item['good_weight']);
        final bsWeight = parseSafeWeight(item['bs_weight']);

        return goodWeight == 0 && bsWeight == 0;
      });
    }

    double parseSafeQty(dynamic value) {
      if (value == null) return 0;

      if (value is num) return value.toDouble();

      return double.tryParse(
            value.toString().replaceAll(',', '').trim(),
          ) ??
          0;
    }

    bool hasInvalidQtyItems() {
      final items = widget.form?['items'];

      if (items == null || items is! List || items.isEmpty) {
        return true;
      }

      return items.any((item) {
        final qty = parseSafeQty(item['qty']);
        return qty <= 0;
      });
    }

    final bool hasWeightItemError =
        widget.label == 'Long Hemming' ? hasInvalidWeightItems() : false;

    final bool hasQtyItemError =
        (widget.label == 'Cross Cutting' || widget.label == 'Sewing')
            ? hasInvalidQtyItems()
            : false;

<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 2d04b2b6 (fix: attachment mandatory for packing)
    final bool hasPackingAttachmentError = widget.label == 'Packing' &&
        ((widget.attachments == null) ||
            (widget.attachments is! List) ||
            (widget.attachments as List)
                .where((e) => e['is_add_button'] != true)
                .isEmpty);

<<<<<<< HEAD
    final bool isDisabled = hasBasicError ||
        hasWeightItemError ||
        hasQtyItemError ||
        hasDyeingReworkError() ||
        // hasPackingAttachmentError ||
        (!ignoresWarnings &&
            widget.hasItemQtyWarning == true &&
<<<<<<< HEAD
            !widget.hasPackingGradeAStocks);
=======
=======
>>>>>>> 2d04b2b6 (fix: attachment mandatory for packing)
    final bool isDisabled = hasBasicError ||
        hasWeightItemError ||
        hasQtyItemError ||
        hasDyeingReworkError() ||
        // hasPackingAttachmentError ||
<<<<<<< HEAD
        widget.hasItemQtyWarning == true;
>>>>>>> 0ea83b69 (fix: warning cross cutting, sewing)
=======
        (widget.hasItemQtyWarning == true &&
=======
>>>>>>> 0bf6ae33 (fix: lepas warning sortir dan packing)
            !widget.hasPackingGradeAStocks);
>>>>>>> b69cbd78 (fix: finish packing ambil stok)

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          color: Colors.white,
          padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          child: ValueListenableBuilder<bool>(
            valueListenable: widget.isSubmitting,
            builder: (context, isSubmitting, _) {
              return Row(
                children: [
                  Expanded(
                    child: CancelButton(
                      label: 'Batal',
                      customHeight: 56.0,
                      fontSize: CustomTheme().fontSize('xl'),
                      onPressed: () => widget.handleCancel(context),
                    ),
                  ),
                  Expanded(
                      child: FormButton(
                    label: widget.labelProcess,
                    isDisabled: isDisabled,
                    customHeight: 56.0,
                    fontSize: CustomTheme().fontSize('xl'),
                    onPressed: () async {
                      widget.isSubmitting.value = true;
                      try {
                        if (!widget.formKey.currentState!.validate()) {
                          return;
                        }

                        if (widget.processId != null) {
                          await widget.handleSubmit(context);
                        }
                      } finally {
                        widget.isSubmitting.value = false;
                      }
                    },
                  ))
                ].separatedBy(CustomTheme().hGap('xl')),
              );
            },
          ),
        ),
      ),
    );
  }
}
