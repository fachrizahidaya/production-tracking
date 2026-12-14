import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class Grade extends StatelessWidget {
  final label;
  final value;
  final color;
  final icon;
  final isTablet;

  const Grade(
      {super.key,
      this.color,
      this.icon,
      this.isTablet,
      this.label,
      this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isTablet ? 150 : 135,
      padding: EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: color.withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: color,
            size: isTablet ? 18 : 16,
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: CustomTheme().fontSize('xs'),
              color: Colors.grey[700],
            ),
          ),
          Text(
            '${formatNumber(value)} PCS',
            style: TextStyle(
              fontSize: CustomTheme().fontSize('md'),
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ].separatedBy(CustomTheme().vGap('sm')),
      ),
    );
  }
}
