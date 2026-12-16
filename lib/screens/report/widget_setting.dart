import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';

class WidgetSetting extends StatefulWidget {
  final Map<String, String> widgets;
  final Map<String, bool> reportWidgets;
  final void Function(String key, bool value) onChanged;

  const WidgetSetting({
    super.key,
    required this.widgets,
    required this.reportWidgets,
    required this.onChanged,
  });

  @override
  State<WidgetSetting> createState() => _WidgetSettingState();
}

class _WidgetSettingState extends State<WidgetSetting> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Widget Laporan',
                  style: TextStyle(
                    fontSize: CustomTheme().fontSize('lg'),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              ...widget.widgets.entries.map((entry) {
                return SwitchListTile(
                  title: Text(entry.value),
                  value: widget.reportWidgets[entry.key] ?? true,
                  onChanged: (value) {
                    widget.onChanged(entry.key, value);
                    setState(() {});
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
