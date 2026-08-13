// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/card/custom_badge.dart';
import 'package:textile_tracking/components/master/card/custom_card.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_date_safe.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class ItemDyeingPreparationCard extends StatelessWidget {
  final Map<String, dynamic> item;

  const ItemDyeingPreparationCard({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 458d207b (fix: ui order greige detail)
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet = constraints.maxWidth > 600;

        return CustomCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(isTablet),
                  const Divider(),
                ],
              ),
              _buildInformation(isTablet),
            ].separatedBy(CustomTheme().vGap('lg')),
          ),
        );
      },
<<<<<<< HEAD
    );
  }

  Widget _buildHeader(bool isTablet) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
=======
    return CustomCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const Divider(),
          _buildInformation(),
        ].separatedBy(CustomTheme().vGap('lg')),
      ),
=======
>>>>>>> 458d207b (fix: ui order greige detail)
    );
  }

  Widget _buildHeader(bool isTablet) {
    return Row(
<<<<<<< HEAD
>>>>>>> 0c42bb91 (feat: buat persiapan dyeing)
=======
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
>>>>>>> 458d207b (fix: ui order greige detail)
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item['prep_no'] ?? '-',
                style: TextStyle(
<<<<<<< HEAD
<<<<<<< HEAD
                  fontSize: CustomTheme().fontSize(isTablet ? 'lg' : 'md'),
=======
                  fontSize: CustomTheme().fontSize('lg'),
>>>>>>> 0c42bb91 (feat: buat persiapan dyeing)
=======
                  fontSize: CustomTheme().fontSize(isTablet ? 'lg' : 'md'),
>>>>>>> 458d207b (fix: ui order greige detail)
                  fontWeight: CustomTheme().fontWeight('bold'),
                ),
              ),
              Text(
                item['wo_no'] ?? '-',
                style: TextStyle(
                  color: Colors.grey[600],
<<<<<<< HEAD
<<<<<<< HEAD
                  fontSize: CustomTheme().fontSize(isTablet ? 'xl' : 'lg'),
                ),
                overflow: TextOverflow.ellipsis,
=======
                  fontSize: CustomTheme().fontSize('md'),
                ),
>>>>>>> 0c42bb91 (feat: buat persiapan dyeing)
=======
                  fontSize: CustomTheme().fontSize(isTablet ? 'xl' : 'lg'),
                ),
                overflow: TextOverflow.ellipsis,
>>>>>>> 458d207b (fix: ui order greige detail)
              ),
            ].separatedBy(CustomTheme().vGap('sm')),
          ),
        ),
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 458d207b (fix: ui order greige detail)
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (item['status'] != null)
              CustomBadge(
                title: _getStatusLabel(item['status']),
                status: item['status'],
                withStatus: true,
              ),
          ].separatedBy(CustomTheme().hGap('md')),
<<<<<<< HEAD
        ),
      ].separatedBy(CustomTheme().hGap('xl')),
    );
  }

  Widget _buildInformation(bool isTablet) {
    final children = [
      _buildInfoSection(
        isTablet,
        icon: Icons.calendar_today_outlined,
        title: 'Tanggal Persiapan',
        value: formatDateSafe(item['prep_date']),
      ),
      _buildInfoSection(
        isTablet,
        icon: Icons.person_outline,
        title: 'Dibuat Oleh',
        value: _getUserName(item['start_by']),
      ),
    ];

    return Row(
      children: children
          .map(
            (child) => Expanded(
              child: Container(
                padding: CustomTheme().padding('card'),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey[200]!),
                ),
                child: child,
              ),
            ),
          )
          .toList()
          .separatedBy(CustomTheme().hGap('xl')),
    );
  }

  Widget _buildInfoSection(
    bool isTablet, {
    required IconData icon,
    required String title,
    required String value,
  }) {
    return isTablet
        ? Row(
            children: [
              Expanded(
                child: _buildInfoRow(
                  isTablet,
                  icon,
                  title,
                  value,
                ),
              ),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildInfoRow(
                isTablet,
                icon,
                title,
                value,
              ),
            ],
          );
  }

  Widget _buildInfoRow(
    bool isTablet,
=======
        CustomBadge(
          title: item['status'] ?? '-',
          status: item['status'],
          withStatus: true,
=======
>>>>>>> 458d207b (fix: ui order greige detail)
        ),
      ].separatedBy(CustomTheme().hGap('xl')),
    );
  }

  Widget _buildInformation(bool isTablet) {
    final children = [
      _buildInfoSection(
        isTablet,
        icon: Icons.calendar_today_outlined,
        title: 'Tanggal Persiapan',
        value: formatDateSafe(item['prep_date']),
      ),
      _buildInfoSection(
        isTablet,
        icon: Icons.person_outline,
        title: 'Dibuat Oleh',
        value: _getUserName(item['start_by']),
      ),
    ];

    return Row(
      children: children
          .map(
            (child) => Expanded(
              child: Container(
                padding: CustomTheme().padding('card'),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey[200]!),
                ),
                child: child,
              ),
            ),
          )
          .toList()
          .separatedBy(CustomTheme().hGap('xl')),
    );
  }

  Widget _buildInfoSection(
    bool isTablet, {
    required IconData icon,
    required String title,
    required String value,
  }) {
    return isTablet
        ? Row(
            children: [
              Expanded(
                child: _buildInfoRow(
                  isTablet,
                  icon,
                  title,
                  value,
                ),
              ),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildInfoRow(
                isTablet,
                icon,
                title,
                value,
              ),
            ],
          );
  }

  Widget _buildInfoRow(
<<<<<<< HEAD
>>>>>>> 0c42bb91 (feat: buat persiapan dyeing)
=======
    bool isTablet,
>>>>>>> 458d207b (fix: ui order greige detail)
    IconData icon,
    String title,
    String value,
  ) {
    return Row(
<<<<<<< HEAD
<<<<<<< HEAD
      mainAxisSize: MainAxisSize.min,
=======
>>>>>>> 0c42bb91 (feat: buat persiapan dyeing)
=======
      mainAxisSize: MainAxisSize.min,
>>>>>>> 458d207b (fix: ui order greige detail)
      children: [
        Container(
          padding: CustomTheme().padding('process-content'),
          decoration: BoxDecoration(
<<<<<<< HEAD
<<<<<<< HEAD
            color: CustomTheme().buttonColor('primary').withOpacity(0.1),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Icon(
            icon,
            size: isTablet ? 20 : 18,
            color: CustomTheme().buttonColor('primary'),
          ),
        ),
        Flexible(
=======
            color: CustomTheme().buttonColor('primary').withOpacity(.1),
            borderRadius: BorderRadius.circular(6),
=======
            color: CustomTheme().buttonColor('primary').withOpacity(0.1),
            borderRadius: BorderRadius.circular(4),
>>>>>>> 458d207b (fix: ui order greige detail)
          ),
          child: Icon(
            icon,
            size: isTablet ? 20 : 18,
            color: CustomTheme().buttonColor('primary'),
          ),
        ),
<<<<<<< HEAD
        Expanded(
>>>>>>> 0c42bb91 (feat: buat persiapan dyeing)
=======
        Flexible(
>>>>>>> 458d207b (fix: ui order greige detail)
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Colors.grey[600],
<<<<<<< HEAD
<<<<<<< HEAD
                  fontSize: CustomTheme().fontSize(isTablet ? 12 : 10),
                  fontWeight: CustomTheme().fontWeight('semibold'),
=======
                  fontSize: CustomTheme().fontSize('sm'),
>>>>>>> 0c42bb91 (feat: buat persiapan dyeing)
=======
                  fontSize: CustomTheme().fontSize(isTablet ? 12 : 10),
                  fontWeight: CustomTheme().fontWeight('semibold'),
>>>>>>> 458d207b (fix: ui order greige detail)
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontWeight: CustomTheme().fontWeight('semibold'),
                  fontSize: CustomTheme().fontSize('md'),
                ),
<<<<<<< HEAD
<<<<<<< HEAD
                overflow: TextOverflow.ellipsis,
=======
>>>>>>> 0c42bb91 (feat: buat persiapan dyeing)
=======
                overflow: TextOverflow.ellipsis,
>>>>>>> 458d207b (fix: ui order greige detail)
              ),
            ].separatedBy(CustomTheme().vGap('sm')),
          ),
        ),
      ].separatedBy(CustomTheme().hGap('xl')),
    );
  }
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 458d207b (fix: ui order greige detail)

  String _getUserName(dynamic user) {
    if (user is Map) {
      return user['name']?.toString() ?? '-';
    }

    return user?.toString() ?? '-';
  }

  String _getStatusLabel(String? status) {
    switch (status) {
      case 'Diproses':
        return 'Diproses';
      case 'Selesai':
        return 'Selesai';
      case 'Rework':
        return 'Rework';
      default:
        return status ?? '-';
    }
  }
<<<<<<< HEAD
=======
>>>>>>> 0c42bb91 (feat: buat persiapan dyeing)
=======
>>>>>>> 458d207b (fix: ui order greige detail)
}
