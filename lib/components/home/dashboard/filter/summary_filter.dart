import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/form/group_form.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class SummaryFilter<T> extends StatefulWidget {
  final dariTanggal;
  final sampaiTanggal;
  final onHandleFilter;
  final params;

  const SummaryFilter(
      {super.key,
      this.dariTanggal,
      this.sampaiTanggal,
      this.onHandleFilter,
      this.params});

  @override
  State<SummaryFilter<T>> createState() => _SummaryFilterState<T>();
}

class _SummaryFilterState<T> extends State<SummaryFilter<T>> {
  TextEditingController dariTanggalInput = TextEditingController();
  TextEditingController sampaiTanggalInput = TextEditingController();

  @override
  void initState() {
    super.initState();

    dariTanggalInput.text = widget.dariTanggal;
    sampaiTanggalInput.text = widget.sampaiTanggal;
  }

  @override
  void didUpdateWidget(covariant oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.dariTanggal != dariTanggalInput.text) {
      dariTanggalInput.text = widget.dariTanggal;
    }
    if (widget.sampaiTanggal != sampaiTanggalInput.text) {
      sampaiTanggalInput.text = widget.sampaiTanggal;
    }
  }

  @override
  void dispose() {
    dariTanggalInput.dispose();
    sampaiTanggalInput.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final firstDayTwoMonthsAgo = DateTime(now.year, now.month - 2, 1);

    setState(() {
      dariTanggalInput.text = widget.params['start_date'] ?? '';
      sampaiTanggalInput.text = widget.params['end_date'] ?? '';
    });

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
              'Filter Proses Produksi',
              style: TextStyle(
                  height: 1,
                  fontSize: CustomTheme().fontSize('xl'),
                  fontWeight: CustomTheme().fontWeight('bold')),
            ),
          ),
          Divider(),
          Container(
            padding: CustomTheme().padding('card-detail'),
            child: Row(
              children: [
                Expanded(
                  child: GroupForm(
                    label: 'Dari Tanggal',
                    formControl: TextFormField(
                      controller: dariTanggalInput,
                      readOnly: true,
                      decoration: CustomTheme().inputDateDecoration(
                          hintTextString: 'Pilih tanggal',
                          hasValue: dariTanggalInput.text.isNotEmpty,
                          onPressClear: () {
                            setState(() {
                              widget.onHandleFilter(
                                  'start_date',
                                  DateFormat('yyyy-MM-dd')
                                      .format(firstDayTwoMonthsAgo));
                            });
                          },
                          withReset: true),
                      onTap: () async {
                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2020),
                          lastDate: DateTime(2101),
                        );

                        if (pickedDate != null) {
                          setState(() {
                            String formatted =
                                DateFormat('yyyy-MM-dd').format(pickedDate);
                            dariTanggalInput.text = formatted;
                            widget.onHandleFilter('start_date', formatted);
                          });
                        }
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: GroupForm(
                    label: 'Sampai Tanggal',
                    formControl: TextFormField(
                      controller: sampaiTanggalInput,
                      readOnly: true,
                      decoration: CustomTheme().inputDateDecoration(
                          hintTextString: 'Pilih tanggal',
                          hasValue: sampaiTanggalInput.text.isNotEmpty,
                          onPressClear: () {
                            setState(() {
                              widget.onHandleFilter('end_date',
                                  DateFormat('yyyy-MM-dd').format(now));
                            });
                          },
                          withReset: true),
                      onTap: () async {
                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2020),
                          lastDate: DateTime(2101),
                        );

                        if (pickedDate != null) {
                          setState(() {
                            String formatted =
                                DateFormat('yyyy-MM-dd').format(pickedDate);
                            sampaiTanggalInput.text = formatted;
                            widget.onHandleFilter('end_date', formatted);
                          });
                        }
                      },
                    ),
                  ),
                ),
              ].separatedBy(CustomTheme().hGap('xl')),
            ),
          ),
        ].separatedBy(CustomTheme().vGap('xl')),
      ),
    );
  }
}
