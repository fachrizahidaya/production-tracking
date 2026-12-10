import 'dart:async';

import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/button/cancel_button.dart';
import 'package:textile_tracking/components/master/button/form_button.dart';
import 'package:textile_tracking/components/master/filter/filter_select_form.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class ProcessFilter<T> extends StatefulWidget {
  final onHandleFilter;
  final params;
  final void Function(String startDate, String endDate)? onDateRangeSelected;

  const ProcessFilter({
    super.key,
    this.onHandleFilter,
    this.params,
    this.onDateRangeSelected,
  });

  @override
  State<ProcessFilter<T>> createState() => _ProcessFilterState<T>();
}

class _ProcessFilterState<T> extends State<ProcessFilter<T>> {
  final TextEditingController _controller = TextEditingController();

  List<dynamic> statusOption = [
    {'label': 'Menunggu Diproses', 'value': 'Menunggu Diproses'},
    {'label': 'Diproses', 'value': 'Diproses'},
    {'label': 'Selesai', 'value': 'Selesai'},
  ];

  List<Map<String, dynamic>> selectedStatuses = [];
  String _startDate = '';
  String _endDate = '';

  @override
  void initState() {
    super.initState();

    _startDate = widget.params?['start_date']?.toString() ?? '';
    _endDate = widget.params?['end_date']?.toString() ?? '';

    if (widget.params['status'] != null) {
      final activeStatuses = widget.params['status'].split(',');
      selectedStatuses = statusOption
          .where((s) => activeStatuses.contains(s['value']))
          .map((s) => Map<String, dynamic>.from(s))
          .toList();
    }
  }

  DateTime? _parseDate(dynamic date) {
    if (date == null || date.toString().isEmpty) return null;
    if (date is DateTime) return date;
    return DateTime.tryParse(date.toString());
  }

  String _toApiDate(DateTime date) {
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
  }

  String _formatDate(dynamic date) {
    final parsedDate = _parseDate(date);
    if (parsedDate == null) return '-';

    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];

    return '${parsedDate.day} ${months[parsedDate.month - 1]} ${parsedDate.year}';
  }

  String get _dateRangeText =>
      '${_formatDate(_startDate)} - ${_formatDate(_endDate)}';

  Future<void> _selectDateRange() async {
    final now = DateTime.now();
    final start =
        _parseDate(_startDate) ?? DateTime(now.year, now.month - 2, 1);
    final end = _parseDate(_endDate) ?? now;

    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(2101),
      initialDateRange: DateTimeRange(start: start, end: end),
    );

    if (picked == null) return;

    final startDate = _toApiDate(picked.start);
    final endDate = _toApiDate(picked.end);

    setState(() {
      _startDate = startDate;
      _endDate = endDate;
    });

    widget.onDateRangeSelected?.call(startDate, endDate);
  }

  @override
  void didUpdateWidget(covariant oldWidget) {
    super.didUpdateWidget(oldWidget);

    final startDate = widget.params?['start_date']?.toString() ?? '';
    final endDate = widget.params?['end_date']?.toString() ?? '';
    final status = widget.params?['status']?.toString() ?? '';

    if (startDate != _startDate || endDate != _endDate) {
      _startDate = startDate;
      _endDate = endDate;
    }

    selectedStatuses = status.isEmpty
        ? []
        : statusOption
            .where((option) => status.split(',').contains(option['value']))
            .map((option) => Map<String, dynamic>.from(option))
            .toList();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(0, 16.0, 0, 64.0),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: CustomTheme().padding('card-detail'),
            child: Text(
              'Filter Work Order',
              style: TextStyle(
                  height: 1,
                  fontSize: CustomTheme().fontSize('xl'),
                  fontWeight: CustomTheme().fontWeight('bold')),
            ),
          ),
          Divider(),
          if (widget.onDateRangeSelected != null)
            Container(
              padding: CustomTheme().padding('card-detail'),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tanggal',
                    style: TextStyle(
                      fontSize: CustomTheme().fontSize('md'),
                      fontWeight: CustomTheme().fontWeight('semibold'),
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: _selectDateRange,
                    child: Container(
                      width: double.infinity,
                      decoration: CustomTheme().cardTheme(),
                      padding: const EdgeInsets.all(12),
                      child: Text(_dateRangeText),
                    ),
                  ),
                ],
              ),
            ),
          Container(
            padding: CustomTheme().padding('card-detail'),
            child: FilterSelectForm(
              label: "Status",
              onTap: () async {
                final result = await showDialog<List<Map<String, dynamic>>>(
                  context: context,
                  builder: (_) {
                    List<dynamic> filteredList = List.from(statusOption);
                    Timer? debounce;

                    return Dialog(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Container(
                        width: MediaQuery.of(context).size.width * 0.5,
                        height: MediaQuery.of(context).size.height * 0.5,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: StatefulBuilder(
                          builder: (context, setState) {
                            void runSearch(String value) {
                              if (debounce?.isActive ?? false) {
                                debounce!.cancel();
                              }

                              debounce = Timer(Duration(milliseconds: 300), () {
                                setState(() {
                                  if (value.isEmpty) {
                                    filteredList = List.from(statusOption);
                                  } else {
                                    filteredList = statusOption
                                        .where((e) => e['label']
                                            .toString()
                                            .toLowerCase()
                                            .contains(value.toLowerCase()))
                                        .toList();
                                  }
                                });
                              });
                            }

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Padding(
                                  padding: EdgeInsets.fromLTRB(
                                      24.0, 16.0, 24.0, 8.0),
                                  child: Text(
                                    "Pilih Status",
                                    style: TextStyle(
                                      height: 1,
                                      fontSize: CustomTheme().fontSize('xl'),
                                      fontWeight:
                                          CustomTheme().fontWeight('semibold'),
                                    ),
                                  ),
                                ),
                                Divider(),
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 8),
                                  child: TextField(
                                    decoration: InputDecoration(
                                      hintText: 'Cari',
                                      prefixIcon: Icon(Icons.search),
                                      suffixIcon: _controller.text.isNotEmpty
                                          ? IconButton(
                                              onPressed: () {
                                                _controller.clear();
                                                runSearch('');
                                                setState(() {});
                                              },
                                              icon: Icon(Icons.close))
                                          : null,
                                      border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          borderSide: BorderSide.none),
                                    ),
                                    onChanged: runSearch,
                                  ),
                                ),
                                Divider(),
                                Expanded(
                                  child: Scrollbar(
                                    child: ListView.separated(
                                      itemCount: filteredList.length,
                                      itemBuilder: (context, index) {
                                        final item = filteredList[index];

                                        final status = statusOption[index];
                                        final isSelected = selectedStatuses.any(
                                            (s) => s['value'] == item['value']);

                                        return CheckboxListTile(
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 24),
                                          value: isSelected,
                                          title: Text(
                                            status['label'],
                                          ),
                                          activeColor: Colors.green,
                                          onChanged: (checked) {
                                            setState(() {
                                              if (checked == true) {
                                                selectedStatuses.add(status);
                                              } else {
                                                selectedStatuses.remove(status);
                                              }
                                            });
                                          },
                                        );
                                      },
                                      separatorBuilder: (context, index) =>
                                          Divider(),
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 16, horizontal: 24),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.only(
                                        bottomLeft: Radius.circular(12),
                                        bottomRight: Radius.circular(12)),
                                    border: Border(
                                      top: BorderSide(
                                          color: Colors.grey.shade200),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: SizedBox(
                                          height: 56,
                                          child: CancelButton(
                                            label: 'Reset',
                                            onPressed: () {
                                              setState(() {
                                                selectedStatuses.clear();
                                                filteredList =
                                                    List.from(statusOption);
                                              });
                                            },
                                            fontSize:
                                                CustomTheme().fontSize('xl'),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: SizedBox(
                                          height: 56,
                                          child: FormButton(
                                            label: 'Terapkan',
                                            onPressed: () {
                                              Navigator.pop(
                                                  context, selectedStatuses);
                                            },
                                            fontSize:
                                                CustomTheme().fontSize('xl'),
                                          ),
                                        ),
                                      ),
                                    ].separatedBy(CustomTheme().hGap('lg')),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    );
                  },
                );

                if (result != null) {
                  setState(() {
                    selectedStatuses = result;
                  });
                  widget.onHandleFilter(
                      "status", result.map((e) => e['value']).join(","));
                }
              },
              selectedItems: selectedStatuses,
              required: false,
              onRemoveItem: (item) {
                setState(() {
                  selectedStatuses.remove(item);
                });
                widget.onHandleFilter("status",
                    selectedStatuses.map((e) => e['value']).join(","));
              },
              onClearAll: () {
                setState(() {
                  selectedStatuses.clear();
                });
                widget.onHandleFilter("status", "");
              },
              onSelectionChanged: (selected) {
                widget.onHandleFilter(
                    "status", selected.map((e) => e['value']).join(","));
              },
            ),
          )
        ].separatedBy(CustomTheme().vGap('xl')),
      ),
    );
  }
}
