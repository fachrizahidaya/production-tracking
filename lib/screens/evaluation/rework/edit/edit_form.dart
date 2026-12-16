import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/container/template.dart';
import 'package:textile_tracking/components/master/form/multi_select_form.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/evaluation_draft.dart';
import 'package:textile_tracking/screens/evaluation/evaluation_attachments.dart';
import 'package:textile_tracking/screens/evaluation/rework/edit/reason_form.dart';

class EditForm extends StatefulWidget {
  final TextEditingController preventivePlanController;
  final List<Map<String, dynamic>> attachments;
  final int visibleStep;
  final List<Map<String, dynamic>> selectedReasons;
  final Map<String, dynamic> data;
  final String draftType;
  final VoidCallback selectReason;
  final List<Map<String, dynamic>> reasonOptions;
  final dynamic reportService;
  final ValueChanged<List<Map<String, dynamic>>>? onAttachmentsChanged;
  final ValueChanged<List<Map<String, dynamic>>>? onReasonOptionsChanged;
  final ValueChanged<List<Map<String, dynamic>>>? onSelectedReasonsChanged;

  const EditForm(
      {super.key,
      required this.preventivePlanController,
      required this.attachments,
      required this.visibleStep,
      required this.selectedReasons,
      required this.data,
      required this.draftType,
      required this.selectReason,
      required this.reasonOptions,
      required this.reportService,
      this.onAttachmentsChanged,
      this.onReasonOptionsChanged,
      this.onSelectedReasonsChanged});

  @override
  State<EditForm> createState() => _EditFormState();
}

class _EditFormState extends State<EditForm> {
  Future<void> _addReasonOption() async {
    final label = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const ReasonForm(),
    );

    final trimmed = label?.trim() ?? '';
    if (trimmed.isEmpty || !mounted) return;

    if (trimmed.length < 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Alasan minimal 8 karakter')),
      );
      return;
    }

    final normalized = trimmed.toLowerCase();
    Map<String, dynamic>? existingOption;
    for (final option in widget.reasonOptions) {
      if (option['label'].toString().trim().toLowerCase() == normalized ||
          option['value'].toString().trim().toLowerCase() == normalized) {
        existingOption = option;
        break;
      }
    }

    if (existingOption != null) {
      final existing = existingOption;
      final nextSelected =
          List<Map<String, dynamic>>.from(widget.selectedReasons);
      if (!nextSelected.any(
        (item) => item['value'].toString() == existing['value'].toString(),
      )) {
        nextSelected.add(Map<String, dynamic>.from(existing));
        widget.onSelectedReasonsChanged?.call(nextSelected);
        _persistDraft(selectedReasons: nextSelected);
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Alasan sudah ada dan dipilih')),
      );
      return;
    }

    try {
      final option =
          await widget.reportService.createReworkReasonOption(trimmed);
      if (!mounted) return;
      final mapped = Map<String, dynamic>.from(option);
      final nextOptions = List<Map<String, dynamic>>.from(widget.reasonOptions);
      final nextSelected =
          List<Map<String, dynamic>>.from(widget.selectedReasons);
      if (!nextOptions.any(
        (item) => item['value'].toString() == mapped['value'].toString(),
      )) {
        nextOptions.add(mapped);
      }
      if (!nextSelected.any(
        (item) => item['value'].toString() == mapped['value'].toString(),
      )) {
        nextSelected.add(Map<String, dynamic>.from(mapped));
      }
      widget.onReasonOptionsChanged?.call(nextOptions);
      widget.onSelectedReasonsChanged?.call(nextSelected);
      _persistDraft(selectedReasons: nextSelected);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Alasan berhasil ditambahkan')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_errorMessage(e))),
      );
    }
  }

  String _errorMessage(Object error) {
    return error.toString().replaceFirst(RegExp(r'^Exception:\s*'), '');
  }

  Future<void> _persistDraft({
    List<Map<String, dynamic>>? selectedReasons,
    List<Map<String, dynamic>>? attachments,
  }) async {
    await EvaluationDraft.save(widget.draftType, widget.data['id'], {
      'reasons': selectedReasons ?? widget.selectedReasons,
      'preventivePlan': widget.preventivePlanController.text,
      'visibleStep': widget.visibleStep,
      'attachments': attachments ?? widget.attachments,
    });
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
          child: _buildReasonForm(),
        ),
        if (widget.visibleStep >= 2) ...[
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
            child: _buildEditorForm(
              label: 'Rencana Pencegahan',
              controller: widget.preventivePlanController,
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
            child: EvaluationAttachmentEditor(
              attachments: widget.attachments,
              onChanged: (attachments) {
                widget.onAttachmentsChanged?.call(attachments);
                _persistDraft(attachments: attachments);
              },
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildReasonForm() {
    return _buildFormCard(
      label: 'Alasan',
      child: Column(
        children: [
          if (widget.selectedReasons.isNotEmpty) ...[
            _buildSelectedReasons(),
            const SizedBox(height: 12),
          ],
          MultiSelectForm(
            label: 'Alasan Rework',
            selectedValues: widget.selectedReasons
                .map((reason) => reason['value'])
                .toList(),
            selectedItems: const [],
            selectedLabel: '',
            onTap: widget.selectReason,
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: _addReasonOption,
              icon: const Icon(Icons.add),
              label: const Text('Tambah alasan baru'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEditorForm({
    required String label,
    required TextEditingController controller,
  }) {
    return _buildFormCard(
      label: label,
      child: TextField(
        controller: controller,
        minLines: 6,
        maxLines: 12,
        decoration: CustomTheme().inputDecoration('Masukkan $label'),
      ),
    );
  }

  Widget _buildFormCard({required String label, required Widget child}) {
    return TemplateCard(
      title: label,
      icon: Icons.description_outlined,
      child: child,
    );
  }

  Widget _buildSelectedReasons() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Alasan terpilih',
            style: TextStyle(
              color: Colors.grey.shade700,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            children: widget.selectedReasons
                .map(
                  (item) => InputChip(
                    label: Text(item['label'].toString()),
                    onDeleted: () {
                      final nextSelected = List<Map<String, dynamic>>.from(
                          widget.selectedReasons)
                        ..removeWhere(
                          (reason) => reason['value'] == item['value'],
                        );
                      widget.onSelectedReasonsChanged?.call(nextSelected);
                      _persistDraft(selectedReasons: nextSelected);
                    },
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
