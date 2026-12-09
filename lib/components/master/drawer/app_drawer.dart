import 'package:flutter/material.dart';
import 'package:textile_tracking/screens/home/index.dart';

class AppDrawer extends StatefulWidget {
  final handleLogout;
  final handleFetchMenu;

  const AppDrawer(
      {super.key, required this.handleLogout, this.handleFetchMenu});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  late Future<List<MenuItem>> _menuFuture;

  List<String> menuOrder = [
    'Dashboard',
    'Warping',
    'Sizing',
    'Weaving',
    'Shearing',
    'Persiapan Dyeing',
    'Dyeing',
    'Press',
    'Tumbler',
    'Stenter',
    'Long Slitting',
    'Long Hemming',
    'Cross Cutting',
    'Sewing',
    'Embroidery',
    'Printing',
    'Sorting',
    'Packing',
    'Order Beam',
    'Order Greige',
    'Work Order',
    'Laporan Produksi',
    'Evaluasi Rework',
    'Evaluasi BS',
    'Evaluasi GSM',
    'Notifikasi'
  ];

  final List<String> hiddenMenus = [
    'SPK',
    'Proses Produksi',
    'Produksi',
    'Pesanan',
    'Laporan',
    'Anomali Data',
    'Desain',
    'PSBR',
    'SPK Greige',
    'Persiapan Warping',
    'Persiapan Dyeing',
    'Informasi',
    'Lacak Material'
  ];

  List<MenuItem> flattenMenus(List<MenuItem> menus) {
    final List<MenuItem> result = [];

    for (final menu in menus) {
      if (menu.subMenuItems.isEmpty) {
        if (menu.allowMobile) {
          result.add(menu);
        }
      } else {
        for (final sub in menu.subMenuItems) {
          if (sub.allowMobile == false) continue;

          result.add(
            MenuItem(
              title: sub.title,
              route: sub.route,
              subMenuItems: const [],
              allowMobile: sub.allowMobile,
            ),
          );
        }
      }
    }

    result.sort((a, b) {
      final aIndex = menuOrder.indexOf(a.title);
      final bIndex = menuOrder.indexOf(b.title);
      if (aIndex == -1 && bIndex == -1) return 0;
      if (aIndex == -1) return 1;
      if (bIndex == -1) return -1;
      return aIndex.compareTo(bIndex);
    });

    return result;
  }

  IconData _menuIcon(String title) {
    switch (title) {
      case 'Dashboard':
        return Icons.home_outlined;
      case 'Warping':
        return Icons.route_outlined;
      case 'Sizing':
      case 'Press':
        return Icons.layers_outlined;
      case 'Weaving':
        return Icons.grid_on_outlined;
      case 'Shearing':
      case 'Long Hemming':
      case 'Cross Cutting':
        return Icons.content_cut_outlined;
      case 'Persiapan Dyeing':
      case 'Packing':
        return Icons.inventory_2_outlined;
      case 'Dyeing':
      case 'Embroidery':
        return Icons.palette_outlined;
      case 'Tumbler':
        return Icons.air_outlined;
      case 'Stenter':
        return Icons.fullscreen_outlined;
      case 'Long Slitting':
        return Icons.assignment_turned_in_outlined;
      case 'Sewing':
        return Icons.texture_outlined;
      case 'Printing':
        return Icons.print_outlined;
      case 'Sorting':
        return Icons.checklist_outlined;
      case 'Laporan Produksi':
        return Icons.table_chart_outlined;
      case 'Evaluasi Rework':
      case 'Evaluasi BS':
      case 'Evaluasi GSM':
        return Icons.assignment_outlined;
      case 'Work Order':
        return Icons.assignment_outlined;
      case 'Order Beam':
        return Icons.storage_outlined;
      case 'Order Greige':
        return Icons.inventory_2_outlined;
      case 'Notifikasi':
        return Icons.notifications_outlined;
      default:
        return Icons.menu;
    }
  }

  @override
  void initState() {
    super.initState();
    _menuFuture = widget.handleFetchMenu();
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;

    return Drawer(
      width: isTablet ? 320 : 280,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: Column(
            children: [
              DrawerHeader(
                child: Image.asset(
                  'assets/images/icon_logo.png',
                  height: isTablet ? 100 : 72,
                ),
              ),
              Expanded(
                child: FutureBuilder<List<MenuItem>>(
                  future: _menuFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    }

                    if (snapshot.hasError) {
                      return Center(child: Text(snapshot.error.toString()));
                    }

                    if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return Center(child: Text('No menu found'));
                    }

                    final menus = flattenMenus(snapshot.data!)
                        .where((m) => !hiddenMenus.contains(m.title))
                        .toList();

                    return ListView.builder(
                      itemCount: menus.length,
                      itemBuilder: (context, index) {
                        final item = menus[index];
                        final displayTitle =
                            item.title.toLowerCase() == 'sorting'
                                ? 'Sortir'
                                : item.title;

                        return ListTile(
                          title: Text(displayTitle),
                          leading: Icon(_menuIcon(item.title)),
                          onTap: () {
                            Navigator.pop(context);

                            final route = item.title == 'Notifikasi'
                                ? '/anomalies'
                                : item.route;
                            if (route != null) {
                              Navigator.pushNamed(context, route);
                            }
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
