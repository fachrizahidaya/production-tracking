class SubMenuItem {
  final String title;
  final String? route;
  final bool allowMobile;

  SubMenuItem({required this.title, this.route, required this.allowMobile});

  factory SubMenuItem.fromJson(Map<String, dynamic> json) {
    return SubMenuItem(
      title: json['name'] ?? '',
      route: json['url'],
      allowMobile: json['allow_mobile'] ?? false,
    );
  }
}
