class BsList {
  final List<BsListItem> data;
  final int currentPage;
  final int lastPage;
  final int perPage;
  final int total;
  final String search;

  BsList(
      {required this.data,
      required this.currentPage,
      required this.lastPage,
      required this.perPage,
      required this.total,
      this.search = ''});

  factory BsList.fromJson(Map<String, dynamic> json) {
    return BsList(
        data: (json['data'] as List? ?? [])
            .map(
              (item) => BsListItem.fromJson(
                item as Map<String, dynamic>,
              ),
            )
            .toList(),
        currentPage: json['current_page'] ?? 1,
        lastPage: json['last_page'] ?? 1,
        perPage: json['per_page'] ?? 20,
        total: json['total'] ?? 0,
        search: json['search']?.toString() ?? '');
  }
}

class BsListItem {
  final id;
  final wo;
  final status;
  final reason;
  final actionPlan;
  final preventivePlan;
  final submitted;
  final sorting;
  final qtyBs;
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> d256f82f (fix: UI evaluasi)
  final bsRate;
  final material;
  final item;
  final topMaterialCode;
  final topMaterialName;
<<<<<<< HEAD
=======
  final material;
>>>>>>> aa02f1bd (feat: evaluasi bs)
=======
>>>>>>> aa49533e (fix:)
  final defects;
  final startDate;
  final endDate;

  BsListItem(
      {this.id,
      this.wo,
      this.status,
      this.reason,
      this.actionPlan,
      this.preventivePlan,
      this.submitted,
      this.sorting,
      this.qtyBs,
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> d256f82f (fix: UI evaluasi)
      this.bsRate,
      this.material,
      this.item,
      this.topMaterialCode,
      this.topMaterialName,
<<<<<<< HEAD
=======
      this.material,
>>>>>>> aa02f1bd (feat: evaluasi bs)
=======
>>>>>>> aa49533e (fix:)
      this.defects,
      this.endDate,
      this.startDate});

  factory BsListItem.fromJson(Map<String, dynamic> json) {
    final sorting = json['sorting'] ?? {};
<<<<<<< HEAD
<<<<<<< HEAD
    final wo = json['work_order'] ?? {};
    final woItems = wo is Map ? wo['items'] : null;
    final woItem = woItems is List && woItems.isNotEmpty ? woItems.first : null;
=======
>>>>>>> aa02f1bd (feat: evaluasi bs)
=======
    final wo = json['work_order'] ?? {};
    final woItems = wo is Map ? wo['items'] : null;
    final woItem = woItems is List && woItems.isNotEmpty ? woItems.first : null;
>>>>>>> aa49533e (fix:)
    return BsListItem(
        id: json['id'] ?? '',
        startDate: json['created_at'] ?? '',
        endDate: json['completed_at'] ?? '',
<<<<<<< HEAD
<<<<<<< HEAD
        wo: wo,
=======
        wo: json['work_order'] ?? {},
>>>>>>> aa02f1bd (feat: evaluasi bs)
=======
        wo: wo,
>>>>>>> aa49533e (fix:)
        actionPlan: json['action_plan'] ?? '',
        preventivePlan: json['preventive_plan'] ?? '',
        reason: json['reason'] ?? json['reasons'] ?? '',
        sorting: sorting,
        qtyBs: json['qty_bs'] ??
            json['bs_qty'] ??
            json['qty'] ??
            sorting['qty_bs'] ??
            '',
<<<<<<< HEAD
<<<<<<< HEAD
        bsRate: json['bs_rate'] ?? sorting['bs_rate'] ?? '',
        material: json['material'] ?? json['semi_finished_product'] ?? '',
        item: woItem ?? json['item'] ?? {},
        topMaterialCode: json['top_material_code'] ?? '',
        topMaterialName: json['top_material_name'] ?? '',
=======
=======
        bsRate: json['bs_rate'] ?? sorting['bs_rate'] ?? '',
>>>>>>> d256f82f (fix: UI evaluasi)
        material: json['material'] ??
            json['semi_finished_product'] ??
            '',
<<<<<<< HEAD
>>>>>>> aa02f1bd (feat: evaluasi bs)
=======
        item: woItem ?? json['item'] ?? {},
        topMaterialCode: json['top_material_code'] ?? '',
        topMaterialName: json['top_material_name'] ?? '',
>>>>>>> aa49533e (fix:)
        defects: json['defects'] ?? [],
        status: json['status'] ?? '',
        submitted: json['submitted_by'] ?? {});
  }
}
