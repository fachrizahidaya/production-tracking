import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/card/custom_badge.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class Header extends StatelessWidget {
  final data;
  final isTablet;

  const Header({super.key, this.data, this.isTablet});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: CustomTheme().padding('card'),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            CustomTheme().buttonColor('primary'),
            CustomTheme().buttonColor('primary').withValues(alpha: 0.85),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: CustomTheme().buttonColor('primary').withValues(alpha: 0.3),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  data['spk_no']?.toString() ?? '-',
                  style: TextStyle(
                    fontSize: CustomTheme().fontSize(isTablet ? '2xl' : 'xl'),
                    fontWeight: CustomTheme().fontWeight('bold'),
                    color: Colors.white,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              CustomBadge(
                title: data['status']?.toString() ?? '-',
                withStatus: true,
                status: data['status']?.toString() ?? '-',
              ),
            ].separatedBy(CustomTheme().hGap('xl')),
          ),
          _buildQuickInfo(),
        ].separatedBy(CustomTheme().vGap('xl')),
      ),
    );
  }

  Widget _buildQuickInfo() {
    final items = [
      _QuickInfoData(
        icon: Icons.calendar_month_outlined,
        label: 'Tanggal SPK',
        value: _formatDate(data['spk_date']),
      ),
      _QuickInfoData(
        icon: Icons.business_outlined,
        label: 'Pelanggan',
        value: data['customer']?['name']?.toString() ?? '-',
      ),
      _QuickInfoData(
        icon: Icons.person_outlined,
        label: 'Dibuat Oleh',
        value: data['user']?['name']?.toString() ?? '-',
      ),
    ];

    return Container(
      padding: CustomTheme().padding(isTablet ? 'content' : 'card'),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: isTablet
          ? Row(children: _buildInfoRow(items))
          : Column(
              children: items
                  .map((item) => _QuickInfoItem(item: item, isTablet: false))
                  .toList()
                  .separatedBy(CustomTheme().vGap('lg')),
            ),
    );
  }

  List<Widget> _buildInfoRow(List<_QuickInfoData> items) {
    final widgets = <Widget>[];

    for (var i = 0; i < items.length; i++) {
      widgets.add(
        Expanded(
          child: _QuickInfoItem(item: items[i], isTablet: true),
        ),
      );

      if (i != items.length - 1) {
        widgets.add(_buildVerticalDivider());
      }
    }

    return widgets;
  }

  Widget _buildVerticalDivider() {
    return Container(
      width: 1,
      height: 40,
      margin: EdgeInsets.symmetric(horizontal: 8),
      color: Colors.white.withValues(alpha: 0.2),
    );
  }

  String _formatDate(dynamic value) {
    if (value == null || value.toString().isEmpty) return '-';

    try {
      final date = DateTime.parse(value.toString()).toLocal();

      return DateFormat('dd MMM yyyy').format(date);
    } catch (_) {
      return value.toString();
    }
  }
}

class _QuickInfoData {
  final IconData icon;
  final String label;
  final String value;

  const _QuickInfoData({
    required this.icon,
    required this.label,
    required this.value,
  });
}

class _QuickInfoItem extends StatelessWidget {
  final _QuickInfoData item;
  final bool isTablet;

  const _QuickInfoItem({
    required this.item,
    required this.isTablet,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(
          item.icon,
          size: CustomTheme().iconSize(isTablet ? 'xl' : 'lg'),
          color: Colors.white,
        ),
        Text(
          item.label,
          style: TextStyle(
            fontSize: CustomTheme().fontSize('lg'),
            color: Colors.white.withValues(alpha: 0.7),
          ),
          textAlign: TextAlign.center,
        ),
        Text(
          item.value,
          style: TextStyle(
            fontSize: CustomTheme().fontSize('md'),
            fontWeight: CustomTheme().fontWeight('semibold'),
            color: Colors.white,
          ),
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ].separatedBy(CustomTheme().vGap('sm')),
    );
  }
}
