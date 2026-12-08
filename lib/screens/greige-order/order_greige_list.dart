class OrderGreigeListPage {
  final List<OrderGreigeListItem> data;
  final int currentPage;
  final int lastPage;

  const OrderGreigeListPage({
    required this.data,
    required this.currentPage,
    required this.lastPage,
  });

  factory OrderGreigeListPage.fromJson(Map<String, dynamic> json) {
    final rows = json['data'] is List ? json['data'] as List : const [];

    return OrderGreigeListPage(
      data: rows
          .whereType<Map>()
          .map((row) => OrderGreigeListItem.fromJson(
                Map<String, dynamic>.from(row),
              ))
          .toList(),
      currentPage: _toInt(json['current_page'], fallback: 1),
      lastPage: _toInt(json['last_page'], fallback: 1),
    );
  }
}

class OrderGreigeListItem {
  final int? id;
  final String ogNo;
  final String status;
  final String spkGreigeNo;
  final String ogDate;
  final String? userName;
  final String createdAt;

  const OrderGreigeListItem({
    this.id,
    this.ogNo = '',
    this.status = '-',
    this.spkGreigeNo = '-',
    this.ogDate = '',
    this.userName,
    this.createdAt = '',
  });

  factory OrderGreigeListItem.fromJson(Map<String, dynamic> json) {
    final user = json['user'] is Map
        ? Map<String, dynamic>.from(json['user'])
        : <String, dynamic>{};

    return OrderGreigeListItem(
      id: json['id'] is int ? json['id'] as int : int.tryParse('${json['id']}'),
      ogNo: (json['og_no'] ?? '').toString(),
      status: (json['status'] ?? '-').toString(),
      spkGreigeNo: json['spk_greige'] is Map
          ? (json['spk_greige']['spk_greige_no'] ?? '-').toString()
          : '-',
      ogDate: (json['og_date'] ?? '').toString(),
      userName: user['name']?.toString(),
      createdAt: (json['created_at'] ?? '').toString(),
    );
  }
}

int _toInt(dynamic value, {required int fallback}) {
  return value is int ? value : int.tryParse('$value') ?? fallback;
}
