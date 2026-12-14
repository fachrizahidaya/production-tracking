import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class Time extends StatelessWidget {
  final icon;
  final label;
  final value;
  final color;
  final isTablet;

  const Time(
      {super.key,
      this.color,
      this.icon,
      this.isTablet,
      this.label,
      this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              icon,
              size: isTablet ? 16 : 14,
              color: color,
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: CustomTheme().fontSize('sm'),
                color: Colors.grey[600],
              ),
            ),
          ].separatedBy(CustomTheme().hGap('md')),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: CustomTheme().fontSize('md'),
            fontWeight: CustomTheme().fontWeight('bold'),
            color: Colors.grey[800],
          ),
        ),
      ].separatedBy(CustomTheme().vGap('sm')),
    );
  }
}
