import 'package:flutter/material.dart';
import 'package:textile_tracking/helpers/result/show_alert_dialog.dart';
import 'package:textile_tracking/helpers/util/evaluation_draft.dart';
import 'package:textile_tracking/services/report_service.dart';

class ActionButton extends StatefulWidget {
  final List<Map<String, dynamic>> selectedReasons;
  final TextEditingController preventivePlanController;
  final ReportService reportService;
  final List<Map<String, dynamic>> attachments;
  final Map<String, dynamic> data;
  final String draftType;
  final String? Function() planLengthWarning;

  const ActionButton(
      {super.key,
      required this.selectedReasons,
      required this.preventivePlanController,
      required this.reportService,
      required this.attachments,
      required this.data,
      required this.draftType,
      required this.planLengthWarning});

  @override
  State<ActionButton> createState() => _ActionButtonState();
}

class _ActionButtonState extends State<ActionButton> {
  bool _saving = false;

  bool get _canSave {
    return widget.selectedReasons.isNotEmpty &&
        widget.preventivePlanController.text.trim().length >= 8;
  }

  Future<void> _save() async {
    if (_saving || !_canSave) return;

    final warning = widget.planLengthWarning();
    if (warning != null) {
      await showAlertDialog(
        context: context,
        title: 'Peringatan',
        message: warning,
      );
      return;
    }

    setState(() => _saving = true);

    try {
      final message = await widget.reportService.updateReworkDetail(
        id: widget.data['id'],
        reasons: widget.selectedReasons
            .map((reason) => reason['value'].toString())
            .toList(),
        actionPlan: '',
        preventivePlan: widget.preventivePlanController.text,
        attachments: widget.attachments,
      );
      await EvaluationDraft.clear(widget.draftType, widget.data['id']);

      if (!mounted) return;
      Navigator.pop(context, message);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      await showAlertDialog(
        context: context,
        title: 'Gagal Menyimpan',
        message: _errorMessage(e),
      );
    }
  }

  String _errorMessage(Object error) {
    return error.toString().replaceFirst(RegExp(r'^Exception:\s*'), '');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        height: 48,
        child: ElevatedButton(
          onPressed: _canSave && !_saving ? _save : null,
          style: _primaryActionButtonStyle,
          child: _saving
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Text('Simpan'),
        ),
      ),
    );
  }

  ButtonStyle get _primaryActionButtonStyle => ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF4561DB),
        foregroundColor: Colors.white,
        disabledBackgroundColor: Colors.grey.shade300,
        disabledForegroundColor: Colors.grey.shade600,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      );
}
