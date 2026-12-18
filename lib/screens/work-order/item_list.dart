import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/screens/work-order/model/work_order_list.dart';
import 'package:textile_tracking/screens/work-order/%5Bwork_order_id%5D.dart';

class ItemList extends StatefulWidget {
  final searchController;
  final onSearchChanged;
  final onSearchCleared;
  final scrollController;
  final items;
  final loadingMore;
  final loading;
  final loadList;

  const ItemList(
      {super.key,
      this.searchController,
      this.onSearchChanged,
      this.onSearchCleared,
      this.scrollController,
      this.items,
      this.loadingMore,
      this.loading,
      this.loadList});

  @override
  State<ItemList> createState() => _ItemListState();
}

class _ItemListState extends State<ItemList> {
  void _openDetail(WorkOrderListItem item) {
    if (item.id == null) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => WorkOrderDetail(id: item.id.toString()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: TextField(
            controller: widget.searchController,
            onChanged: (value) {
              setState(() {});
              widget.onSearchChanged(value);
            },
            decoration: InputDecoration(
              hintText: 'Cari nomor WO, SPK, atau desain...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: widget.searchController.text.isEmpty
                  ? null
                  : IconButton(
                      onPressed: widget.onSearchCleared,
                      icon: const Icon(Icons.close),
                    ),
              filled: true,
              fillColor: Colors.grey.shade50,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: widget.loadList,
            child: widget.loading
                ? ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: const [
                      SizedBox(
                        height: 240,
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    ],
                  )
                : widget.items.isEmpty
                    ? ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: const [
                          SizedBox(height: 500, child: NoData()),
                        ],
                      )
                    : ListView.builder(
                        controller: widget.scrollController,
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                        itemCount:
                            widget.items.length + (widget.loadingMore ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index >= widget.items.length) {
                            return const Padding(
                              padding: EdgeInsets.all(16),
                              child: Center(
                                child: CircularProgressIndicator(),
                              ),
                            );
                          }
                          return _buildCard(widget.items[index]);
                        },
                      ),
          ),
        ),
      ],
    );
  }

  Widget _buildCard(WorkOrderListItem item) {
    final statusColor = _statusColor(item.status);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: () => _openDetail(item),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: CustomTheme().cardTheme(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Text(
                            item.woNo,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          if (item.urgent) ...[
                            const SizedBox(height: 8),
                            Icon(Icons.priority_high_rounded,
                                color: Colors.red.shade700, size: 18),
                          ],
                        ],
                      ),
                    ),
                    _buildStatusBadge(item.status, statusColor),
                  ],
                ),
                const SizedBox(height: 10),
                _buildInfoRow(Icons.calendar_today_outlined, 'Tanggal',
                    _displayDateFromString(item.woDate)),
                // if (item.userName != null && item.userName!.isNotEmpty)
                //   _buildInfoRow(
                //       Icons.person_outline, 'Dibuat oleh', item.userName!),
                if (item.spkNumbers.isNotEmpty)
                  _buildInfoRow(Icons.description_outlined, 'No. SPK',
                      item.spkNumbers.join(', ')),
                // if (item.designs.isNotEmpty)
                //   _buildInfoRow(Icons.palette_outlined, 'Desain',
                //       item.designs.join(', ')),
                if ((item.userName ?? '').isNotEmpty ||
                    item.createdAt.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'Dibuat oleh ${item.userName?.isNotEmpty == true ? item.userName! : '-'} pada ${_displayDateTimeFromString(item.createdAt)}',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: Colors.grey.shade600),
          const SizedBox(width: 8),
          Text('$label: ', style: TextStyle(color: Colors.grey.shade600)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Selesai':
        return Colors.green.shade700;
      case 'Diproses':
        return Colors.orange.shade800;
      case 'Menunggu Diproses':
        return Colors.blueGrey.shade700;
      default:
        return Colors.grey.shade700;
    }
  }

  String _displayDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return '${date.day.toString().padLeft(2, '0')} '
        '${months[date.month - 1]} ${date.year}';
  }

  String _displayDateFromString(String value) {
    final date = _parseDate(value);
    return date == null ? '-' : _displayDate(date.toLocal());
  }

  DateTime? _parseDate(String value) {
    final raw = value.trim();
    if (raw.isEmpty) return null;
    return DateTime.tryParse(raw) ??
        DateTime.tryParse(raw.replaceFirst(' ', 'T'));
  }

  String _displayDateTimeFromString(String value) {
    final date = _parseDate(value);
    if (date == null) return value.isEmpty ? '-' : value;
    final local = date.toLocal();
    return '${_displayDate(local)}, '
        '${local.hour.toString().padLeft(2, '0')}.'
        '${local.minute.toString().padLeft(2, '0')}';
  }
}
