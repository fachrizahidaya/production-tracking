class OrderBeamListPage {
  final List<OrderBeamListItem> data;
  final int currentPage;
  final int lastPage;

  const OrderBeamListPage({
    required this.data,
    required this.currentPage,
    required this.lastPage,
  });

  factory OrderBeamListPage.fromJson(Map<String, dynamic> json) {
    final rows = json['data'] is List ? json['data'] as List : const [];

    return OrderBeamListPage(
      data: rows
          .whereType<Map>()
          .map((row) => OrderBeamListItem.fromJson(
                Map<String, dynamic>.from(row),
              ))
          .toList(),
      currentPage: _toInt(json['current_page'], fallback: 1),
      lastPage: _toInt(json['last_page'], fallback: 1),
    );
  }
}

class OrderBeamListItem {
  final int? id;
  final String obNo;
  final String status;
  final String? qty;
  final String? weight;
  final String? beamCode;
  final String? beamName;
  final String? design;
  final String? userName;
  final String createdAt;

  const OrderBeamListItem(
      {this.id,
      this.obNo = '',
      this.status = '-',
      this.userName,
      this.createdAt = '',
      this.beamCode,
      this.beamName,
      this.design,
      this.qty,
      this.weight});

  factory OrderBeamListItem.fromJson(Map<String, dynamic> json) {
    final user = json['user'] is Map
        ? Map<String, dynamic>.from(json['user'])
        : <String, dynamic>{};

    return OrderBeamListItem(
      id: json['id'] is int ? json['id'] as int : int.tryParse('${json['id']}'),
      obNo: (json['ob_no'] ?? '').toString(),
      status: (json['status'] ?? '-').toString(),
      beamCode: json['beam_code']?.toString() ?? '-',
      beamName: json['beam_name']?.toString() ?? '-',
      design: json['design_name']?.toString() ?? '-',
      qty: json['qty']?.toString() ?? '-',
      weight: json['weight']?.toString() ?? '-',
      userName: user['name']?.toString(),
      createdAt: (json['created_at'] ?? '').toString(),
    );
  }
}

int _toInt(dynamic value, {required int fallback}) {
  return value is int ? value : int.tryParse('$value') ?? fallback;
}
