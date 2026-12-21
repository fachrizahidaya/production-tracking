import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/result/show_image_dialog.dart';
import 'package:textile_tracking/helpers/util/format_bytes.dart';
import 'package:textile_tracking/screens/pdf/pdf_viewer_screen.dart';
import 'package:url_launcher/url_launcher.dart';

class AttachmentList extends StatefulWidget {
  final data;
  const AttachmentList({super.key, this.data});

  @override
  State<AttachmentList> createState() => _AttachmentListState();
}

class _AttachmentListState extends State<AttachmentList> {
  List<Map<String, dynamic>> _listValue(dynamic value) {
    if (value is List) {
      return value
          .whereType<Map>()
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
    }

    return <Map<String, dynamic>>[];
  }

  @override
  Widget build(BuildContext context) {
    final attachments = _listValue(widget.data['attachments']);
    if (attachments.isEmpty) return NoData();

    final baseUrl = dotenv.env['IMAGE_URL_DEV'] ?? '';

    return Wrap(
      spacing: 16,
      runSpacing: 8,
      children: attachments.map((item) {
        final isNew = item.containsKey('path');
        final filePath = (isNew ? item['path'] : item['file_path'])?.toString();
        final fileName = isNew
            ? item['name']?.toString() ?? ''
            : item['file_name']?.toString() ?? filePath?.split('/').last ?? '';
        final extension = fileName.split('.').last.toLowerCase();
        final isPdf = extension == 'pdf';
        final isImage =
            ['png', 'jpg', 'jpeg', 'gif', 'webp'].contains(extension);
        final remotePath = filePath == null ||
                filePath.startsWith('http://') ||
                filePath.startsWith('https://')
            ? filePath
            : '$baseUrl$filePath';

        var fileSizeText = 'Unknown size';
        if (isNew && filePath != null) {
          final file = File(filePath);
          if (file.existsSync()) {
            fileSizeText = formatBytes(file.lengthSync());
          }
        } else {
          final fileSize = int.tryParse(item['file_size']?.toString() ?? '');
          if (fileSize != null) {
            fileSizeText = formatBytes(fileSize);
          }
        }

        Widget preview;
        if (isImage && isNew && filePath != null) {
          preview = Image.file(File(filePath), fit: BoxFit.cover);
        } else if (isImage && remotePath != null) {
          preview = Image.network(
            remotePath,
            fit: BoxFit.cover,
            errorBuilder: (context, _, __) =>
                const Icon(Icons.broken_image, size: 40),
          );
        } else {
          preview = Icon(
            Icons.description_outlined,
            size: 40,
            color: Colors.grey.shade700,
          );
        }

        return GestureDetector(
          onTap: filePath == null
              ? null
              : () async {
                  if (isImage) {
                    showImageDialog(
                      context: context,
                      isNew: isNew,
                      filePath: isNew ? filePath : remotePath!,
                    );
                    return;
                  }

                  if (isPdf) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PdfViewerScreen(
                          url: remotePath!,
                          fileName: fileName,
                        ),
                      ),
                    );
                    return;
                  }

                  await launchUrl(
                    Uri.parse(remotePath!),
                    mode: LaunchMode.externalApplication,
                  );
                },
          child: Container(
            width: 320,
            padding: CustomTheme().padding('card'),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: Colors.grey.shade100,
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: preview,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        fileName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        fileSizeText,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
