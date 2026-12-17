import 'package:textile_tracking/screens/home/item/sub_menu.dart';

class MenuItem {
  final String title;
  final String? route;
  final List<SubMenuItem> subMenuItems;
  final bool allowMobile;

  MenuItem({
    required this.title,
    this.route,
    this.subMenuItems = const [],
    required this.allowMobile,
  });

  factory MenuItem.fromJson(Map<String, dynamic> json) {
    final children = json['children'] as List<dynamic>? ?? [];

    return MenuItem(
      title: json['name'] ?? '',
      route: json['url'],
      allowMobile: json['allow_mobile'] ?? false,
      subMenuItems:
          children.map((child) => SubMenuItem.fromJson(child)).toList(),
    );
  }
}
