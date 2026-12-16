import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/appbar/custom_app_bar.dart';
import 'package:textile_tracking/helpers/result/show_alert_dialog.dart';
import 'package:textile_tracking/helpers/util/evaluation_draft.dart';
import 'package:textile_tracking/screens/evaluation/evaluation_attachments.dart';
import 'package:textile_tracking/screens/evaluation/bs/detail/category.dart';
import 'package:textile_tracking/screens/evaluation/bs/detail/info.dart';
import 'package:textile_tracking/screens/evaluation/bs/edit/action_button.dart';
import 'package:textile_tracking/screens/evaluation/bs/edit/edit_form.dart';
import 'package:textile_tracking/services/report_service.dart';

class BsEditScreen extends StatefulWidget {
  final Map<String, dynamic> data;

  const BsEditScreen({super.key, required this.data});

  @override
  State<BsEditScreen> createState() => _BsEditScreenState();
}

class _BsEditScreenState extends State<BsEditScreen> {
  final ReportService _reportService = ReportService();
  final TextEditingController _reasonController = TextEditingController();
  final TextEditingController _preventivePlanController =
      TextEditingController();
  bool _saving = false;
  int _visibleStep = 1;
  List<Map<String, dynamic>> _attachments = [];

  String get _draftType => 'bs';

  @override
  void initState() {
    super.initState();
    _reasonController.text = _textValue(widget.data['reason']);
    _preventivePlanController.text = _textValue(widget.data['preventivePlan']);
    _attachments = parseEvaluationAttachments(widget.data['attachments']);
    _visibleStep = _stepFromValues();
    _reasonController.addListener(_persistDraft);
    _preventivePlanController.addListener(_persistDraft);
    _loadDraft();
  }

  @override
  void dispose() {
    _reasonController.removeListener(_persistDraft);
    _preventivePlanController.removeListener(_persistDraft);
    _reasonController.dispose();
    _preventivePlanController.dispose();
    super.dispose();
  }

  String _textValue(dynamic value) {
    final text = value?.toString().trim() ?? '';
    return text == '-' ? '' : text;
  }

  int _stepFromValues() {
    if (_textValue(_preventivePlanController.text).isNotEmpty) return 2;
    return 1;
  }

  Future<void> _loadDraft() async {
    final draft = await EvaluationDraft.load(_draftType, widget.data['id']);
    if (!mounted || draft == null) return;

    setState(() {
      if (draft.containsKey('reason')) {
        _reasonController.text = draft['reason']?.toString() ?? '';
      }
      if (draft.containsKey('preventivePlan')) {
        _preventivePlanController.text =
            draft['preventivePlan']?.toString() ?? '';
      }
      if (draft.containsKey('attachments')) {
        final parsed = parseEvaluationAttachments(draft['attachments']);
        _attachments = parsed;
      }
      final savedStep = draft['visibleStep'];
      final parsedStep =
          savedStep is int ? savedStep : int.tryParse('$savedStep') ?? 1;
      _visibleStep = math.max(
        _stepFromValues(),
        parsedStep.clamp(1, 2),
      );
    });
  }

  Future<void> _persistDraft() async {
    await EvaluationDraft.save(_draftType, widget.data['id'], {
      'reason': _reasonController.text,
      'preventivePlan': _preventivePlanController.text,
      'visibleStep': _visibleStep,
      'attachments': _attachments,
    });
    if (mounted) setState(() {});
  }

  void _goNext() {
    if (_visibleStep >= 2 || !_canGoNext) return;
    setState(() => _visibleStep += 1);
    _persistDraft();
  }

  Future<void> _save() async {
    if (_saving || !_canSave) return;

    final warning = _planLengthWarning();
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
      final message = await _reportService.updateBsDetail(
        id: widget.data['id'],
        reason: _reasonController.text,
        actionPlan: '',
        preventivePlan: _preventivePlanController.text,
        attachments: _attachments,
      );
      await EvaluationDraft.clear(_draftType, widget.data['id']);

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

  bool get _canSave {
    return _reasonController.text.trim().length >= 8 &&
        _preventivePlanController.text.trim().length >= 8;
  }

  bool get _canGoNext {
    if (_visibleStep == 1) return _reasonController.text.trim().length >= 8;
    return false;
  }

  String? _planLengthWarning() {
    final invalid = <String>[];
    if (_reasonController.text.trim().length < 8) {
      invalid.add('Alasan dan Penyebab');
    }
    if (_preventivePlanController.text.trim().length < 8) {
      invalid.add('Rencana Pencegahan');
    }
    if (invalid.isEmpty) return null;
    if (invalid.length == 1) return '${invalid.first} minimal 8 karakter.';
    return '${invalid[0]} dan ${invalid[1]} minimal 8 karakter.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Edit Evaluasi BS',
        onReturn: () => Navigator.pop(context),
      ),
      backgroundColor: const Color(0xFFf9fafc),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(0, 16, 0, 16),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                child: BsInfo(data: widget.data),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                child: BsCategory(data: widget.data),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                child: BsEditForm(
                  label: 'Alasan dan Penyebab',
                  controller: _reasonController,
                ),
              ),
              if (_visibleStep >= 2) ...[
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                  child: BsEditForm(
                    label: 'Rencana Pencegahan',
                    controller: _preventivePlanController,
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                  child: EvaluationAttachmentEditor(
                    attachments: _attachments,
                    onChanged: (attachments) {
                      setState(() {
                        _attachments = attachments;
                      });
                      _persistDraft();
                    },
                  ),
                ),
              ],
              if (_visibleStep < 2) ...[
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                  child: BsNextButton(enabled: _canGoNext, onPressed: _goNext),
                ),
              ],
            ],
          ),
        ),
      ),
      bottomNavigationBar:
          BsSaveBar(enabled: _canSave, saving: _saving, onPressed: _save),
    );
  }
}
