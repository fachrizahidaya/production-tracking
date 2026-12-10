import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/card/custom_badge.dart';
import 'package:textile_tracking/components/master/container/template.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/format_number.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class GreigeInfoTab extends StatelessWidget {
  final Map<String, dynamic> data;
  final bool isLoading;
  final bool isOrderBeam;

  const GreigeInfoTab({
    super.key,
    required this.data,
    this.isLoading = false,
    this.isOrderBeam = false,
  });

  Map<String, dynamic> _mapValue(dynamic value) {
    if (value is Map<String, dynamic>) return value;
    if (value is Map) return Map<String, dynamic>.from(value);
    return {};
  }

  List<Map<String, dynamic>> _listValue(dynamic value) {
    if (value is List) {
      return value
          .whereType<Map>()
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
    }
    return [];
  }

  String _display(dynamic value, {String fallback = '-'}) {
    if (value == null) return fallback;
    final text = value.toString();
    if (text.trim().isEmpty) return fallback;
    return text;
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

  String _formatType(dynamic value) {
    if (value == null || value.toString().isEmpty) return '-';

    return value
        .toString()
        .split('_')
        .map((word) => word.isEmpty
            ? word
            : '${word[0].toUpperCase()}${word.substring(1)}')
        .join(' ');
  }

  String _withUnit(dynamic value, String unit) {
    if (value == null || value.toString().isEmpty) return '-';
    return '${formatNumber(value)} $unit';
  }

  String _formatYarnLot(dynamic value) {
    if (value == null || value.toString().trim().isEmpty) return '-';
    return formatNumber(value);
  }

  String _productCode() {
    final spkItem = _mapValue(_mapValue(data['work_order_item'])['spk_item']);
    final item = _mapValue(spkItem['item']);
    return _display(
      data['article'] ?? item['code'],
    );
  }

  String _productName() {
    final spkItem = _mapValue(_mapValue(data['work_order_item'])['spk_item']);
    final item = _mapValue(spkItem['item']);
    return _display(item['name'], fallback: '');
  }

  String _orderQtyUnit() {
    final spkItem = _mapValue(_mapValue(data['work_order_item'])['spk_item']);
    final weightUnit = _mapValue(spkItem['weight_unit']);
    return _display(weightUnit['code'], fallback: 'KG');
  }

  String _orderNumber() {
    return _display(
      isOrderBeam ? data['ob_no'] : (data['og_no'] ?? data['pp_no']),
    );
  }

  String _pasangText() {
    final design = _mapValue(data['design']);
    final pasangQty = design['pasang_qty'] ?? data['pasang_qty'];
    final sectionQty = design['section_qty'] ?? data['section_qty'];

    if (pasangQty == null || sectionQty == null) return '-';

    return '${formatNumber(pasangQty)} x pasang = ${formatNumber(sectionQty)} section';
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (data.isEmpty) {
      return NoData();
    }

    final yarnItems = _listValue(data['yarn_items']);
    final loomBeams = _listValue(data['loom_beams']);

    return SingleChildScrollView(
      padding: CustomTheme().padding('content'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          // TemplateCard(
          //   title: 'Referensi Work Order',
          //   icon: Icons.assignment_outlined,
          //   child: _buildWorkOrderBox(),
          // ),
          TemplateCard(
            title: isOrderBeam ? 'Detail Order Beam' : 'Detail Order Greige',
            icon: Icons.info_outline,
            child: _buildDetailGrid(),
          ),
          // TemplateCard(
          //   title: 'Kebutuhan Benang',
          //   icon: Icons.layers_outlined,
          //   child: _buildYarnTable(yarnItems),
          // ),
          // TemplateCard(
          //   title: 'Kebutuhan Loom Beam',
          //   icon: Icons.inventory_2_outlined,
          //   child: _buildLoomBeamTable(loomBeams),
          // ),
          // TemplateCard(
          //   title: 'Catatan',
          //   icon: Icons.sticky_note_2_outlined,
          //   child: _buildNotesSection(),
          // ),
        ].separatedBy(CustomTheme().vGap('2xl')),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet = constraints.maxWidth > 600;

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
                color:
                    CustomTheme().buttonColor('primary').withValues(alpha: 0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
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
                      _orderNumber(),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize:
                            CustomTheme().fontSize(isTablet ? '2xl' : 'xl'),
                        fontWeight: CustomTheme().fontWeight('bold'),
                      ),
                    ),
                  ),
                  _buildStatusBadge(),
                ].separatedBy(CustomTheme().hGap('xl')),
              ),
              _buildQuickInfoRow(isTablet),
            ].separatedBy(CustomTheme().vGap('xl')),
          ),
        );
      },
    );
  }

  Widget _buildQuickInfoRow(bool isTablet) {
    final user = _mapValue(data['user']);

    return Container(
      padding: CustomTheme().padding(isTablet ? 'content' : 'card'),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildQuickInfoItem(
              icon: Icons.calendar_month_outlined,
              label: isOrderBeam ? 'Tanggal OB' : 'Tanggal OG',
              value: _formatDate(
                isOrderBeam
                    ? (data['created_at'] ?? data['updated_at'])
                    : (data['og_date'] ?? data['pp_date']),
              ),
              isTablet: isTablet,
            ),
          ),
          // _buildVerticalDivider(),
          // Expanded(
          //   child: _buildQuickInfoItem(
          //     icon: Icons.scale_outlined,
          //     label: 'Jumlah Order',
          //     value: _withUnit(data['order_qty'], _orderQtyUnit()),
          //     isTablet: isTablet,
          //   ),
          // ),
          // _buildVerticalDivider(),
          // Expanded(
          //   child: _buildQuickInfoItem(
          //     icon: Icons.view_week_outlined,
          //     label: 'Warping Type',
          //     value: _formatType(data['warping_type']),
          //     isTablet: isTablet,
          //   ),
          // ),
          _buildVerticalDivider(),
          Expanded(
            child: _buildQuickInfoItem(
              icon: Icons.person_outlined,
              label: 'Dibuat Oleh',
              value: _display(user['name']),
              isTablet: isTablet,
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
    required bool isTablet,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          size: CustomTheme().iconSize(isTablet ? 'xl' : 'lg'),
          color: Colors.white,
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: CustomTheme().fontSize('lg'),
            color: Colors.white.withValues(alpha: 0.7),
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: CustomTheme().fontSize('md'),
            fontWeight: CustomTheme().fontWeight('semibold'),
            color: Colors.white,
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ].separatedBy(CustomTheme().vGap('sm')),
    );
  }

  Widget _buildVerticalDivider() {
    return Container(
      width: 1,
      height: 40,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      color: Colors.white.withValues(alpha: 0.2),
    );
  }

  Widget _buildResponsiveInfoRow(List<Widget> children) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 720;

        if (!isWide) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: children.separatedBy(CustomTheme().vGap('lg')),
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: children
              .map((child) => Expanded(child: child))
              .toList()
              .separatedBy(CustomTheme().hGap('2xl')),
        );
      },
    );
  }

  Widget _buildWorkOrderBox() {
    final workOrder = _mapValue(data['work_order']);
    final productName = _productName();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildResponsiveInfoRow([
          _buildBlockInfo(
            'Referensi Work Order / Lot',
            _display(workOrder['wo_no'] ?? data['wo_no']),
            isLink: true,
          ),
          _buildBlockInfo(
            'Kekurangan Greige',
            _withUnit(
              data['greige_shortage_weight'] ?? data['weight'],
              _orderQtyUnit(),
            ),
          ),
        ]),
        _buildProductInfo(_productCode(), productName),
      ].separatedBy(CustomTheme().vGap('xl')),
    );
  }

  Widget _buildProductInfo(String code, String name) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Produk Jadi',
          style: _labelStyle(),
        ),
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: CustomTheme().buttonColor('primary').withValues(
                      alpha: 0.1,
                    ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.inventory_2_outlined,
                color: CustomTheme().buttonColor('primary'),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    code,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: _valueStyle(fontSize: 'md'),
                  ),
                  if (name.isNotEmpty)
                    Text(
                      name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: CustomTheme().fontSize('md'),
                        fontWeight: CustomTheme().fontWeight('semibold'),
                      ),
                    ),
                ],
              ),
            ),
          ].separatedBy(CustomTheme().hGap('lg')),
        ),
      ].separatedBy(CustomTheme().vGap('sm')),
    );
  }

  Widget _buildDetailGrid() {
    if (isOrderBeam) {
      return _buildOrderBeamDetailGrid();
    }

    final design = _mapValue(data['design']);
    final items = [
      // _DetailItem('Tanggal', _formatDate(data['og_date'] ?? data['pp_date'])),
      _DetailItem('No. SO', _display(data['so_no'])),
      _DetailItem('No. OB', _display(data['ob_no'])),
      _DetailItem('No. OP', _display(data['op_no'])),
      _DetailItem('Nama Desain', _display(data['design_name'])),
      // _DetailItem('Desain Warna', _display(data['design_color'])),
      _DetailItem('Article', _productCode()),
      // _DetailItem(
      //   'Tipe Warping',
      //   _formatType(design['warping_type'] ?? data['warping_type']),
      // ),
      // _DetailItem('Pasang', _pasangText()),
      _DetailItem('Qty Order', _withUnit(data['order_qty'], 'PCS')),
      _DetailItem('Berat Order', _withUnit(data['weight'], _orderQtyUnit())),
      _DetailItem(
        'Beam',
        '${_display(data['beam_code'])}\n${_display(data['beam_name'])}',
      ),
      // _DetailItem('Dibuat oleh', _display(user['name'])),
    ];

    return _buildDetailItemsGrid(items);
  }

  Widget _buildOrderBeamDetailGrid() {
    final items = [
      _DetailItem('Desain', _display(data['design_name'])),
      _DetailItem(
        'Beam',
        '${_display(data['beam_code'])}\n${_display(data['beam_name'])}',
      ),
      _DetailItem('Qty Order', _withUnit(data['qty'], 'PCS')),
      _DetailItem('Berat Order', _withUnit(data['weight'], 'KG')),
      _DetailItem('Proses Saat Ini', _formatType(data['current_process'])),
      _DetailItem('Status', _display(data['status'])),
    ];

    return _buildDetailItemsGrid(items);
  }

  Widget _buildDetailItemsGrid(List<_DetailItem> items) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth <= 600;
        final itemWidth = isMobile
            ? (constraints.maxWidth - 16) / 2
            : (constraints.maxWidth - 32) / 3;

        return Wrap(
          spacing: 16,
          runSpacing: 16,
          crossAxisAlignment: WrapCrossAlignment.start,
          children: items
              .map(
                (item) => Container(
                  width: itemWidth,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.label,
                        style: TextStyle(
                          fontSize: CustomTheme().fontSize('sm'),
                          color: Colors.grey[600],
                        ),
                      ),
                      item.label == 'Beam'
                          ? RichText(
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: item.value.split('\n').first,
                                    style: TextStyle(
                                      fontSize: CustomTheme().fontSize('base'),
                                      fontWeight:
                                          CustomTheme().fontWeight('bold'),
                                      color: Colors.grey[800],
                                    ),
                                  ),
                                  TextSpan(
                                    text:
                                        '\n${item.value.split('\n').skip(1).join('\n')}',
                                    style: TextStyle(
                                      fontSize: CustomTheme().fontSize('sm'),
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : Text(
                              item.value,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: CustomTheme().fontSize('base'),
                                fontWeight: CustomTheme().fontWeight('bold'),
                                color: Colors.grey[800],
                              ),
                            ),
                    ].separatedBy(CustomTheme().vGap('xs')),
                  ),
                ),
              )
              .toList(),
        );
      },
    );
  }

  Widget _buildBlockInfo(
    String label,
    String value, {
    bool isLink = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: _labelStyle()),
        Text(
          value,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: _valueStyle(
            fontSize: 'md',
            color: isLink
                ? CustomTheme().buttonColor('primary')
                : Colors.grey.shade800,
          ),
        ),
      ].separatedBy(CustomTheme().vGap('xs')),
    );
  }

  Widget _buildYarnTable(List<Map<String, dynamic>> items) {
    if (items.isEmpty) return NoData();

    final design = _mapValue(data['design']);

    return _buildDataTable(
      columns: const [
        DataColumn(label: Text('KODE WARNA')),
        DataColumn(label: Text('JML. BNG')),
        DataColumn(label: Text('NE')),
        DataColumn(label: Text('LOT BENANG')),
      ],
      rows: items
          .map(
            (item) => DataRow(
              cells: [
                // Dari yarn_items
                DataCell(
                  Text(_display(item['color_code'])),
                ),

                // Dari yarn_items
                DataCell(
                  _richUnit(item['yarn_qty'], 'Helai'),
                ),

                // Dari yarn_items
                DataCell(
                  Text(_display(item['ne'])),
                ),

                // Dari design
                DataCell(
                  Text(_formatYarnLot(design['yarn_lot'])),
                ),
              ],
            ),
          )
          .toList(),
    );
  }

  Widget _buildLoomBeamTable(List<Map<String, dynamic>> items) {
    if (items.isEmpty) return NoData();

    final design = _mapValue(data['design']);

    return _buildDataTable(
      columns: const [
        DataColumn(label: Text('BENANG')),
        DataColumn(label: Text('PANJANG')),
        DataColumn(label: Text('LEBAR BEAM')),
        DataColumn(label: Text('NO. MC')),
        DataColumn(label: Text('BEAM A/B')),
      ],
      rows: items
          .map(
            (item) => DataRow(
              cells: [
                // Dari loom_beams
                DataCell(
                  _richUnit(item['yarn_qty'], 'Helai'),
                ),

                // Dari loom_beams
                DataCell(
                  _richUnit(item['length'], 'M'),
                ),

                // Dari design
                DataCell(
                  _richUnit(design['beam_width'], 'M'),
                ),

                // Dari design
                DataCell(
                  Text(_display(design['machine_no'])),
                ),

                // Dari design
                DataCell(
                  Text(_display(design['beam_ab'])),
                ),
              ],
            ),
          )
          .toList(),
    );
  }

  Widget _buildDataTable({
    required List<DataColumn> columns,
    required List<DataRow> rows,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: constraints.maxWidth),
            child: DataTable(
              headingRowColor: WidgetStatePropertyAll(Colors.grey.shade50),
              headingTextStyle: TextStyle(
                color: Colors.grey.shade700,
                fontSize: CustomTheme().fontSize('sm'),
                fontWeight: CustomTheme().fontWeight('bold'),
              ),
              dataTextStyle: TextStyle(
                color: Colors.grey.shade900,
                fontSize: CustomTheme().fontSize('md'),
              ),
              columnSpacing: 48,
              horizontalMargin: 18,
              dividerThickness: 0.8,
              columns: columns,
              rows: rows,
            ),
          ),
        );
      },
    );
  }

  Widget _buildNotesSection() {
    final notes = _display(data['notes'], fallback: 'Tidak ada catatan');

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F7FB),
        border: Border(
          left: BorderSide(
            color: Colors.blueGrey.shade300,
            width: 4,
          ),
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        notes,
        style: TextStyle(
          fontSize: CustomTheme().fontSize('md'),
          color: notes == 'Tidak ada catatan'
              ? Colors.grey.shade500
              : Colors.grey.shade800,
          fontStyle: notes == 'Tidak ada catatan' ? FontStyle.italic : null,
          height: 1.5,
        ),
      ),
    );
  }

  Widget _richUnit(dynamic value, String unit) {
    if (value == null || value.toString().isEmpty) {
      return const Text('-');
    }

    return RichText(
      text: TextSpan(
        text: formatNumber(value),
        style: TextStyle(
          color: Colors.grey.shade900,
          fontSize: CustomTheme().fontSize('md'),
          fontWeight: CustomTheme().fontWeight('bold'),
        ),
        children: [
          TextSpan(
            text: ' $unit',
            style: TextStyle(
              color: Colors.grey.shade500,
              fontSize: CustomTheme().fontSize('xs'),
              fontWeight: CustomTheme().fontWeight('bold'),
            ),
          ),
        ],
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

  TextStyle _labelStyle() {
    return TextStyle(
      color: Colors.grey.shade600,
      fontWeight: CustomTheme().fontWeight('semibold'),
      fontSize: CustomTheme().fontSize('sm'),
    );
  }

  TextStyle _valueStyle({
    String fontSize = 'md',
    Color? color,
  }) {
    return TextStyle(
      color: color ?? Colors.grey.shade800,
      fontWeight: CustomTheme().fontWeight('bold'),
      fontSize: CustomTheme().fontSize(fontSize),
    );
  }
}

class _DetailItem {
  final String label;
  final String value;

  const _DetailItem(
    this.label,
    this.value,
  );
}
