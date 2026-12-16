import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class SortingResultListFilter extends StatefulWidget {
  final DateTime startDate;
  final DateTime endDate;
  final String sort;

  const SortingResultListFilter({
    super.key,
    required this.startDate,
    required this.endDate,
    required this.sort,
  });

  @override
  State<SortingResultListFilter> createState() =>
      _SortingResultListFilterState();
}

class _SortingResultListFilterState extends State<SortingResultListFilter> {
  late DateTime _startDate;
  late DateTime _endDate;
  late String _sort;

  @override
  void initState() {
    super.initState();
    _startDate = widget.startDate;
    _endDate = widget.endDate;
    _sort = widget.sort;
  }

  Future<void> _selectDateRange() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final earliest = DateTime(2020);
    final start = DateUtils.dateOnly(_startDate);
    final end = DateUtils.dateOnly(_endDate);
    final validStart = start.isBefore(earliest)
        ? earliest
        : start.isAfter(today)
            ? today
            : start;
    final boundedEnd = end.isAfter(today) ? today : end;
    final validEnd = boundedEnd.isBefore(validStart) ? validStart : boundedEnd;
    final picked = await showDateRangePicker(
      context: context,
      firstDate: earliest,
      lastDate: today,
      initialDateRange: DateTimeRange(start: validStart, end: validEnd),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _startDate = picked.start;
      _endDate = picked.end;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Filter Hasil Sortir',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text('Periode Tanggal',
                style: TextStyle(fontWeight: FontWeight.w500)),
            const SizedBox(height: 8),
            InkWell(
              onTap: _selectDateRange,
              borderRadius: BorderRadius.circular(10),
              child: Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.date_range_outlined, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Tanggal',
                              style:
                                  TextStyle(fontSize: 12, color: Colors.grey)),
                          const SizedBox(height: 4),
                          Text(
                            '${DateFormat('dd MMM yyyy').format(_startDate)} - ${DateFormat('dd MMM yyyy').format(_endDate)}',
                            style: const TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.keyboard_arrow_down),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Urutkan Berdasarkan',
                style: TextStyle(fontWeight: FontWeight.w500)),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  RadioListTile<String>(
                    value: 'wo_date',
                    groupValue: _sort,
                    title: const Text('Tanggal WO'),
                    subtitle: const Text('Urutan default'),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                    onChanged: (value) {
                      if (value != null) setState(() => _sort = value);
                    },
                  ),
                  const Divider(height: 1),
                  RadioListTile<String>(
                    value: 'diff_qty_abs',
                    groupValue: _sort,
                    title: const Text('Minus Qty Terbanyak'),
                    subtitle:
                        const Text('Selisih qty terbesar terlebih dahulu'),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                    onChanged: (value) {
                      if (value != null) setState(() => _sort = value);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context, {
                  'start': _startDate,
                  'end': _endDate,
                  'sort': _sort,
                }),
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text('Terapkan'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
