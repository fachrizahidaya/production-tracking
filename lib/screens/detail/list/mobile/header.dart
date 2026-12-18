import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/card/custom_badge.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class Header extends StatelessWidget {
  final data;
  final label;
  final no;
  final forDyeing;

  const Header({
    super.key,
    this.data,
    this.label,
    this.forDyeing,
    this.no,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: CustomTheme().padding('card-detail'),
      child: Container(
        padding: CustomTheme().padding('card'),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            no ?? '-',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: CustomTheme().fontWeight('bold'),
                              color: Colors.grey[800],
                            ),
                          ),
                          if (data['rework'] == true)
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                CustomBadge(
                                  withStatus: true,
                                  status: 'Rework',
                                  title: 'Rework',
                                  rework: true,
                                ),
                                CustomBadge(
                                  status: 'Menunggu Diproses',
                                  title: data['rework_reference'] != null
                                      ? data['rework_reference']['dyeing_no']
                                      : '-',
                                  rework: true,
                                )
                              ].separatedBy(CustomTheme().hGap('md')),
                            ),
                          if (data['rework_dyeing'] == true &&
                              (label == 'Press' || label == 'Tumbler'))
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                CustomBadge(
                                  withStatus: true,
                                  status: 'Rework',
                                  title: 'Rework',
                                  rework: true,
                                ),
                              ].separatedBy(CustomTheme().hGap('md')),
                            ),
                        ].separatedBy(CustomTheme().hGap('xl')),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            data['created_at'] != null
                                ? 'Dibuat pada ${DateFormat("dd MMM yyyy, HH.mm").format(DateTime.parse(data['created_at']).toLocal())}'
                                : '-',
                            style: TextStyle(
                              fontSize: CustomTheme().fontSize('lg'),
                              color: Colors.grey[600],
                              fontWeight: CustomTheme().fontWeight('semibold'),
                            ),
                          ),
                        ].separatedBy(CustomTheme().hGap('sm')),
                      ),
                    ].separatedBy(CustomTheme().vGap('sm')),
                  ),
                ),
                _buildStatusBadge(),
              ],
            ),
            if (label != 'Long Hemming' &&
                label != 'Cross Cutting' &&
                label != 'Sewing' &&
                label != 'Sorting' &&
                label != 'Embroidery' &&
                label != 'Printing' &&
                label != 'Packing')
              _buildQuickInfoRow(),
          ].separatedBy(CustomTheme().vGap('xl')),
        ),
      ),
    );
  }

  Widget _buildStatusBadge() {
    return CustomBadge(
      title: data['status']?.toString() ?? '-',
      withStatus: true,
      status: data['status']?.toString() ?? '-',
    );
  }

  Widget _buildQuickInfoRow() {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          if (data['maklon'] == true)
            Expanded(
              child: _buildQuickInfoItem(
                icon: Icons.business_outlined,
                label: 'Maklon',
                value: data['maklon_name'] ?? '-',
              ),
            ),
          if (data['machine_id'] != null || data['machine']?['name'] != null)
            Expanded(
              child: _buildQuickInfoItem(
                icon: Icons.local_laundry_service_outlined,
                label: 'Mesin',
                value:
                    '${data['machine']?['code']} - ${data['machine']?['name']}',
              ),
            ),
          if (data['machine_id'] != null) _buildVerticalDivider(false),
          if (data['machine_id'] != null)
            Expanded(
              child: _buildQuickInfoItem(
                icon: Icons.location_on_outlined,
                label: 'Lokasi',
                value: data['machine']?['location'] ?? '-',
              ),
            ),
          if (forDyeing == true && data['status'] == 'Selesai')
            _buildVerticalDivider(false),
          if (forDyeing == true && data['status'] == 'Selesai')
            Expanded(
              child: _buildQuickInfoItem(
                icon: Icons.scale_outlined,
                label: 'Qty Hasil ${label}',
                value: data['qty'] != null
                    ? '${formatNumber(data['qty'])} ${data['unit']['code']}'
                    : '0 ${data['unit'] != null ? data['unit']['code'] : ''}',
              ),
            ),
          if (forDyeing == false &&
              data['status'] == 'Selesai' &&
              !([
                'Long Hemming',
                'Cross Cutting',
                'Sewing',
                'Embroidery',
                'Printing'
              ].contains(label)))
            _buildVerticalDivider(false),
          if (forDyeing == false &&
              label != 'Long Hemming' &&
              label != 'Cross Cutting' &&
              label != 'Sewing' &&
              label != 'Embroidery' &&
              label != 'Printing' &&
              data['status'] == 'Selesai')
            Expanded(
              child: _buildQuickInfoItem(
                icon: Icons.scale_outlined,
                label: 'Berat',
                value: data['weight'] != null
                    ? '${formatNumber(data['weight'])} ${data['weight_unit']['code']}'
                    : '0 ${data['weight_unit'] != null ? data['weight_unit']['code'] : ''}',
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildQuickInfoItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          size: 18,
          color: CustomTheme().colors('primary'),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: CustomTheme().fontSize('sm'),
            color: Colors.grey[800],
          ),
        ),
        Text(
          value,
          style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.grey[800]),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ].separatedBy(CustomTheme().vGap('sm')),
    );
  }

  Widget _buildVerticalDivider(isWo) {
    return Container(
      width: 1,
      height: 40,
      margin: EdgeInsets.symmetric(horizontal: 8),
      color: isWo == true
          ? Colors.white.withOpacity(0.2)
          : Colors.grey.withOpacity(0.2),
    );
  }
}
