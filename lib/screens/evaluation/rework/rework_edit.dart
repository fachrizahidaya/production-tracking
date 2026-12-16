import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/appbar/custom_app_bar.dart';
import 'package:textile_tracking/helpers/util/evaluation_draft.dart';
import 'package:textile_tracking/screens/evaluation/rework/edit/action_button.dart';
import 'package:textile_tracking/screens/evaluation/rework/edit/category.dart';
import 'package:textile_tracking/screens/evaluation/rework/edit/edit_form.dart';
import 'package:textile_tracking/screens/evaluation/rework/edit/info.dart';
import 'package:textile_tracking/services/report_service.dart';
import 'package:textile_tracking/screens/evaluation/evaluation_attachments.dart';

class ReworkEditScreen extends StatefulWidget {
  final Map<String, dynamic> data;

  const ReworkEditScreen({super.key, required this.data});

  @override
  State<ReworkEditScreen> createState() => _ReworkEditScreenState();
}

class _ReworkEditScreenState extends State<ReworkEditScreen> {
  final ReportService _reportService = ReportService();
  final TextEditingController _preventivePlanController =
      TextEditingController();
  bool _loadingReasons = true;
  int _visibleStep = 1;
  List<Map<String, dynamic>> _reasonOptions = [];
  List<Map<String, dynamic>> _selectedReasons = [];
  List<Map<String, dynamic>> _attachments = [];

  String get _draftType => 'rework';

  @override
  void initState() {
    super.initState();
    final reasons = widget.data['reasons'];
    if (reasons is List) {
      _selectedReasons = reasons
          .where((reason) => reason.toString().trim().isNotEmpty)
          .map(
            (reason) => <String, dynamic>{
              'id': reason.toString(),
              'value': reason.toString(),
              'label': reason.toString(),
            },
          )
          .toList();
    }
    _preventivePlanController.text = _textValue(widget.data['preventivePlan']);
    _attachments = parseEvaluationAttachments(widget.data['attachments']);
    _visibleStep = _stepFromValues();
    _preventivePlanController.addListener(_persistDraft);
    _loadDraft();
    _loadReasonOptions();
  }

  @override
  void dispose() {
    _preventivePlanController.removeListener(_persistDraft);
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
      final reasons = draft['reasons'];
      if (reasons is List) {
        _selectedReasons = List<Map<String, dynamic>>.from(
          reasons
              .whereType<Map>()
              .map((item) => Map<String, dynamic>.from(item)),
        );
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
      'reasons': _selectedReasons,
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

  String _errorMessage(Object error) {
    return error.toString().replaceFirst(RegExp(r'^Exception:\s*'), '');
  }

  bool get _canGoNext {
    if (_visibleStep == 1) return _selectedReasons.isNotEmpty;
    return false;
  }

  String? _planLengthWarning() {
    if (_preventivePlanController.text.trim().length >= 8) return null;
    return 'Rencana Pencegahan minimal 8 karakter.';
  }

  Future<void> _loadReasonOptions() async {
    try {
      final options = await _reportService.getReworkReasonOptions();
      final values = options.map((option) => option['value']).toSet();
      final selectedOnly = _selectedReasons
          .where((reason) => !values.contains(reason['value']))
          .toList();
      if (!mounted) return;
      setState(() {
        _reasonOptions = List<Map<String, dynamic>>.from([
          ...options,
          ...selectedOnly,
        ]);
        _loadingReasons = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _loadingReasons = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal mengambil pilihan alasan: $e')),
      );
    }
  }

  Future<void> _selectReason() async {
    if (_loadingReasons) return;

    final selectedValues =
        _selectedReasons.map((reason) => reason['value'].toString()).toSet();
    final availableOptions = _reasonOptions
        .where(
          (option) => !selectedValues.contains(option['value'].toString()),
        )
        .toList();

    final selected = await _showReasonSelectionSheet(availableOptions);

    if (selected == null || !mounted) return;
    setState(() {
      final nextSelected = List<Map<String, dynamic>>.from(_selectedReasons);
      for (final value in selected) {
        final valueKey = value.toString();
        final option = _reasonOptions.cast<Map<String, dynamic>>().firstWhere(
              (item) => item['value'].toString() == valueKey,
              orElse: () => <String, dynamic>{
                'id': valueKey,
                'value': valueKey,
                'label': valueKey,
              },
            );
        if (!nextSelected.any(
          (item) => item['value'].toString() == option['value'].toString(),
        )) {
          nextSelected.add(Map<String, dynamic>.from(option));
        }
      }
      _selectedReasons = nextSelected;
    });
    _persistDraft();
  }

  Future<List<dynamic>?> _showReasonSelectionSheet(
    List<Map<String, dynamic>> items,
  ) {
    return showModalBottomSheet<List<dynamic>>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) {
        var filteredItems = List<Map<String, dynamic>>.from(items);
        var selectedIds = <String>[];
        var searchQuery = '';

        return StatefulBuilder(
          builder: (context, setSheetState) {
            void applyFilter() {
              filteredItems = items
                  .where(
                    (item) => item['label']
                        .toString()
                        .toLowerCase()
                        .contains(searchQuery),
                  )
                  .toList();
            }

            Future<void> deleteOption(Map<String, dynamic> item) async {
              final optionId = item['id']?.toString().trim().isNotEmpty == true
                  ? item['id'].toString()
                  : item['value']?.toString();
              if (optionId == null || optionId.isEmpty) return;

              final confirmed = await showDialog<bool>(
                context: sheetContext,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Hapus Alasan'),
                  content: Text(
                    'Hapus alasan "${item['label']}" dari daftar?',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, false),
                      child: const Text('Batal'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, true),
                      child: const Text(
                        'Hapus',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );
              if (confirmed != true) return;

              try {
                await _reportService.deleteReworkReasonOption(optionId);
                setSheetState(() {
                  items.removeWhere(
                    (option) =>
                        option['id'].toString() == optionId ||
                        option['value'].toString() == optionId ||
                        option['value'].toString() == item['value'].toString(),
                  );
                  selectedIds.remove(item['value'].toString());
                  applyFilter();
                });
                if (!mounted) return;
                setState(() {
                  final valueKey = item['value'].toString();
                  _reasonOptions.removeWhere(
                    (option) =>
                        option['id'].toString() == optionId ||
                        option['value'].toString() == optionId ||
                        option['value'].toString() == valueKey,
                  );
                  _selectedReasons.removeWhere(
                    (option) =>
                        option['id'].toString() == optionId ||
                        option['value'].toString() == optionId ||
                        option['value'].toString() == valueKey,
                  );
                });
                _persistDraft();
              } catch (e) {
                if (!mounted) return;
                ScaffoldMessenger.of(this.context).showSnackBar(
                  SnackBar(content: Text(_errorMessage(e))),
                );
              }
            }

            return SafeArea(
              child: SizedBox(
                height: MediaQuery.of(context).size.height * 0.72,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
                      child: Text(
                        'Pilih Alasan Rework',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: TextField(
                        decoration: const InputDecoration(
                          hintText: 'Cari alasan',
                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (value) {
                          setSheetState(() {
                            searchQuery = value.trim().toLowerCase();
                            applyFilter();
                          });
                        },
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: filteredItems.isEmpty
                          ? const Center(child: Text('Tidak ada alasan'))
                          : ListView.separated(
                              itemCount: filteredItems.length,
                              separatorBuilder: (_, __) =>
                                  const Divider(height: 1),
                              itemBuilder: (context, index) {
                                final item = filteredItems[index];
                                final valueKey = item['value'].toString();
                                return CheckboxListTile(
                                  value: selectedIds.contains(valueKey),
                                  title: Text(item['label'].toString()),
                                  activeColor: Colors.green,
                                  secondary: IconButton(
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      color: Colors.red,
                                    ),
                                    onPressed: () => deleteOption(item),
                                  ),
                                  onChanged: (_) {
                                    setSheetState(() {
                                      if (selectedIds.contains(valueKey)) {
                                        selectedIds = List.from(selectedIds)
                                          ..remove(valueKey);
                                      } else {
                                        selectedIds = List.from(selectedIds)
                                          ..add(valueKey);
                                      }
                                    });
                                  },
                                );
                              },
                            ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                      child: Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.pop(sheetContext),
                              style: _secondarySheetButtonStyle(),
                              child: const Text('Batal'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () =>
                                  Navigator.pop(sheetContext, selectedIds),
                              style: _primarySheetButtonStyle(),
                              child: const Text('Terapkan'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Edit Evaluasi Rework',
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
                child: Info(
                  data: widget.data,
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                child: Category(
                  data: widget.data,
                ),
              ),
              const SizedBox(height: 16),
              EditForm(
                attachments: _attachments,
                data: widget.data,
                draftType: _draftType,
                preventivePlanController: _preventivePlanController,
                selectReason: _selectReason,
                selectedReasons: _selectedReasons,
                visibleStep: _visibleStep,
                reasonOptions: _reasonOptions,
                reportService: _reportService,
                onAttachmentsChanged: (attachments) {
                  setState(() => _attachments = attachments);
                },
                onReasonOptionsChanged: (reasonOptions) {
                  setState(() => _reasonOptions = reasonOptions);
                },
                onSelectedReasonsChanged: (selectedReasons) {
                  setState(() => _selectedReasons = selectedReasons);
                },
              ),
              if (_visibleStep < 2) ...[
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                  child: _buildNextButton(),
                ),
              ],
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: ActionButton(
          attachments: _attachments,
          data: widget.data,
          draftType: _draftType,
          planLengthWarning: _planLengthWarning,
          preventivePlanController: _preventivePlanController,
          reportService: _reportService,
          selectedReasons: _selectedReasons,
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

  Widget _buildNextButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _canGoNext ? _goNext : null,
        style: _primaryActionButtonStyle.copyWith(
          minimumSize: const WidgetStatePropertyAll(Size.fromHeight(48)),
        ),
        child: const Text(
          'Selanjutnya',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

ButtonStyle _primarySheetButtonStyle() => ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF4561DB),
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );

ButtonStyle _secondarySheetButtonStyle() => OutlinedButton.styleFrom(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
