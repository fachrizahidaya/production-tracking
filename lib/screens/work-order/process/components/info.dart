import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class Info extends StatelessWidget {
  final icon;
  final label;
  final value;
  final unit;
  final color;
  final isTablet;

  const Info(
      {super.key,
      this.color,
      this.icon,
      this.isTablet,
      this.label,
      this.unit,
      this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: CustomTheme().padding('process-content'),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: color.withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: CustomTheme().padding('process-content'),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Icon(
                  icon,
                  size: isTablet ? 16 : 14,
                  color: color,
                ),
              ),
              Text(
                label,
                style: TextStyle(
                  fontSize: CustomTheme().fontSize('xs'),
                  color: Colors.grey[600],
                ),
              ),
            ].separatedBy(CustomTheme().hGap('md')),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Flexible(
                child: Text(
                  value,
                  style: TextStyle(
                    fontSize: CustomTheme().fontSize(isTablet ? 'lg' : 'md'),
                    fontWeight: CustomTheme().fontWeight('bold'),
                    color: color,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (unit != null) ...[
                Text(
                  unit,
                  style: TextStyle(
                    fontSize: CustomTheme().fontSize('sm'),
                    color: color.withOpacity(0.7),
                  ),
                ),
              ],
            ].separatedBy(CustomTheme().hGap('sm')),
          ),
        ].separatedBy(CustomTheme().vGap('lg')),
      ),
    );
  }
}
