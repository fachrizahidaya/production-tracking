import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/components/process/finish/finish_section.dart';

class FinishFormTab extends StatefulWidget {
  final id;
  final form;
  final formKey;
  final isLoading;
  final maklon;
  final handleChangeInput;
  final length;
  final width;
  final weight;
  final note;
  final qty;
  final qtyItem;
  final handleSelectWo;
  final data;
  final gsm;
  final totalWeight;
  final woData;

  final processData;
  final withItemGrade;
  final itemGradeOption;
  final withQtyAndWeight;
  final label;
  final forDyeing;
  final validateWeight;
  final weightWarning;
  final validateQty;
  final qtyWarning;
  final weightGood;
  final weightDefect;
  final packingQty;
  final combing;
  final spraying;
  final itemTypeOption;
  final defects;
  final defectQty;
  final weightGradeA;
  final finishedItem;
  final dyeingQty;
  final finishedItemGrb;
  final isInitializing;
<<<<<<< HEAD
<<<<<<< HEAD
  final reworkCategoryOption;
  final onMachineChanged;
<<<<<<< HEAD
  final handleItemQtyWarning;
  final onAttachmentChanged;

  const FinishFormTab(
      {super.key,
      this.form,
      this.formKey,
      this.id,
      this.isLoading,
      this.maklon,
      this.handleChangeInput,
      this.handleSelectWo,
      this.itemGradeOption,
      this.length,
      this.note,
      this.processData,
      this.qty,
      this.qtyItem,
      this.weight,
      this.width,
      this.withItemGrade,
      this.withQtyAndWeight,
      this.label,
      this.forDyeing,
      this.data,
      this.gsm,
      this.totalWeight,
      this.validateWeight,
      this.weightWarning,
      this.qtyWarning,
      this.validateQty,
      this.weightDefect,
      this.weightGood,
      this.woData,
      this.packingQty,
      this.combing,
      this.spraying,
      this.itemTypeOption,
      this.defects,
      this.defectQty,
      this.weightGradeA,
      this.finishedItem,
      this.dyeingQty,
      this.finishedItemGrb,
      this.isInitializing,
      this.reworkCategoryOption,
      this.onMachineChanged,
      this.handleItemQtyWarning,
      this.onAttachmentChanged});
=======
=======
  final reworkCategoryOption;
>>>>>>> 492187ba (fix: rework dyeing)
=======
>>>>>>> a5bfa759 (fix: kondisi button finish process)
  final handleItemQtyWarning;
  final onAttachmentChanged;

<<<<<<< HEAD
  const FinishFormTab({
    super.key,
    this.form,
    this.formKey,
    this.handleSelectMachine,
    this.id,
    this.isLoading,
    this.isMaklon,
    this.maklon,
    this.withMaklonOrMachine,
    this.withNoMaklonOrMachine,
    this.withOnlyMaklon,
    this.handleChangeInput,
    this.handleSelectLengthUnit,
    this.handleSelectUnit,
    this.handleSelectWidthUnit,
    this.allAttachments,
    this.handlePickAttachments,
    this.handleSelectQtyUnit,
    this.handleSelectQtyUnitItem,
    this.handleSelectQtyUnitDyeing,
    this.handleSelectWo,
    this.initialLength,
    this.initialNotes,
    this.initialQty,
    this.initialWeight,
    this.initialWidth,
    this.isChanged,
    this.isFormIncomplete,
    this.isSubmitting,
    this.itemGradeOption,
    this.length,
    this.note,
    this.processData,
    this.processId,
    this.qty,
    this.qtyItem,
    this.weight,
    this.width,
    this.withItemGrade,
    this.withQtyAndWeight,
    this.label,
    this.forDyeing,
    this.data,
    this.forPacking,
    this.weightDozen,
    this.gsm,
    this.totalWeight,
    this.validateWeight,
    this.weightWarning,
    this.qtyWarning,
    this.validateQty,
    this.handleRemainingQtyForGrade,
    this.handleTotalItemQty,
    this.onGradeChanged,
    this.dyeingLotNo,
    this.forHemming,
    this.forSewing,
    this.handleSelectFinishedMaterial,
    this.weightDefect,
    this.weightGood,
    this.woData,
    this.packingQty,
    this.combing,
    this.spraying,
    this.reworkLongHemming,
    this.itemTypeOption,
    this.defects,
    this.defectQty,
    this.handleUpdateDefect,
    this.weightGradeA,
    this.finishedItem,
    this.grades,
    this.dyeingQty,
    this.finishedItemGood,
    this.finishedItemGrb,
    this.isInitializing,
    this.reworkCategoryOption,
    this.onMachineChanged,
    this.handleItemQtyWarning,
  });
>>>>>>> 0ea83b69 (fix: warning cross cutting, sewing)
=======
  const FinishFormTab(
      {super.key,
      this.form,
      this.formKey,
      this.handleSelectMachine,
      this.id,
      this.isLoading,
      this.isMaklon,
      this.maklon,
      this.withMaklonOrMachine,
      this.withNoMaklonOrMachine,
      this.withOnlyMaklon,
      this.handleChangeInput,
      this.handleSelectLengthUnit,
      this.handleSelectUnit,
      this.handleSelectWidthUnit,
      this.allAttachments,
      this.handlePickAttachments,
      this.handleSelectQtyUnit,
      this.handleSelectQtyUnitItem,
      this.handleSelectQtyUnitDyeing,
      this.handleSelectWo,
      this.initialLength,
      this.initialNotes,
      this.initialQty,
      this.initialWeight,
      this.initialWidth,
      this.isChanged,
      this.isFormIncomplete,
      this.isSubmitting,
      this.itemGradeOption,
      this.length,
      this.note,
      this.processData,
      this.processId,
      this.qty,
      this.qtyItem,
      this.weight,
      this.width,
      this.withItemGrade,
      this.withQtyAndWeight,
      this.label,
      this.forDyeing,
      this.data,
      this.forPacking,
      this.weightDozen,
      this.gsm,
      this.totalWeight,
      this.validateWeight,
      this.weightWarning,
      this.qtyWarning,
      this.validateQty,
      this.handleRemainingQtyForGrade,
      this.handleTotalItemQty,
      this.onGradeChanged,
      this.dyeingLotNo,
      this.forHemming,
      this.forSewing,
      this.handleSelectFinishedMaterial,
      this.weightDefect,
      this.weightGood,
      this.woData,
      this.packingQty,
      this.combing,
      this.spraying,
      this.reworkLongHemming,
      this.itemTypeOption,
      this.defects,
      this.defectQty,
      this.handleUpdateDefect,
      this.weightGradeA,
      this.finishedItem,
      this.grades,
      this.dyeingQty,
      this.finishedItemGood,
      this.finishedItemGrb,
      this.isInitializing,
      this.reworkCategoryOption,
      this.onMachineChanged,
      this.handleItemQtyWarning,
      this.onAttachmentChanged});
>>>>>>> 2d04b2b6 (fix: attachment mandatory for packing)

  @override
  State<FinishFormTab> createState() => _FinishFormTabState();
}

class _FinishFormTabState extends State<FinishFormTab>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: Container(
            padding: CustomTheme().padding('content'),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FinishSection(
                  formKey: widget.formKey,
                  form: widget.form,
                  note: widget.note,
                  weight: widget.weight,
                  width: widget.width,
                  length: widget.length,
                  handleSelectWo: widget.handleSelectWo,
                  handleChangeInput: widget.handleChangeInput,
                  id: widget.id,
                  processData: widget.processData,
<<<<<<< HEAD
<<<<<<< HEAD
=======
                  isLoading: widget.isLoading,
>>>>>>> e98896ba (fix: finish)
=======
>>>>>>> 6f05bd35 (merge to fase 2  (#27))
                  withItemGrade: widget.withItemGrade,
                  itemGradeOption: widget.itemGradeOption,
                  qty: widget.qty,
                  withQtyAndWeight: widget.withQtyAndWeight,
                  qtyItem: widget.qtyItem,
                  label: widget.label,
                  forDyeing: widget.forDyeing,
                  data: widget.data,
                  gsm: widget.gsm,
                  totalWeight: widget.totalWeight,
                  validateWeight: widget.validateWeight,
                  weightWarning: widget.weightWarning,
                  validateQty: widget.validateQty,
                  qtyWarning: widget.qtyWarning,
                  weightDefect: widget.weightDefect,
                  weightGood: widget.weightGood,
                  woData: widget.woData,
                  packingQty: widget.packingQty,
                  combing: widget.combing,
                  spraying: widget.spraying,
                  itemTypeOption: widget.itemTypeOption,
                  defects: widget.defects,
                  defectQty: widget.defectQty,
                  weightGradeA: widget.weightGradeA,
                  finishedItem: widget.finishedItem,
                  dyeingQty: widget.dyeingQty,
                  finishedItemGrb: widget.finishedItemGrb,
                  isInitializing: widget.isInitializing,
<<<<<<< HEAD
<<<<<<< HEAD
                  reworkCategoryOption: widget.reworkCategoryOption,
                  onMachineChanged: widget.onMachineChanged,
<<<<<<< HEAD
=======
                  reworkCategoryOption: widget.reworkCategoryOption,
>>>>>>> 492187ba (fix: rework dyeing)
=======
>>>>>>> a5bfa759 (fix: kondisi button finish process)
                  handleItemQtyWarning: widget.handleItemQtyWarning,
                  onAttachmentChanged: widget.onAttachmentChanged,
<<<<<<< HEAD
=======
                  handleItemQtyWarning: widget.handleItemQtyWarning,
>>>>>>> 0ea83b69 (fix: warning cross cutting, sewing)
=======
>>>>>>> 2d04b2b6 (fix: attachment mandatory for packing)
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
