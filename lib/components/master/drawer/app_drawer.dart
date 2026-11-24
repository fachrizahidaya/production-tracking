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
<<<<<<< HEAD
<<<<<<< HEAD
    'Work Order',
=======
>>>>>>> a1ea7df4 (feat: warping)
=======
    'Work Order',
>>>>>>> d94a57a8 (feat:)
    'Warping',
    'Sizing',
    'Weaving',
    'Shearing',
<<<<<<< HEAD
<<<<<<< HEAD
    'Persiapan Dyeing',
=======
>>>>>>> a1ea7df4 (feat: warping)
=======
    'Persiapan Dyeing',
>>>>>>> aaa92328 (feat: persiapan dyeing)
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
<<<<<<< HEAD
<<<<<<< HEAD
    'Laporan Produksi',
    'Evaluasi Rework',
    'Evaluasi BS',
<<<<<<< HEAD
<<<<<<< HEAD
    'Evaluasi GSM',
    'Notifikasi'
<<<<<<< HEAD
=======
    'Laporan',
>>>>>>> 33145e82 (fix: dashboard)
=======
    'Laporan Produksi',
    'Evaluasi Rework',
>>>>>>> 2c7d9bab (fix: rework)
=======
>>>>>>> 83f4dcb6 (feat: notifikasi evaluasi bs)
=======
    'Evaluasi GSM',
>>>>>>> 07c9d402 (fix: notification all evaluasi)
=======
>>>>>>> d94a57a8 (feat:)
  ];

  final List<String> hiddenMenus = [
    'SPK',
    'Proses Produksi',
<<<<<<< HEAD
<<<<<<< HEAD
    'Produksi',
    'Pesanan',
    'Laporan',
    'Order Greige',
    'Anomali Data',
    'Desain',
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 17b404cc (feat: anomali stok)
    'PSBR',
    'SPK Greige',
    'Persiapan Warping',
    'Informasi',
<<<<<<< HEAD
=======
    'Laporan',
<<<<<<< HEAD
    'Persiapan Dyeing'
>>>>>>> a1ea7df4 (feat: warping)
=======
>>>>>>> aaa92328 (feat: persiapan dyeing)
=======
    'Produksi',
    'Pesanan',
    // 'Laporan',
<<<<<<< HEAD
>>>>>>> 33145e82 (fix: dashboard)
=======
    'Order Greige',
    'Anomali Data',
<<<<<<< HEAD
    'Desain'
>>>>>>> 8a92a73f (fix: hidden in drawer)
=======
    'Desain',
    'Notifikasi'
>>>>>>> 2c7d9bab (fix: rework)
=======
>>>>>>> d94a57a8 (feat:)
=======
>>>>>>> 17b404cc (feat: anomali stok)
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
                          leading: Icon(
                            item.title == 'Dyeing'
                                ? Icons.invert_colors_on_outlined
                                : item.title == 'Press'
                                    ? Icons.dry_outlined
                                    : item.title == 'Stenter'
                                        ? Icons.air
                                        : item.title == 'Long Slitting'
                                            ? Icons.cut_outlined
                                            : item.title == 'Long Hemming'
                                                ? Icons.link_outlined
                                                : item.title == 'Cross Cutting'
                                                    ? Icons.cut_outlined
                                                    : item.title == 'Sewing'
                                                        ? Icons.link_outlined
                                                        : item.title ==
                                                                'Embroidery'
                                                            ? Icons
                                                                .link_outlined
                                                            : item.title ==
                                                                    'Printing'
                                                                ? Icons
                                                                    .print_rounded
                                                                : item.title ==
                                                                        'Sorting'
                                                                    ? Icons
                                                                        .sort_outlined
                                                                    : item.title ==
                                                                            'Dashboard'
                                                                        ? Icons
                                                                            .home_outlined
                                                                        : item.title ==
                                                                                'Packing'
                                                                            ? Icons.layers_outlined
                                                                            : item.title == 'Tumbler'
                                                                                ? Icons.dry_cleaning_outlined
                                                                                : item.title == 'Warping'
<<<<<<< HEAD
<<<<<<< HEAD
                                                                                    ? Icons.join_inner_outlined
                                                                                    : item.title == 'Sizing'
                                                                                        ? Icons.straighten_outlined
                                                                                        : item.title == 'Weaving'
                                                                                            ? Icons.grid_on
                                                                                            : item.title == 'Shearing'
                                                                                                ? Icons.content_cut_outlined
                                                                                                : item.title == 'Persiapan Dyeing'
                                                                                                    ? Icons.format_color_fill_outlined
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
                                                                                                    : item.title == 'Laporan Produksi'
                                                                                                        ? Icons.file_copy_outlined
                                                                                                        : item.title == 'Evaluasi Rework'
                                                                                                            ? Icons.restart_alt_outlined
                                                                                                            : item.title == 'Evaluasi BS'
                                                                                                                ? Icons.production_quantity_limits_outlined
                                                                                                                : item.title == 'Evaluasi GSM'
                                                                                                                    ? Icons.inventory_outlined
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 17b404cc (feat: anomali stok)
                                                                                                                    : item.title == 'Notifikasi'
                                                                                                                        ? Icons.notifications_outlined
                                                                                                                        : item.title == 'Work Order'
                                                                                                                            ? Icons.article
                                                                                                                            : Icons.menu,
<<<<<<< HEAD
=======
                                                                                    ? Icons.straighten_outlined
=======
                                                                                    ? Icons.join_inner_outlined
>>>>>>> a1ea7df4 (feat: warping)
                                                                                    : item.title == 'Sizing'
                                                                                        ? Icons.straighten_outlined
                                                                                        : item.title == 'Weaving'
                                                                                            ? Icons.grid_on
                                                                                            : item.title == 'Shearing'
                                                                                                ? Icons.content_cut_outlined
                                                                                                : Icons.menu,
>>>>>>> 7fd183df (feat: create and finish warping, weaving)
=======
                                                                                                    : Icons.menu,
>>>>>>> aaa92328 (feat: persiapan dyeing)
=======
                                                                                                    : item.title == 'Laporan'
                                                                                                        ? Icons.file_copy_outlined
                                                                                                        : Icons.menu,
>>>>>>> 33145e82 (fix: dashboard)
=======
                                                                                                    : item.title == 'Laporan Produksi'
                                                                                                        ? Icons.file_copy_outlined
                                                                                                        : item.title == 'Evaluasi Rework'
                                                                                                            ? Icons.restart_alt_outlined
<<<<<<< HEAD
                                                                                                            : Icons.menu,
>>>>>>> 2c7d9bab (fix: rework)
=======
                                                                                                            : item.title == 'Evaluasi BS'
                                                                                                                ? Icons.production_quantity_limits_outlined
                                                                                                                : Icons.menu,
>>>>>>> 83f4dcb6 (feat: notifikasi evaluasi bs)
=======
=======
                                                                                                                : item.title == 'Notifikasi'
                                                                                                                    ? Icons.notifications_outlined
>>>>>>> d94a57a8 (feat:)
                                                                                                                    : Icons.menu,
>>>>>>> 07c9d402 (fix: notification all evaluasi)
=======
>>>>>>> 17b404cc (feat: anomali stok)
                          ),
                          onTap: () {
                            Navigator.pop(context);

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> d94a57a8 (feat:)
                            final route = item.title == 'Notifikasi'
                                ? '/anomalies'
                                : item.route;
                            if (route != null) {
                              Navigator.pushNamed(context, route);
<<<<<<< HEAD
=======
                            if (item.title == 'Warping') {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const WarpingScreen(),
                                ),
                              );
                              return;
                            }
                            if (item.title == 'Sizing') {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const SizingScreen(),
                                ),
                              );
                              return;
                            }
                            if (item.title == 'Weaving') {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const WeavingScreen(),
                                ),
                              );
                              return;
                            }
                            if (item.title == 'Shearing') {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const ShearingScreen(),
                                ),
                              );
                              return;
                            }

=======
>>>>>>> a1ea7df4 (feat: warping)
                            if (item.route != null) {
                              Navigator.pushNamed(context, item.route!);
>>>>>>> 7fd183df (feat: create and finish warping, weaving)
=======
>>>>>>> d94a57a8 (feat:)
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
