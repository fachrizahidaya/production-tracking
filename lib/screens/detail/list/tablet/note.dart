import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_html.dart';

class Note extends StatelessWidget {
  final data;
  const Note({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: data['notes'] != null
              ? Text(
                  htmlToPlainText(data['notes']),
                  style: TextStyle(
                    fontSize: CustomTheme().fontSize('lg'),
                  ),
                )
              : NoData(),
        ),
      ],
    );
  }
}
