// ignore_for_file: file_names, use_build_context_synchronously, deprecated_member_use, prefer_final_fields

import 'dart:async';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/result/format_idr.dart';
import 'package:textile_tracking/helpers/result/show_alert_dialog.dart';
import 'package:textile_tracking/helpers/result/show_confirmation_dialog.dart';
import 'package:textile_tracking/helpers/result/show_image_dialog.dart';
import 'package:textile_tracking/helpers/result/to_double.dart';
import 'package:textile_tracking/screens/update/detail_list.dart';

class UpdateProcess extends StatefulWidget {
  final id;
  final label;
  final form;
  final data;
  final woData;
  final handleUpdate;
  final service;
  final fetchMachine;
  final getMachineOptions;
  final withMaklon;
  final maklon;
  final handleChangeInput;
  final withQtyAndWeight;
  final length;
  final width;
  final weight;
  final isSubmitting;
  final forDyeing;
  final grades;
  final note;
  final itemGradeOption;
  final itemTypeOption;
  final defects;
  final reworkLongHemming;
  final combing;
  final spraying;
  final cuttingSewingQty;
  final packingQty;
  final gsm;
  final totalWeight;
  final weightPerDozen;
  final weightGradeA;
  final finishedItemGrb;
  final finishedItemGood;
  final finishedItemMaterial;

  const UpdateProcess(
      {super.key,
      this.label,
      this.id,
      this.form,
      this.withMaklon,
      this.data,
      this.maklon,
      this.handleChangeInput,
      this.withQtyAndWeight,
      this.length,
      this.weight,
      this.width,
      this.handleUpdate,
      this.isSubmitting,
      this.forDyeing,
      this.service,
      this.fetchMachine,
      this.getMachineOptions,
      this.grades,
      this.note,
      this.itemGradeOption,
      this.itemTypeOption,
      this.defects,
      this.reworkLongHemming,
      this.combing,
      this.spraying,
      this.woData,
      this.cuttingSewingQty,
      this.packingQty,
      this.gsm,
      this.totalWeight,
      this.weightPerDozen,
      this.weightGradeA,
      this.finishedItemGrb,
      this.finishedItemGood,
      this.finishedItemMaterial});

  @override
  State<UpdateProcess> createState() => _UpdateProcessState();
}

class _UpdateProcessState extends State<UpdateProcess>
    with AutomaticKeepAliveClientMixin {
  final ValueNotifier<bool> _isLoading = ValueNotifier(false);
  bool _isMaklon = false;
  late List<Map<String, dynamic>> _grades;
  late List<Map<String, dynamic>> _defects;
  double beratLusin = 0;
  double gsm = 0;
  double totalBeratA = 0;
  double totalBerat = 0;
  late List<Map<String, dynamic>> _allAttachments;

  bool _gradeASourceInvalid = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();

    _isMaklon = widget.data['maklon'] ?? false;
    _grades = (widget.grades ?? [])
        .map<Map<String, dynamic>>((e) => Map<String, dynamic>.from(e))
        .toList();
    _defects = (widget.defects ?? [])
        .map<Map<String, dynamic>>((e) => Map<String, dynamic>.from(e))
        .toList();
    _allAttachments = [
      ...(widget.form['attachments'] ?? []).cast<Map<String, dynamic>>(),
      {'is_add_button': true},
    ];

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _syncGradesWithOptions();
      _syncDefectsWithOptions();
    });
  }

  void _syncGradesWithOptions() {
    final List<Map<String, dynamic>> updated = [];

    for (int i = 0; i < widget.itemGradeOption.length; i++) {
      final grade = widget.itemGradeOption[i];

      final existing = _grades.firstWhere(
        (g) => g['item_grade_id'].toString() == grade['id'].toString(),
        orElse: () => {},
      );

      dynamic greigeItemId;

      if (i == 0) {
        greigeItemId = widget.finishedItemGood.isNotEmpty
            ? widget.finishedItemGood[0]['value']
            : null;
      } else if (i == 1) {
        greigeItemId = widget.finishedItemGrb.isNotEmpty
            ? widget.finishedItemGrb[0]['value']
            : null;
      } else if (i == 2) {
        greigeItemId = null;
      } else {
        greigeItemId = existing['greige_item_id'];
      }

      updated.add({
        'item_grade_id': grade['id'],
        'unit_id': existing['unit_id'] ?? 1,
        'qty': existing['qty'] ?? '0',
        'notes': existing['notes'] ?? '',
        'greige_item_id': greigeItemId,
        'name': grade['name'] ?? ''
      });
    }

    setState(() {
      _grades = updated;
    });

    widget.handleChangeInput('grades', _grades);
    _updateTotalSorting();
  }

  void _syncDefectsWithOptions() {
    final List<Map<String, dynamic>> updated = [];

    for (var defect in _defects) {
      // Extract defect type ID from nested structure or from flat structure
      final defectId =
          defect['type']?['id'] ?? defect['defect_type_id'] ?? defect['id'];

      // Check if this defect type exists in master data
      final exists = (widget.itemTypeOption ?? []).firstWhere(
        (type) => type['id'].toString() == defectId.toString(),
        orElse: () => <String, dynamic>{},
      );

      // Only keep if exists in master data
      if (exists.isNotEmpty) {
        updated.add({
          'defect_type_id': defectId,
          'qty': defect['qty'] ?? '0',
        });
      }
    }

    setState(() {
      _defects = updated;
      widget.form['defects'] = _defects;
    });

    widget.handleChangeInput('defects', _defects);
    _updateTotalSorting();
  }

  Future<File?> _compressImage(String path) async {
    if (kIsWeb) {
      return File(path);
    }

    final dir = await getTemporaryDirectory();
    final targetPath =
        '${dir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg';
    final result = await FlutterImageCompress.compressAndGetFile(
      path,
      targetPath,
      quality: 70,
    );

    return result == null ? null : File(result.path);
  }

  Future<void> _pickAttachments(ImageSource source) async {
    try {
      final image = await ImagePicker().pickImage(source: source);

      if (image == null) return;

      final compressedFile = await _compressImage(image.path);

      if (compressedFile == null || !mounted) return;

      setState(() {
        _allAttachments.removeWhere((e) => e['is_add_button'] == true);
        _allAttachments.add({
          'name': compressedFile.path.split('/').last,
          'path': compressedFile.path,
          'extension': compressedFile.path.split('.').last,
          'isNew': true,
        });
        _allAttachments.add({'is_add_button': true});
        widget.form['attachments'] =
            _allAttachments.where((e) => e['is_add_button'] != true).toList();
      });
    } catch (e) {
      if (!mounted) return;

      await showAlertDialog(
        context: context,
        title: 'Error',
        message: e.toString(),
      );
    }
  }

  Future<bool?> _handleDeleteAttachment(Map item) async {
    if (!mounted) return false;

    final completer = Completer<bool?>();

    showConfirmationDialog(
      context: context,
      isLoading: _isLoading,
      title: 'Hapus Lampiran',
      message: 'Apakah Anda yakin ingin menghapus lampiran ini?',
      buttonBackground: CustomTheme().buttonColor('danger'),
      onConfirm: () async {
        await Future.delayed(Duration(milliseconds: 200));

        if (!mounted) {
          completer.complete(false);
          return;
        }

        setState(() {
          _allAttachments.remove(item);
          widget.form['attachments'] =
              _allAttachments.where((e) => e['is_add_button'] != true).toList();
        });

        Navigator.pop(context);
        completer.complete(true);
      },
    );

    return completer.future;
  }

  double _calculateTotalVermak() {
    final spraying = parseSafe(widget.spraying.text);
    final combing = parseSafe(widget.combing.text);
    final rework = parseSafe(widget.reworkLongHemming.text);

    return spraying + combing + rework;
  }

  double _calculateTotalQtySorting() {
    double totalGrades = 0;

    for (var grade in _grades) {
      final qty = parseSafe(grade['qty']);
      totalGrades += qty;
    }

    return totalGrades + _calculateTotalVermak();
  }

  void _updateTotalSorting() {
    final total = _calculateTotalQtySorting();
    widget.handleChangeInput('total_sorting', formatIdr(total));
  }

  String formatId(num value) {
    final formatter = NumberFormat('#,##0.00', 'id_ID');
    return formatter.format(value);
  }

  double parseSafe(dynamic value) {
    if (value == null) return 0;

    final clean = value.toString().replaceAll('.', '').replaceAll(',', '.');

    return double.tryParse(clean) ?? 0;
  }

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

  void calculateLongHemmingWeight() {
    final items = List<Map<String, dynamic>>.from(widget.form['items'] ?? []);

    double total = 0;

    for (final item in items) {
      final good = parseSafe(item['good_weight']);
      final defect = parseSafe(item['bs_weight']);

      total += good + defect;
    }

    setState(() {
      widget.handleChangeInput(
        'weight',
        total.toStringAsFixed(2),
      );

      widget.weight.value = TextEditingValue(
        text: total.toStringAsFixed(2),
        selection: TextSelection.collapsed(
          offset: total.toStringAsFixed(2).length,
        ),
      );
    });
  }

  List<Map<String, dynamic>> buildGradesPayload() {
    final items = widget.form['items'] ?? [];

    final Map<int, Map<String, dynamic>> groupedGrades = {};

    for (final item in items) {
      final grades = item['grades'] ?? [];

      for (final grade in grades) {
        final gradeId = grade['item_grade_id'];

        if (!groupedGrades.containsKey(gradeId)) {
          groupedGrades[gradeId] = {
            'item_grade_id': gradeId,
            'notes': 'Grade ${grade['name']}',
            'items': [],
          };
        }

        groupedGrades[gradeId]!['items'].add({
          'item_id': grade['item_id'],
          'semifinished_product_id': grade['semifinished_product_id'],
          'qty': grade['qty'] ?? 0,

          /// AMBIL DARI GRADE
          'spraying': grade['spraying'] ?? 0,
          'rework_long_hemming': grade['rework_long_hemming'] ?? 0,
          'combing': grade['combing'] ?? 0,

          'defects': item['defects'] ?? [],
        });
      }
    }

    return groupedGrades.values.toList();
  }

  List<Map<String, dynamic>> _buildGradeATransfers() {
    final items = widget.form['items'] ?? [];
    final transfers = <Map<String, dynamic>>[];

    for (final item in items) {
      if (item is! Map) continue;
      final rows = item['absorbed_work_orders'];
      if (rows is! List) continue;

      for (final row in rows) {
        if (row is! Map) continue;
        final fromSortingId = row['sorting_id'] ?? row['from_sorting_id'];
        if (fromSortingId == null) continue;

        transfers.add({
          'from_sorting_id': _transferId(fromSortingId),
          'item_id': _transferId(row['item_id']),
          'qty': row['qty'] ?? 0,
        });
      }
    }

    return transfers;
  }

  dynamic _transferId(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? value;
  }

  Future<void> _handleCancel(BuildContext context) async {
    if (context.mounted) {
      showConfirmationDialog(
          context: context,
          isLoading: _isLoading,
          onConfirm: () async {
            await Future.delayed(Duration(milliseconds: 200));
            Navigator.pop(context);
            Navigator.pop(context);
          },
          title: 'Batal Edit Proses ${widget.label}',
          message: 'Anda yakin ingin kembali? Semua perubahan tidak disimpan',
          buttonBackground: CustomTheme().buttonColor('danger'));
    }
  }

  Future<void> _handleSubmit(BuildContext context) async {
    if (context.mounted) {
      final attachments = widget.form['attachments'];
      final hasAttachment = attachments is List &&
          attachments.any(
            (attachment) =>
                attachment is Map && attachment['is_add_button'] != true,
          );

      if (widget.label == 'Packing' && !hasAttachment) {
        await showAlertDialog(
          context: context,
          title: 'Peringatan',
          message: 'Lampiran wajib diisi.',
        );
        return;
      }

      showConfirmationDialog(
        context: context,
        isLoading: widget.isSubmitting,
        onConfirm: () async {
          await Future.delayed(Duration(milliseconds: 200));
          widget.isSubmitting.value = true;

          try {
            if (widget.label == 'Dyeing' ||
                widget.label == 'Press' ||
                widget.label == 'Tumbler' ||
                widget.label == 'Long Slitting' ||
                widget.label == 'Long Hemming' ||
                widget.label == 'Cross Cutting' ||
                widget.label == 'Sewing') {
              final machines = List<Map<String, dynamic>>.from(
                widget.data['machines'] ?? [],
              );

              widget.form['machines'] = machines;
              widget.form['machine_ids'] =
                  List<dynamic>.from(widget.form['machine_ids'] ?? []);

              widget.form['machine_id'] = null;
              widget.form['nama_mesin'] = null;
              widget.form['maklon'] = false;
              widget.form['maklon_name'] = null;
            }

            if (widget.label == 'Sorting') {
              widget.form['spraying'] = toDouble(widget.form['spraying']);
              widget.form['rework_long_hemming'] =
                  toDouble(widget.form['rework_long_hemming']);
              widget.form['combing'] = toDouble(widget.form['combing']);

              widget.form['grades'] = buildGradesPayload();
              widget.form['grade_a_transfers'] = _buildGradeATransfers();
            }

            /// 🔥 MAKLON
            else if (_isMaklon == true) {
              widget.form['machines'] = [];
              widget.form['machine_id'] = null;
              widget.form['nama_mesin'] = null;
              widget.form['maklon'] = true;
            }

            /// 🔥 SINGLE MACHINE
            else {
              widget.form['machines'] = [];
              widget.form['maklon_name'] = null;
              widget.form['maklon'] = false;
            }

            if (widget.label == 'Dyeing' && widget.data['rework'] == true) {
              final reworkCategory =
                  widget.form?['rework_category']?.toString();
              final reworkTypes = List<String>.from(
                widget.form?['rework_type'] ?? [],
              );

              if (reworkCategory != 'perbaikan') {
                widget.form['rework_type'] = [];
                widget.form['rework_method'] = [];
              } else if (!reworkTypes.contains('perbaikan_warna')) {
                widget.form['rework_method'] = [];
              }
            }

            widget.form.remove('semifinished_products');

            widget.form['wo_id'] = widget.data['wo_id'];

            try {
              await widget.handleUpdate(widget.data['id'].toString());
            } catch (e) {
              if (mounted) {
                await showAlertDialog(
                  context: context,
                  title: 'Gagal menyimpan ${widget.label}',
                  message: _getErrorMessage(e),
                );
              }
            }
          } finally {
            widget.isSubmitting.value = false;
          }
        },
        title: 'Edit Proses ${widget.label}',
        message: 'Anda yakin ingin mengubah proses?',
        buttonBackground: CustomTheme().buttonColor('primary'),
      );
    }
  }

  String _getErrorMessage(Object error) {
    final message = error.toString();
    return message.startsWith('Exception: ')
        ? message.substring('Exception: '.length)
        : message;
  }

  @override
  void didUpdateWidget(covariant UpdateProcess oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.itemGradeOption != widget.itemGradeOption) {
      _syncGradesWithOptions();
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final formItems = _itemsInWorkOrderOrder();
    if (formItems != null) {
      widget.form['items'] = formItems;
    }

    final woItems = widget.data['work_orders']['items'];

    final isReworkDyeing =
        widget.label == 'Dyeing' && widget.data['rework'] == true;

    return DetailList(
      allAttachments: _allAttachments,
      calculateLongHemmingWeight: calculateLongHemmingWeight,
      data: widget.data,
      forDyeing: widget.forDyeing,
      form: widget.form,
      formatId: formatId,
      gradeASourceInvalid: _gradeASourceInvalid,
      onGradeASourceInvalid: (invalid) {
        if (_gradeASourceInvalid == invalid) return;
        setState(() => _gradeASourceInvalid = invalid);
      },
      handleCancel: _handleCancel,
      handleChangeInput: widget.handleChangeInput,
      handleDeleteAttachment: _handleDeleteAttachment,
      handleSubmit: _handleSubmit,
      id: widget.id,
      isMaklon: _isMaklon,
      onMaklonChanged: (value) {
        setState(() {
          _isMaklon = value;
          widget.form['maklon'] = value;
        });
      },
      isReworkDyeing: isReworkDyeing,
      isSubmitting: widget.isSubmitting,
      label: widget.label,
      maklon: widget.maklon,
      pickAttachments: _pickAttachments,
      service: widget.service,
      fetchMachine: widget.fetchMachine,
      getMachineOptions: widget.getMachineOptions,
      showImageDialog: showImageDialog,
      woItems: woItems,
      woData: widget.woData,
      withMaklon: widget.withMaklon,
      withQtyAndWeight: widget.withQtyAndWeight,
    );
  }

  List<Map<String, dynamic>>? _itemsInWorkOrderOrder() {
    final rawItems = widget.form['items'];
    final rawWoItems = widget.data['work_orders']?['items'];

    if (rawItems is! List || rawWoItems is! List) return null;

    final items = rawItems
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
    final ordered = <Map<String, dynamic>>[];
    final used = <int>{};

    for (final woItem in rawWoItems) {
      for (var i = 0; i < items.length; i++) {
        if (used.contains(i)) continue;

        final item = items[i];
        if (item['wo_item_id']?.toString() == woItem['id']?.toString()) {
          ordered.add(item);
          used.add(i);
          break;
        }
      }
    }

    for (var i = 0; i < items.length; i++) {
      if (!used.contains(i)) ordered.add(items[i]);
    }

    return ordered;
  }
}
