import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/container/template.dart';
import 'package:textile_tracking/components/master/theme.dart';

class GsmEditForm extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  const GsmEditForm({super.key, required this.label, required this.controller});

  @override
  Widget build(BuildContext context) => TemplateCard(
        title: label,
        icon: Icons.description_outlined,
        child: TextField(
          controller: controller,
          minLines: 6,
          maxLines: 12,
          decoration: CustomTheme().inputDecoration('Masukkan $label'),
        ),
      );
}
