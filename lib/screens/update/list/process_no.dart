import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/container/template.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class ProcessNo extends StatelessWidget {
  final data;
  final label;
  const ProcessNo({super.key, this.data, this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: TemplateCard(
              title: 'No. Proses',
              icon: Icons.description_outlined,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      vertical: 16,
                      horizontal: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            data != null
                                ? label == 'Dyeing'
                                    ? '${data['dyeing_no']}'
                                    : label == 'Press'
                                        ? '${data['press_no']}'
                                        : label == 'Tumbler'
                                            ? '${data['tumbler_no']}'
                                            : label == 'Stenter'
                                                ? '${data['stenter_no']}'
                                                : label == 'Long Slitting'
                                                    ? '${data['ls_no']}'
                                                    : label == 'Long Hemming'
                                                        ? '${data['lh_no']}'
                                                        : label ==
                                                                'Cross Cutting'
                                                            ? '${data['cc_no']}'
                                                            : label == 'Sewing'
                                                                ? '${data['sewing_no']}'
                                                                : label ==
                                                                        'Sorting'
                                                                    ? '${data['sorting_no']}'
                                                                    : label ==
                                                                            'Embroidery'
                                                                        ? '${data['emb_no']}'
                                                                        : label ==
                                                                                'Printing'
                                                                            ? '${data['print_no']}'
                                                                            : '${data['packing_no']}'
                                : '-',
                          ),
                        ),
                      ],
                    ),
                  ),
                ].separatedBy(CustomTheme().vGap('lg')),
              )),
        ),
      ].separatedBy(CustomTheme().hGap('xl')),
    );
  }
}
