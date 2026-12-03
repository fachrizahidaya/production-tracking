// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';
import 'package:textile_tracking/screens/spk/%5Bspk_id%5D.dart';

class ListItem extends StatefulWidget {
  final item;
  final label;
  final index;
  final withSpk;

  const ListItem({super.key, this.item, this.label, this.index, this.withSpk});

  @override
  State<ListItem> createState() => _ListItemState();
}

class _ListItemState extends State<ListItem> {
  dynamic get item => widget.item;
  dynamic get label => widget.label;
  dynamic get index => widget.index;
  dynamic get withSpk => widget.withSpk;

  dynamic _getVariant(int index) {
    final variants = item['variants'];

    if (variants is List && index >= 0 && index < variants.length) {
      return variants[index];
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet = MediaQuery.sizeOf(context).width > 600;

        return GestureDetector(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(isTablet ? 8 : 6),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Padding(
              padding: EdgeInsets.all(isTablet ? 16 : 10),
              child: isTablet ? _buildTabletLayout() : _buildMobileLayout(),
            ),
          ),
        );
      },
    );
  }

  /// Layout untuk Tablet
  Widget _buildTabletLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: _buildQuantitySection(true, withSpk)),
          ],
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _buildProdukJadiInfo(true),
            ),
            Expanded(
              child: _buildGreigeInfo(true),
            ),
          ].separatedBy(CustomTheme().hGap('xl')),
        ),
        _buildAdditionalInfo(true),
      ].separatedBy(CustomTheme().vGap('xl')),
    );
  }

  /// Layout untuk Mobile
  Widget _buildMobileLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildQuantitySection(false, withSpk),
        _buildProdukJadiInfo(false),
        _buildGreigeInfo(false),
        _buildAdditionalInfo(false),
      ].separatedBy(CustomTheme().vGap('sm')),
    );
  }

  /// Produk Jadi Info (Code + Name)
  Widget _buildProdukJadiInfo(bool isTablet) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isTablet ? 16 : 10),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(isTablet ? 10 : 8),
        border: Border.all(
          color: Colors.blue.shade100,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'PRODUK JADI',
            style: TextStyle(
              fontSize: CustomTheme().fontSize(isTablet ? 'md' : 'xs'),
              fontWeight: CustomTheme().fontWeight('bold'),
              color: Colors.blue.shade700,
            ),
          ),
          Text(
            item['item_code']?.toString() ?? '-',
            style: TextStyle(
              fontSize: CustomTheme().fontSize(isTablet ? 'lg' : 'sm'),
              fontWeight: CustomTheme().fontWeight('semibold'),
              color: Colors.grey[800],
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            item['item_name']?.toString() ?? '-',
            style: TextStyle(
              fontSize: CustomTheme().fontSize(isTablet ? 'lg' : 'sm'),
              fontWeight: CustomTheme().fontWeight('semibold'),
              color: Colors.grey[600],
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ].separatedBy(CustomTheme().vGap(isTablet ? 'md' : 'xs')),
      ),
    );
  }

  /// Item Info (Code + Name)

  Widget _buildGreigeInfo(bool isTablet) {
    final List greigeItems = item['greige_items'] ?? [];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isTablet ? 16 : 10),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(isTablet ? 10 : 8),
        border: Border.all(
          color: Colors.orange.shade100,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'GREIGE AWAL',
            style: TextStyle(
              fontSize: CustomTheme().fontSize(isTablet ? 'md' : 'xs'),
              fontWeight: CustomTheme().fontWeight('bold'),
              color: Colors.orange.shade700,
            ),
          ),
          if (greigeItems.isEmpty)
            Text(
              '-',
              style: TextStyle(
                fontSize: CustomTheme().fontSize(isTablet ? 'md' : 'sm'),
                color: Colors.grey[600],
              ),
            ),
          ...greigeItems.map((greige) {
            final greigeItem = greige['greige_item'];

            return Container(
              width: double.infinity,
              padding: EdgeInsets.all(isTablet ? 12 : 8),
              margin: EdgeInsets.only(top: isTablet ? 12 : 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: Colors.orange.shade100,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (greige['greige_item_op_no'] != null)
                    Row(
                      children: [
                        Icon(
                          Icons.confirmation_number_outlined,
                          size: isTablet ? 16 : 14,
                          color: Colors.orange.shade700,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            'OP No : ${greige['greige_item_op_no']}',
                            style: TextStyle(
                              fontSize: CustomTheme()
                                  .fontSize(isTablet ? 'md' : 'xs'),
                              fontWeight: CustomTheme().fontWeight('semibold'),
                              color: Colors.orange.shade700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  if (greige['greige_item_op_no'] != null)
                    SizedBox(height: isTablet ? 8 : 4),
                  Text(
                    greigeItem?['code']?.toString() ?? '-',
                    style: TextStyle(
                      fontSize: CustomTheme().fontSize(isTablet ? 'lg' : 'sm'),
                      fontWeight: CustomTheme().fontWeight('semibold'),
                      color: Colors.grey[800],
                    ),
                  ),
                  SizedBox(height: isTablet ? 4 : 2),
                  Text(
                    greigeItem?['name']?.toString() ?? '-',
                    style: TextStyle(
                      fontSize: CustomTheme().fontSize(isTablet ? 'md' : 'xs'),
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: isTablet ? 8 : 4),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Qty : ${_formatQuantity(greige['qty'])} PCS',
                        style: TextStyle(
                          fontSize:
                              CustomTheme().fontSize(isTablet ? 'md' : 'xs'),
                          color: Colors.grey[700],
                        ),
                      ),
                      SizedBox(height: isTablet ? 4 : 2),
                      Text(
                        'Berat : ${_formatQuantity(greige['weight'])} KG',
                        style: TextStyle(
                          fontSize:
                              CustomTheme().fontSize(isTablet ? 'md' : 'xs'),
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  /// Additional Info (Category, Supplier, etc.)
  Widget _buildAdditionalInfo(bool isTablet) {
    final bahan = _getVariant(0);
    final ukuran = _getVariant(1);
    final desain = _getVariant(2);
    final gsm = _getVariant(3);
    final warna = _getVariant(4);

    if (isTablet) {
      return Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          _buildInfoChip(
            title: 'No. OP',
            icon: Icons.design_services_outlined,
            label: item['greige_item_op_no']?.toString() ?? '-',
            isTablet: isTablet,
          ),
          if (desain != null)
            _buildInfoChip(
              title: 'Desain',
              icon: Icons.design_services_outlined,
              label: desain['value']?.toString() ?? '-',
              isTablet: isTablet,
            ),
          if (ukuran != null)
            _buildInfoChip(
              title: 'Size',
              icon: Icons.numbers_outlined,
              label: ukuran['value']?.toString() ?? '-',
              isTablet: isTablet,
            ),
          if (bahan != null)
            _buildInfoChip(
              title: 'Bahan',
              icon: Icons.cut_outlined,
              label: bahan['value']?.toString() ?? '-',
              isTablet: isTablet,
            ),
          if (gsm != null)
            _buildInfoChip(
              title: 'GSM',
              icon: Icons.numbers_outlined,
              label: gsm['value']?.toString() ?? '-',
              isTablet: isTablet,
            ),
          if (warna != null)
            _buildInfoChip(
              title: 'Warna',
              icon: Icons.color_lens_outlined,
              label: warna['value']?.toString() ?? '-',
              isTablet: isTablet,
            ),
        ],
      );
    }

    // Mobile: stack chips vertically
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (desain != null)
          _buildInfoChip(
            title: 'Desain',
            icon: Icons.design_services_outlined,
            label: desain['value']?.toString() ?? '-',
            isTablet: isTablet,
          ),
        if (ukuran != null)
          _buildInfoChip(
            title: 'Size',
            icon: Icons.numbers_outlined,
            label: ukuran['value']?.toString() ?? '-',
            isTablet: isTablet,
          ),
        if (bahan != null)
          _buildInfoChip(
            title: 'Bahan',
            icon: Icons.cut_outlined,
            label: bahan['value']?.toString() ?? '-',
            isTablet: isTablet,
          ),
        if (gsm != null)
          _buildInfoChip(
            title: 'GSM',
            icon: Icons.numbers_outlined,
            label: gsm['value']?.toString() ?? '-',
            isTablet: isTablet,
          ),
        if (warna != null)
          _buildInfoChip(
            title: 'Warna',
            icon: Icons.color_lens_outlined,
            label: warna['value']?.toString() ?? '-',
            isTablet: isTablet,
          ),
      ].separatedBy(CustomTheme().vGap('sm')),
    );
  }

  /// Info Chip Widget
  Widget _buildInfoChip({
    required IconData icon,
    required String title,
    required String label,
    required bool isTablet,
  }) {
    return Container(
      width: isTablet ? null : double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isTablet ? 10 : 8,
        vertical: isTablet ? 8 : 6,
      ),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(isTablet ? 8 : 6),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        mainAxisSize: isTablet ? MainAxisSize.min : MainAxisSize.max,
        children: [
          Text(
            '$title:',
            style: TextStyle(
              fontSize: CustomTheme().fontSize(isTablet ? 'md' : 'xs'),
              color: Colors.grey[500],
              fontWeight: CustomTheme().fontWeight('semibold'),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Flexible(
            child: Text(
              ' $label',
              style: TextStyle(
                fontSize: CustomTheme().fontSize(isTablet ? 'sm' : 'xs'),
                color: Colors.grey[700],
                fontWeight: CustomTheme().fontWeight('semibold'),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  /// Quantity Section
  Widget _buildQuantitySection(bool isTablet, withSpk) {
    Widget metric({
      required String title,
      required Widget value,
    }) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: CustomTheme().fontSize(isTablet ? 'md' : 'xs'),
              color: Colors.grey[600],
              fontWeight: CustomTheme().fontWeight('semibold'),
            ),
          ),
          value,
        ],
      );
    }

    final spkSection = metric(
      title: 'SPK',
      value: GestureDetector(
        onTap: withSpk == true ? _openSpkDetail : null,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                item['spk_no']?.toString() ?? '-',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: CustomTheme().fontSize(isTablet ? 'xl' : 'md'),
                  fontWeight: CustomTheme().fontWeight('bold'),
                  color: withSpk == true ? Colors.blue : Colors.black,
                ),
              ),
            ),
            if (withSpk == true)
              Icon(
                Icons.chevron_right_outlined,
                color: Colors.blue,
                size: isTablet ? 24 : 18,
              ),
          ],
        ),
      ),
    );

    final qtySection = metric(
      title: 'Qty',
      value: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              _formatQuantity(item['qty']),
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: CustomTheme().fontSize(isTablet ? 'xl' : 'md'),
                fontWeight: CustomTheme().fontWeight('bold'),
              ),
            ),
          ),
          Text(
            item['unit']?['code']?.toString() ?? '-',
            style: TextStyle(
              fontSize: CustomTheme().fontSize(isTablet ? 'lg' : 'sm'),
              color: Colors.grey[600],
            ),
          ),
        ].separatedBy(CustomTheme().hGap('sm')),
      ),
    );

    final weightSection = metric(
      title: 'Berat',
      value: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              _formatQuantity(item['weight']),
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: CustomTheme().fontSize(isTablet ? 'xl' : 'md'),
                fontWeight: CustomTheme().fontWeight('bold'),
              ),
            ),
          ),
          Text(
            item['weight_unit']?['code']?.toString() ?? '-',
            style: TextStyle(
              fontSize: CustomTheme().fontSize(isTablet ? 'lg' : 'sm'),
              color: Colors.grey[600],
            ),
          ),
        ].separatedBy(CustomTheme().hGap('sm')),
      ),
    );

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isTablet ? 16 : 10),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(isTablet ? 10 : 8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: isTablet
          ? SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(minWidth: 80),
                    child: spkSection,
                  ),
                  qtySection,
                  weightSection,
                ].separatedBy(const SizedBox(width: 24)),
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                spkSection,
                qtySection,
                weightSection,
              ].separatedBy(CustomTheme().vGap('xs')),
            ),
    );
  }

  /// Format Quantity
  String _formatQuantity(dynamic qty) {
    if (qty == null) return '0';
    if (qty is num) {
      return formatNumber(qty);
    }
    return qty.toString();
  }

  void _openSpkDetail() {
    final spkId = item?['spk_id'] ?? item?['spk']?['id'] ?? item?['spk_no'];

    if (spkId == null || spkId.toString().isEmpty || spkId == '-') {
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SpkDetail(id: spkId.toString()),
      ),
    );
  }
}
