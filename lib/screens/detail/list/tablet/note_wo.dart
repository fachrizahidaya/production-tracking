import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_html.dart';

class NoteWo extends StatelessWidget {
  final data;
  const NoteWo({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    return data['work_orders']['notes'] != null
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  htmlToPlainText(data['work_orders']['notes']),
                  style: TextStyle(
                    fontSize: CustomTheme().fontSize('lg'),
                  ),
                ),
              ),
            ],
          )
        : NoData();
  }
}
