// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:textile_tracking/components/dyeing/rework/list_form.dart';

class CreateForm extends StatefulWidget {
  final formKey;
  final form;
  final handleSubmit;
  final data;
  final selectWorkOrder;
  final selectMachine;
  final selectReworkCategory;
  final reworkCategoryOption;
<<<<<<< HEAD
<<<<<<< HEAD
  final onFormChanged;
=======
>>>>>>> 4b77f060 (feat: option rework dyeing)
=======
  final onFormChanged;
>>>>>>> c3460539 (fix: kondisi button rework)
  final id;
  final isLoading;

<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 4b77f060 (feat: option rework dyeing)
  const CreateForm(
      {super.key,
      this.formKey,
      this.form,
      this.handleSubmit,
      this.data,
      this.selectWorkOrder,
      this.selectMachine,
      this.selectReworkCategory,
      this.reworkCategoryOption,
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> c3460539 (fix: kondisi button rework)
      this.onFormChanged,
      this.id,
      this.isLoading});
=======
  const CreateForm({
    super.key,
    this.formKey,
    this.form,
    this.selectWorkOrder,
    this.selectMachine,
    this.id,
  });
>>>>>>> dae95221 (fix: rework)
=======
      this.id,
      this.isLoading});
>>>>>>> 4b77f060 (feat: option rework dyeing)

  @override
  State<CreateForm> createState() => _CreateFormState();
}

class _CreateFormState extends State<CreateForm> {
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 4b77f060 (feat: option rework dyeing)
  final ValueNotifier<bool> _isSubmitting = ValueNotifier(false);

  bool get _isFormIncomplete {
    final woId = widget.form?['wo_id'];

<<<<<<< HEAD
<<<<<<< HEAD
=======
    final machines = widget.form?['machines'] as List? ?? [];

>>>>>>> 4b77f060 (feat: option rework dyeing)
=======
>>>>>>> c3460539 (fix: kondisi button rework)
    final reworkCategory = widget.form?['rework_category'];

    final reworkType = widget.form?['rework_type'] as List? ?? [];

    final reworkMethod = widget.form?['rework_method'] as List? ?? [];

    final isPerbaikan = reworkCategory == 'perbaikan';

    final isPerbaikanWarna = reworkType.contains('perbaikan_warna');

    return woId == null ||
<<<<<<< HEAD
<<<<<<< HEAD
=======
        machines.isEmpty ||
>>>>>>> 4b77f060 (feat: option rework dyeing)
=======
>>>>>>> c3460539 (fix: kondisi button rework)
        reworkCategory == null ||
        (isPerbaikan && reworkType.isEmpty) ||
        (isPerbaikanWarna && reworkMethod.isEmpty);
  }

  String? _getValidationMessage() {
    final woId = widget.form?['wo_id'];

<<<<<<< HEAD
<<<<<<< HEAD
=======
    final machines = widget.form?['machines'] as List? ?? [];

>>>>>>> 4b77f060 (feat: option rework dyeing)
=======
>>>>>>> c3460539 (fix: kondisi button rework)
    final reworkCategory = widget.form?['rework_category'];

    final reworkType = widget.form?['rework_type'] as List? ?? [];

    final reworkMethod = widget.form?['rework_method'] as List? ?? [];

    final isPerbaikan = reworkCategory == 'perbaikan';

    final isPerbaikanWarna = reworkType.contains('perbaikan_warna');

    if (woId == null) {
      return 'Work Order wajib dipilih.';
    }

<<<<<<< HEAD
<<<<<<< HEAD
=======
    if (machines.isEmpty) {
      return 'Minimal pilih satu mesin.';
    }

>>>>>>> 4b77f060 (feat: option rework dyeing)
=======
>>>>>>> c3460539 (fix: kondisi button rework)
    if (reworkCategory == null || reworkCategory.toString().isEmpty) {
      return 'Kategori Rework wajib dipilih.';
    }

    if (isPerbaikan && reworkType.isEmpty) {
      return 'Minimal pilih satu jenis perbaikan.';
    }

    if (isPerbaikanWarna && reworkMethod.isEmpty) {
      return 'Metode Perbaikan Warna wajib dipilih minimal satu.';
    }

    return null;
  }

<<<<<<< HEAD
=======
>>>>>>> dae95221 (fix: rework)
=======
>>>>>>> 4b77f060 (feat: option rework dyeing)
  @override
  Widget build(BuildContext context) {
    return ListForm(
      formKey: widget.formKey,
      id: widget.id,
      form: widget.form,
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 60891fcb (fix: rework dyeing)
      data: widget.data,
      selectWorkOrder: widget.selectWorkOrder,
      selectMachine: widget.selectMachine,
      selectReworkCategory: widget.selectReworkCategory,
      reworkCategoryOption: widget.reworkCategoryOption,
      isSubmitting: _isSubmitting,
      isFormIncomplete: _isFormIncomplete,
      handleSubmit: widget.handleSubmit,
      handlePickAttachments: null,
<<<<<<< HEAD
<<<<<<< HEAD
      onFormChanged: widget.onFormChanged,
=======
      selectWorkOrder: widget.selectWorkOrder,
      selectMachine: widget.selectMachine,
>>>>>>> dae95221 (fix: rework)
=======
>>>>>>> 4b77f060 (feat: option rework dyeing)
=======
      onFormChanged: widget.onFormChanged,
>>>>>>> c3460539 (fix: kondisi button rework)
    );
  }
}
