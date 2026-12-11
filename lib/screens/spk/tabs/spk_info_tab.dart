import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/components/work-order/tab/attachment_tab.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';
import 'package:textile_tracking/screens/spk/info/info_card.dart';
import 'package:textile_tracking/screens/spk/info/header.dart';

class SpkInfoTab extends StatelessWidget {
  final Map<String, dynamic> data;
  final bool isLoading;

  const SpkInfoTab({
    super.key,
    required this.data,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Center(
        child: CircularProgressIndicator(),
      );
    }

    if (data.isEmpty) {
      return NoData();
    }

    return SingleChildScrollView(
      padding: CustomTheme().padding('content'),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isTablet = constraints.maxWidth > 600;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Header(data: data, isTablet: isTablet),
              InfoCard(
                data: data,
              ),
              AttachmentTab(existingAttachment: data['attachments'] ?? []),
            ].separatedBy(CustomTheme().vGap('2xl')),
          );
        },
      ),
    );
  }
}
