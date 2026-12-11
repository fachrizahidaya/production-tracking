import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/card/custom_badge.dart';
import 'package:textile_tracking/components/master/container/template.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class InfoCard extends StatelessWidget {
  final data;
  const InfoCard({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _SpkDeadlineCard(data: data),
        _SpkMaterialCard(data: data),
      ],
    );
  }
}

class _SpkDeadlineCard extends StatelessWidget {
  final Map<String, dynamic> data;

  const _SpkDeadlineCard({
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return TemplateCard(
      title: 'Deadline',
      icon: Icons.event_available_outlined,
      child: Container(
        width: double.infinity,
        padding: CustomTheme().padding('card'),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: Colors.grey.shade200,
          ),
        ),
        child: Text(
          '${_formatDate(data['deadline_start'])} - ${_formatDate(data['deadline_end'])}',
          style: TextStyle(
            fontSize: CustomTheme().fontSize('xl'),
            fontWeight: CustomTheme().fontWeight('bold'),
          ),
        ),
      ),
    );
  }

  String _formatDate(dynamic value) {
    if (value == null || value.toString().isEmpty) return '-';

    try {
      return DateFormat('dd MMM yyyy').format(
        DateTime.parse(value.toString()),
      );
    } catch (_) {
      return value.toString();
    }
  }
}

class _SpkMaterialItem extends StatelessWidget {
  final Map<String, dynamic> item;

  const _SpkMaterialItem({required this.item});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet = constraints.maxWidth > 600;

        return Container(
          padding: CustomTheme().padding('card'),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: isTablet ? _buildTablet() : _buildMobile(),
        );
      },
    );
  }

  Widget _buildTablet() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: _buildItemInfo(),
        ),
        Expanded(
          child: _buildQtyInfo(),
        ),
      ].separatedBy(CustomTheme().hGap('xl')),
    );
  }

  Widget _buildMobile() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildItemInfo(),
        _buildQtyInfo(),
      ].separatedBy(CustomTheme().vGap('xl')),
    );
  }

  Widget _buildItemInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item['item_code']?.toString() ?? '-',
          style: TextStyle(
            fontSize: CustomTheme().fontSize('lg'),
            fontWeight: CustomTheme().fontWeight('semibold'),
            color: Colors.grey[800],
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          item['item_name']?.toString() ?? '-',
          style: TextStyle(
            fontSize: CustomTheme().fontSize('lg'),
            fontWeight: CustomTheme().fontWeight('semibold'),
            color: Colors.grey[600],
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        _buildVariants(),
      ].separatedBy(CustomTheme().vGap('md')),
    );
  }

  Widget _buildVariants() {
    final variants = (item['variants'] ?? []) as List<dynamic>;

    if (variants.isEmpty) {
      return SizedBox.shrink();
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: variants.map((variant) {
        return _buildChip(
          '${variant['type'] ?? '-'}',
          '${variant['value'] ?? '-'}',
        );
      }).toList(),
    );
  }

  Widget _buildChip(String title, String value) {
    return Container(
      padding: CustomTheme().padding('badge-rework'),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Text(
        '$title: $value',
        style: TextStyle(
          fontSize: CustomTheme().fontSize('sm'),
          color: Colors.grey[700],
          fontWeight: CustomTheme().fontWeight('semibold'),
        ),
      ),
    );
  }

  Widget _buildQtyInfo() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Wrap(
          spacing: 20,
          runSpacing: 16,
          alignment: WrapAlignment.start,
          runAlignment: WrapAlignment.start,
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: 90,
                maxWidth: constraints.maxWidth / 2,
              ),
              child: _buildQtyColumn(
                'Qty',
                item['input_qty'],
                item['unit']?['code']?.toString() ?? '',
              ),
            ),
            ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: 90,
                maxWidth: constraints.maxWidth / 2,
              ),
              child: _buildQtyColumn(
                'Total Qty',
                item['qty'],
                item['unit']?['code']?.toString() ?? '',
              ),
            ),
            ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: 90,
                maxWidth: constraints.maxWidth / 2,
              ),
              child: _buildQtyColumn(
                'Qty Diproses',
                item['process_qty'],
                item['unit']?['code']?.toString() ?? '',
              ),
            ),
            ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: 90,
                maxWidth: constraints.maxWidth / 2,
              ),
              child: _buildQtyColumn(
                'Berat',
                item['weight'],
                item['weight_unit']?['code']?.toString() ?? 'KG',
              ),
            ),
            ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: 90,
                maxWidth: constraints.maxWidth / 2,
              ),
              child: _buildStatus(),
            ),
          ],
        );
      },
    );
  }

  Widget _buildQtyColumn(String label, dynamic value, String unit) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[600],
            fontWeight: CustomTheme().fontWeight('semibold'),
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              formatNumber(value ?? 0),
              style: TextStyle(
                fontSize: CustomTheme().fontSize('xl'),
                fontWeight: CustomTheme().fontWeight('bold'),
              ),
            ),
            Text(
              unit,
              style: TextStyle(
                fontSize: CustomTheme().fontSize('lg'),
                color: Colors.grey[600],
              ),
            ),
          ].separatedBy(CustomTheme().hGap('sm')),
        ),
      ],
    );
  }

  Widget _buildStatus() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Status',
          style: TextStyle(
            color: Colors.grey[600],
            fontWeight: CustomTheme().fontWeight('semibold'),
          ),
        ),
        CustomBadge(
          title: item['status']?.toString() ?? '-',
          withStatus: false,
          status: item['status']?.toString() == 'Menunggu'
              ? 'Menunggu Diproses'
              : item['status']?.toString() == 'Diproses Sebagian'
                  ? 'Diproses'
                  : item['status']?.toString() == 'Belum Diproses'
                      ? 'Menunggu Diproses'
                      : 'Selesai',
        ),
      ].separatedBy(CustomTheme().vGap('sm')),
    );
  }
}

class _SpkMaterialCard extends StatelessWidget {
  final Map<String, dynamic> data;

  const _SpkMaterialCard({required this.data});

  @override
  Widget build(BuildContext context) {
    final items = (data['items'] ?? []) as List<dynamic>;

    return TemplateCard(
      title: 'Material',
      icon: Icons.inventory_2_outlined,
      child: items.isEmpty
          ? NoData()
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: List.generate(items.length, (index) {
                    return _SpkMaterialItem(
                      item: items[index] as Map<String, dynamic>,
                    );
                  }).separatedBy(CustomTheme().vGap('xl')),
                ),
              ].separatedBy(CustomTheme().vGap('xl')),
            ),
    );
  }
}
