import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/container/template.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_html.dart';

class BeamNoteTab extends StatelessWidget {
  final Map<String, dynamic> data;
  final bool isLoading;
  const BeamNoteTab({
    super.key,
    required this.data,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final notes = _noteItems(data);

    if (notes.isEmpty) {
      return NoData();
    }

    return ListView.separated(
      padding: CustomTheme().padding('content'),
      separatorBuilder: (context, index) => CustomTheme().vGap('2xl'),
      itemCount: notes.length,
      itemBuilder: (context, index) {
        final item = notes[index];
        return TemplateCard(
          title: item['label']?.toString() ?? 'Catatan',
          icon: Icons.note_alt_outlined,
          child: Text(
            htmlToPlainText(item['content']?.toString() ?? '-'),
            style: TextStyle(
              fontSize: CustomTheme().fontSize('lg'),
              color: Colors.grey.shade800,
              height: 1.5,
            ),
          ),
        );
      },
    );
  }

  List<Map<String, dynamic>> _noteItems(Map<String, dynamic> source) {
    final rawNotes = source['notes'];
    if (rawNotes is List) {
      return rawNotes
          .whereType<Map>()
          .map((item) => Map<String, dynamic>.from(item))
          .where((item) => item['content']?.toString().isNotEmpty == true)
          .toList();
    }

    if (rawNotes != null && rawNotes.toString().isNotEmpty) {
      return [
        {
          'label': 'Catatan Order Greige',
          'content': rawNotes.toString(),
        }
      ];
    }

    return [];
  }
}
