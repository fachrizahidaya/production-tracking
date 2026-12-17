import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';

class DashboardWidget extends StatefulWidget {
  final List<Map<String, dynamic>> dashboardWidgetOptions;
  final Map<String, bool> dashboardWidgets;
  final Future<void> Function(String widgetValue, bool isVisible)
      updateDashboardWidget;

  const DashboardWidget({
    super.key,
    required this.dashboardWidgetOptions,
    required this.dashboardWidgets,
    required this.updateDashboardWidget,
  });

  @override
  State<DashboardWidget> createState() => _DashboardWidgetState();
}

class _DashboardWidgetState extends State<DashboardWidget> {
  bool _isUpdating = false;

  Future<void> _updateWidget(String value, bool isVisible) async {
    final previousValue = widget.dashboardWidgets[value] ?? false;
    setState(() {
      widget.dashboardWidgets[value] = isVisible;
      _isUpdating = true;
    });

    try {
      await widget.updateDashboardWidget(value, isVisible);
    } catch (error) {
      if (!mounted) return;
      setState(() => widget.dashboardWidgets[value] = previousValue);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString())),
      );
    } finally {
      if (mounted) setState(() => _isUpdating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Widget Dashboard',
                style: TextStyle(
                  fontSize: CustomTheme().fontSize('lg'),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 8),
            ...widget.dashboardWidgetOptions.map((option) {
              final value = option['value']?.toString() ?? '';
              return SwitchListTile(
                title: Text(option['label']?.toString() ?? ''),
                value: widget.dashboardWidgets[value] ?? false,
                onChanged: _isUpdating
                    ? null
                    : (isVisible) => _updateWidget(value, isVisible),
              );
            }),
          ],
        ),
      ),
    );
  }
}
