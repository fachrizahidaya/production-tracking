import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:textile_tracking/components/master/container/template.dart';
import 'package:textile_tracking/components/master/dialog/select_dialog.dart';
import 'package:textile_tracking/components/master/form/group_form.dart';
import 'package:textile_tracking/components/master/form/select_form.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/result/show_alert_dialog.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';
import 'package:textile_tracking/screens/dyeing/model/dyeing.dart';

class ReworkForm extends StatefulWidget {
  final data;
  final form;
  final handleChangeInput;

  const ReworkForm({super.key, this.form, this.handleChangeInput, this.data});

  @override
  State<ReworkForm> createState() => _ReworkFormState();
}

class _ReworkFormState extends State<ReworkForm> {
  List<dynamic> _reworkCategoryOptions = [];
  bool _isFetchingReworkCategory = false;

  @override
  void initState() {
    super.initState();
    _mapExistingDyeingRework();
    WidgetsBinding.instance
        .addPostFrameCallback((_) => _loadReworkCategories());
  }

  Future<void> _loadReworkCategories() async {
    setState(() => _isFetchingReworkCategory = true);
    try {
      final service = Provider.of<DyeingService>(context, listen: false);
      final options = await service.fetchReworkCategoryOptions(context);
      if (!mounted) return;
      _reworkCategoryOptions = options;
      _mapExistingDyeingRework();
      setState(() {});
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$error')),
      );
    } finally {
      if (mounted) setState(() => _isFetchingReworkCategory = false);
    }
  }

  void _mapExistingDyeingRework() {
    final data = widget.data;
    if (data['rework'] != true) return;
    final categories = List<Map<String, dynamic>>.from(
      data['rework_categories'] ?? [],
    );
    final categoryTypes = categories
        .map((category) => category['type']?.toString())
        .whereType<String>()
        .toList();
    final responseCategory = data['rework_category']?.toString();
    final parentCategory =
        responseCategory != null && responseCategory.isNotEmpty
            ? responseCategory
            : _findReworkCategoryFromResponseTypes(categoryTypes);
    final parentIsType =
        parentCategory != null && categoryTypes.contains(parentCategory);
    final existingTypes = parentIsType ? <String>[] : categoryTypes;
    final methods = categories
        .expand((category) => List<dynamic>.from(category['methods'] ?? []))
        .map((method) =>
            method is Map ? method['value']?.toString() : method.toString())
        .whereType<String>()
        .toList();

    widget.form['rework'] = true;
    widget.form['rework_type'] = existingTypes.isNotEmpty
        ? existingTypes
        : List<String>.from(data['rework_type'] ?? []);
    widget.form['rework_method'] = methods.isNotEmpty
        ? methods
        : List<String>.from(data['rework_method'] ?? []);
    widget.form['rework_category'] = parentCategory ??
        (_findParentReworkCategory(widget.form['rework_type']) ??
            (categories.isNotEmpty ? 'perbaikan' : null));

    if (widget.form['rework_category'] != 'perbaikan') {
      widget.form['rework_type'] = <String>[];
      widget.form['rework_method'] = <String>[];
    }
    widget.handleChangeInput?.call('rework', true);
    widget.handleChangeInput?.call('rework_type', widget.form['rework_type']);
    widget.handleChangeInput
        ?.call('rework_method', widget.form['rework_method']);
    widget.handleChangeInput?.call(
      'rework_category',
      widget.form['rework_category'],
    );
  }

  String? _findReworkCategoryFromResponseTypes(List<String> types) {
    if (types.isEmpty) return null;
    for (final option in _reworkCategoryOptions) {
      if (option is Map && types.contains(option['value']?.toString())) {
        return option['value']?.toString();
      }
    }
    if (types.contains('toping')) return 'toping';
    if (types.contains('perbaikan')) return 'perbaikan';
    return null;
  }

  String? _findParentReworkCategory(List<dynamic> types) {
    for (final raw in _reworkCategoryOptions) {
      if (raw is! Map) continue;
      final children = List<Map<String, dynamic>>.from(raw['children'] ?? []);
      if (children.any((child) => types.contains(child['value']?.toString()))) {
        return raw['value']?.toString();
      }
    }
    return null;
  }

  void _toggleDyeingReworkValue({
    required String fieldName,
    required String value,
    required bool checked,
  }) {
    final values = List<String>.from(
      widget.form?[fieldName] ?? [],
    );

    if (checked) {
      if (!values.contains(value)) {
        values.add(value);
      }
    } else {
      values.remove(value);
    }

    widget.form?[fieldName] = values;

    // Paksa parent/detail ikut mengetahui perubahan.
    widget.handleChangeInput?.call(
      fieldName,
      values,
    );
  }

  Map<String, dynamic>? get _selectedDyeingReworkCategory {
    final categoryValue = widget.form?['rework_category']?.toString();

    if (categoryValue == null || categoryValue.isEmpty) {
      return null;
    }

    final options = List<Map<String, dynamic>>.from(
      _reworkCategoryOptions,
    );

    for (final option in options) {
      if (option['value']?.toString() == categoryValue) {
        return option;
      }
    }

    return null;
  }

  String _getReworkCategoryLabel(
    String? categoryValue,
  ) {
    if (categoryValue == null || categoryValue.isEmpty) {
      return '';
    }

    final option = _selectedDyeingReworkCategory;

    if (option != null) {
      return option['label']?.toString() ?? '';
    }

    return categoryValue
        .replaceAll('_', ' ')
        .split(' ')
        .map(
          (word) => word.isEmpty
              ? word
              : '${word[0].toUpperCase()}${word.substring(1)}',
        )
        .join(' ');
  }

  List<Map<String, dynamic>> _getDyeingReworkTypeOptions() {
    final result = <Map<String, dynamic>>[];
    final categoryValue = widget.form?['rework_category']?.toString();

    if (categoryValue != 'perbaikan') {
      return result;
    }

    // 1. Ambil existing data dari response
    final existingCategories = List<Map<String, dynamic>>.from(
      widget.data['rework_categories'] ?? [],
    );

    for (final item in existingCategories) {
      final value = item['type']?.toString();

      if (value == null || value.isEmpty || _isReworkCategoryValue(value)) {
        continue;
      }

      result.add({
        'value': value,
        'label': item['label']?.toString() ?? value,
      });
    }

    // 2. Ambil option dari master berdasarkan category
    final category = _selectedDyeingReworkCategory;

    final children = List<Map<String, dynamic>>.from(
      category?['children'] ?? [],
    );

    // 3. Merge option master
    for (final item in children) {
      final value = item['value']?.toString();

      if (value == null || value.isEmpty) {
        continue;
      }

      final exists = result.any(
        (e) => e['value']?.toString() == value,
      );

      if (!exists) {
        result.add(item);
      }
    }

    return result;
  }

  List<Map<String, dynamic>> _getDyeingReworkMethodOptions() {
    final result = <Map<String, dynamic>>[];

    final category = _selectedDyeingReworkCategory;

    final children = List<Map<String, dynamic>>.from(
      category?['children'] ?? [],
    );

    final methodOptions = _methodOptions(children);

    for (final method in methodOptions) {
      final value = method['value']?.toString();

      if (value == null || value.isEmpty) {
        continue;
      }

      result.add(method);
    }

    final categories = List<Map<String, dynamic>>.from(
      widget.data?['rework_categories'] ?? [],
    );

    final existing = categories.firstWhere(
      (item) => item['type']?.toString() == 'perbaikan_warna',
      orElse: () => <String, dynamic>{},
    );

    final methods = List<Map<String, dynamic>>.from(
      existing['methods'] ?? [],
    );

    for (final method in methods) {
      final value = method['value']?.toString();

      if (value == null || value.isEmpty) {
        continue;
      }

      final exists = result.any(
        (item) => item['value']?.toString() == value,
      );

      if (!exists) {
        result.add(method);
      }
    }

    return result;
  }

  List<Map<String, dynamic>> _methodOptions(
    List<Map<String, dynamic>> typeOptions,
  ) {
    for (final option in typeOptions) {
      if (option['value']?.toString() == 'perbaikan_warna') {
        return List<Map<String, dynamic>>.from(
          option['children'] ?? [],
        );
      }
    }

    return [];
  }

  bool _isReworkCategoryValue(String value) {
    final options = List<Map<String, dynamic>>.from(
      _reworkCategoryOptions,
    );

    if (options.any((option) => option['value']?.toString() == value)) {
      return true;
    }

    return value == 'toping' || value == 'perbaikan';
  }

  @override
  Widget build(BuildContext context) {
    final categoryValue = widget.form?['rework_category']?.toString();

    final category = _selectedDyeingReworkCategory;

    final categoryLabel = category?['label']?.toString() ??
        _getReworkCategoryLabel(categoryValue);

    final typeOptions = _getDyeingReworkTypeOptions();

    final selectedTypes = List<String>.from(
      widget.form['rework_type'] ?? [],
    );

    final isPerbaikan = categoryValue == 'perbaikan';

    return TemplateCard(
      title: 'Rework',
      icon: Icons.build_circle_outlined,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: SelectForm(
              label: 'Kategori Rework',
              onTap: () {
                _selectReworkCategory();
              },
              selectedLabel: categoryLabel,
              selectedValue: categoryValue ?? '',
              required: true,
            ),
          ),
          if (isPerbaikan) ...[
            const SizedBox(height: 16),
            Expanded(
              flex: 2,
              child: GroupForm(
                label: 'Jenis Perbaikan',
                req: true,
                formControl: Container(
                  width: double.infinity,
                  padding: CustomTheme().padding('card'),
                  decoration: CustomTheme().inputStaticDecorationRequired(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...typeOptions.map((type) {
                        final typeValue = type['value']?.toString() ?? '';

                        final typeLabel = type['label']?.toString() ?? '';

                        final isSelected = selectedTypes.contains(typeValue);

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CheckboxListTile(
                              contentPadding: EdgeInsets.zero,
                              dense: true,
                              controlAffinity: ListTileControlAffinity.leading,
                              title: Text(typeLabel),
                              value: isSelected,
                              onChanged: (checked) {
                                setState(() {
                                  _toggleDyeingReworkValue(
                                    fieldName: 'rework_type',
                                    value: typeValue,
                                    checked: checked == true,
                                  );

                                  if (typeValue == 'perbaikan_warna' &&
                                      checked != true) {
                                    widget.form['rework_method'] = [];
                                    widget.handleChangeInput?.call(
                                      'rework_method',
                                      [],
                                    );
                                  }
                                });
                              },
                            ),
                            if (isSelected)
                              _buildReworkMethodsFromExisting(typeValue),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ].separatedBy(CustomTheme().hGap('xl')),
      ),
    );
  }

  Widget _buildReworkMethodsFromExisting(
    String typeValue,
  ) {
    if (typeValue != 'perbaikan_warna') {
      return const SizedBox.shrink();
    }

    final methodOptions = _getDyeingReworkMethodOptions();

    if (methodOptions.isEmpty) {
      return const SizedBox.shrink();
    }

    final selectedMethods = List<String>.from(
      widget.form?['rework_method'] ?? [],
    );

    return Padding(
      padding: const EdgeInsets.only(left: 40),
      child: _buildDyeingReworkMethodOptions(
        methodOptions,
        selectedMethods,
      ),
    );
  }

  Widget _buildDyeingReworkMethodOptions(
    List<Map<String, dynamic>> methodOptions,
    List<String> selectedMethods,
  ) {
    return Container(
      padding: const EdgeInsets.only(left: 16),
      decoration: BoxDecoration(
        border: Border(
          left: BorderSide(
            color: Colors.grey.shade300,
            width: 2,
          ),
        ),
      ),
      child: GroupForm(
        label: 'Metode Perbaikan',
        req: true,
        formControl: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: methodOptions.map((method) {
            final methodValue = method['value']?.toString() ?? '';

            final methodLabel = method['label']?.toString() ?? '';

            return CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              controlAffinity: ListTileControlAffinity.leading,
              title: Text(methodLabel),
              value: selectedMethods.contains(methodValue),
              onChanged: (checked) {
                setState(() {
                  _toggleDyeingReworkValue(
                    fieldName: 'rework_method',
                    value: methodValue,
                    checked: checked == true,
                  );
                });
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  void _selectReworkCategory() {
    final options = List<dynamic>.from(_reworkCategoryOptions);
    if (_isFetchingReworkCategory) return;
    if (options.isEmpty) {
      showAlertDialog(
        context: context,
        title: 'Kategori Rework Tidak Tersedia',
        message: 'Saat ini tidak ada kategori rework yang tersedia.',
      );
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: true,
      useSafeArea: true,
      builder: (dialogContext) => SelectDialog(
        label: 'Kategori Rework',
        options: options,
        selected: widget.form['rework_category']?.toString() ?? '',
        handleChangeValue: (selected) {
          setState(() {
            widget.form['rework_category'] = selected['value']?.toString();
            widget.form['rework_type'] = [];
            widget.form['rework_method'] = [];
          });
          widget.handleChangeInput?.call(
            'rework_category',
            widget.form['rework_category'],
          );
          widget.handleChangeInput?.call('rework_type', <String>[]);
          widget.handleChangeInput?.call('rework_method', <String>[]);
        },
      ),
    );
  }
}
