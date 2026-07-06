// ignore_for_file: prefer_final_fields, use_build_context_synchronously

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';
import 'package:textile_tracking/components/master/button/custom_floating_button.dart';
import 'package:textile_tracking/components/master/dialog/action_dialog.dart';
import 'package:textile_tracking/components/master/filter/list_filter.dart';
import 'package:textile_tracking/components/master/appbar/custom_app_bar.dart';
import 'package:textile_tracking/components/master/card/item_process_card.dart';
import 'package:textile_tracking/components/process/process_list.dart';
import 'package:textile_tracking/helpers/result/show_alert_dialog.dart';
import 'package:textile_tracking/helpers/result/show_confirmation_dialog.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/models/process/long_sitting.dart';
import 'package:textile_tracking/screens/auth/user_menu.dart';
import 'package:textile_tracking/screens/long-sitting/%5Blong_sitting_id%5D.dart';
import 'package:textile_tracking/screens/long-sitting/create/create_long_sitting.dart';
import 'package:textile_tracking/screens/long-sitting/finish/finish_long_sitting.dart';

class LongSittingScreen extends StatefulWidget {
  const LongSittingScreen({super.key});

  @override
  State<LongSittingScreen> createState() => _LongSittingScreenState();
}

class _LongSittingScreenState extends State<LongSittingScreen> {
  final MenuService _menuService = MenuService();
  final UserMenu _userMenu = UserMenu();

  bool _isFiltered = false;
  bool _firstLoading = true;
  bool _hasMore = true;
  bool _canRead = false;
  bool _canDelete = false;
  bool _canUpdate = false;
  bool _isLoadMore = false;
  bool _showFab = true;
  bool _menuLoaded = false;
<<<<<<< HEAD
<<<<<<< HEAD

  final ValueNotifier<bool> _deleteLoading = ValueNotifier(false);
=======
>>>>>>> d8439a42 (fix: refactor code)

  final ValueNotifier<bool> _deleteLoading = ValueNotifier(false);
=======
>>>>>>> ceebe357 (fix: fetch list process)

  final ValueNotifier<bool> _deleteLoading = ValueNotifier(false);

  final List<dynamic> _dataList = [];
  String _search = '';
  Map<String, String> params = {'search': '', 'page': '0'};

  Timer? _debounce;

  String dariTanggal = '';
  String sampaiTanggal = '';

  @override
  void initState() {
    super.initState();

    params = {
      'search': _search,
      'page': '0',
      'start_date': '',
      'end_date': '',
    };

    _intializeMenus();
  }

  bool _checkIsFiltered() {
    final filterKeys = [
      'status',
      'user_id',
      'start_date',
      'end_date',
    ];

    for (var key in filterKeys) {
      if (params[key] != null && params[key]!.isNotEmpty) {
        return true;
      }
    }

    return false;
  }

  Future<void> _intializeMenus() async {
    await _menuService.handleFetchMenu(context);
    await _userMenu.handleLoadMenu();

    if (!mounted) return;

    setState(() {
      _canRead = _userMenu.checkMenu('Long Slitting', 'read');
      _canDelete = _userMenu.checkMenu('Long Slitting', 'delete');
      _canUpdate = _userMenu.checkMenu('Long Slitting', 'update');

      _menuLoaded = true;

      if (_canRead) {
        _loadMore();
      }
    });
  }

  Future<void> _handleSearch(String value) async {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(Duration(milliseconds: 500), () {
      setState(() {
        _search = value;
        params['search'] = value;
        params['page'] = '0';
      });
      _loadMore();
    });
  }

  Future<void> _handleFilter(key, value) async {
    setState(() {
      params['page'] = '0';
      if (value.toString() != '') {
        params[key.toString()] = value.toString();
      } else {
        params.remove(key.toString());
      }
    });

    _isFiltered = _checkIsFiltered();

    _loadMore();
  }

  Future<void> _loadMore() async {
    if (params['page'] == '0') {
      setState(() {
        _dataList.clear();
        _firstLoading = true;
        _hasMore = true;
      });
    }

    String newPage = (int.parse(params['page']!) + 1).toString();
    setState(() {
      params['page'] = newPage;
    });

    await Provider.of<LongSittingService>(context, listen: false)
        .getDataList(context, params);

    List<dynamic> loadData =
        Provider.of<LongSittingService>(context, listen: false).items;

    if (loadData.isEmpty) {
      setState(() {
        _firstLoading = false;
        _hasMore = false;
      });
    } else {
      setState(() {
        _dataList.addAll(loadData);
        _firstLoading = false;
      });
    }
  }

  _refetch() {
    _debounce?.cancel();
    setState(() {
      _search = '';
      dariTanggal = '';
      sampaiTanggal = '';
      _isFiltered = false;

      params = {
        'search': '',
        'page': '0',
        'start_date': '',
        'end_date': '',
      };
    });

    _loadMore();
  }

  Future<void> _openProcessDetail(
    dynamic item, {
    bool openUpdateOnStart = false,
  }) async {
    final value = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LongSittingDetail(
          id: item['id'].toString(),
          no: item['ls_no'].toString(),
          canDelete: _canDelete,
          canUpdate: _canUpdate,
<<<<<<< HEAD
<<<<<<< HEAD
=======
          openUpdateOnStart: openUpdateOnStart,
>>>>>>> 993ef462 (fix: card navigate to update (#16))
=======
>>>>>>> 41d0decb (fix: index dyeing - long slitting)
        ),
      ),
    );

    if (value == true) {
      _refetch();
    }
  }

  Future<void> _handleDeleteItem(dynamic item) async {
    if (item['can_delete'] == false) {
      await showAlertDialog(
        context: context,
        title: 'Tidak Bisa Hapus',
        message:
            'Proses tidak bisa dihapus karena sudah diproses di proses selanjutnya.',
      );
      return;
    }

    showConfirmationDialog(
      context: context,
      title: 'Hapus Data',
      message: 'Apakah Anda yakin ingin menghapus proses?',
      isLoading: _deleteLoading,
      buttonBackground: CustomTheme().buttonColor('danger'),
      onConfirm: () async {
        try {
          final message =
              await Provider.of<LongSittingService>(context, listen: false)
                  .deleteItem(context, item['id'].toString(), _deleteLoading);

          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }

          await showAlertDialog(
            context: context,
            title: 'Long Slitting Deleted',
            message: message,
          );
          _refetch();
        } catch (e) {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }

          await showAlertDialog(
            context: context,
            title: 'Error',
            message: e.toString(),
          );
        }
      },
    );
  }

  @override
  void dispose() {
    super.dispose();
    _debounce?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: Color(0xFFf9fafc),
        appBar: CustomAppBar(
          title: 'Long Slitting',
          onReturn: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            } else {
              Navigator.pushReplacementNamed(context, '/dashboard');
            }
          },
        ),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> d8439a42 (fix: refactor code)
=======
>>>>>>> ceebe357 (fix: fetch list process)
        body: !_menuLoaded
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : SafeArea(
                child: NotificationListener(
                  onNotification: (notification) {
                    if (notification is UserScrollNotification) {
                      if (notification.direction == ScrollDirection.reverse) {
                        if (_showFab) {
                          setState(() => _showFab = false);
                        }
                      } else if (notification.direction ==
                          ScrollDirection.forward) {
                        if (!_showFab) {
                          setState(() => _showFab = true);
                        }
                      }
                    }
                    return false;
                  },
                  child: ProcessList(
                    fetchData: (params) async {
                      final service = Provider.of<LongSittingService>(context,
                          listen: false);
                      await service.getDataList(context, params);
                      return service.items;
                    },
                    isLoadMore: _isLoadMore,
                    canRead: _canRead,
                    itemBuilder: (item) => ItemProcessCard(
                      label: 'No. Long Slitting',
                      item: item,
                      titleKey: 'ls_no',
                      subtitleKey: 'work_orders',
                      subtitleField: 'wo_no',
<<<<<<< HEAD
                      canUpdate: _canUpdate,
                      canDelete: _canDelete,
<<<<<<< HEAD
<<<<<<< HEAD
=======
                      itemField: ItemField.get,
                      nestedField: ItemField.nested,
>>>>>>> ceebe357 (fix: fetch list process)
                    ),
                    onItemTap: (context, item) {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LongSittingDetail(
                              id: item['id'].toString(),
                              no: item['ls_no'].toString(),
                              canDelete: _canDelete,
                              canUpdate: _canUpdate,
                            ),
                          )).then((value) {
                        if (value == true) {
                          _refetch();
                        } else {
                          return null;
                        }
                      });
<<<<<<< HEAD
=======
                      onUpdate: () => _openProcessDetail(
                        item,
                        openUpdateOnStart: true,
                      ),
                      onDelete: () => _handleDeleteItem(item),
                    ),
                    onItemTap: (context, item) {
                      _openProcessDetail(
                        item,
                        openUpdateOnStart: item['status'] == 'Diproses',
                      );
>>>>>>> d8439a42 (fix: refactor code)
=======
                    ),
                    onItemTap: (context, item) {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LongSittingDetail(
                              id: item['id'].toString(),
                              no: item['ls_no'].toString(),
                              canDelete: _canDelete,
                              canUpdate: _canUpdate,
                            ),
                          )).then((value) {
                        if (value == true) {
                          _refetch();
                        } else {
                          return null;
                        }
                      });
>>>>>>> 6f05bd35 (merge to fase 2  (#27))
                    },
                    filterWidget: ListFilter(
                      params: params,
                      onHandleFilter: _handleFilter,
=======
                    },
                    filterWidget: ListFilter(
                      title: 'Filter',
                      params: params,
                      onHandleFilter: _handleFilter,
                      onSubmitFilter: () {
                        _submitFilter();
                      },
>>>>>>> ceebe357 (fix: fetch list process)
                      dariTanggal: dariTanggal,
                      sampaiTanggal: sampaiTanggal,
                    ),
                    firstLoading: _firstLoading,
                    isFiltered: _isFiltered,
                    hasMore: _hasMore,
                    handleLoadMore: _loadMore,
                    handleRefetch: _refetch,
                    handleSearch: _handleSearch,
                    dataList: _dataList,
                  ),
<<<<<<< HEAD
<<<<<<< HEAD
                ),
              ),
=======
        body: SafeArea(
          child: NotificationListener(
            onNotification: (notification) {
              if (notification is UserScrollNotification) {
                if (notification.direction == ScrollDirection.reverse) {
                  if (_showFab) {
                    setState(() => _showFab = false);
                  }
                } else if (notification.direction == ScrollDirection.forward) {
                  if (!_showFab) {
                    setState(() => _showFab = true);
                  }
                }
              }
              return false;
            },
            child: ProcessList(
              fetchData: (params) async {
                final service =
                    Provider.of<LongSittingService>(context, listen: false);
                await service.getDataList(context, params);
                return service.items;
              },
              isLoadMore: _isLoadMore,
              canRead: _canRead,
              itemBuilder: (item) => ItemProcessCard(
                label: 'No. Long Slitting',
                item: item,
                titleKey: 'ls_no',
                subtitleKey: 'work_orders',
                subtitleField: 'wo_no',
                itemField: ItemField.get,
                nestedField: ItemField.nested,
                canUpdate: _canUpdate,
                canDelete: _canDelete,
                onUpdate: () => _openProcessDetail(
                  item,
                  openUpdateOnStart: true,
=======
>>>>>>> d8439a42 (fix: refactor code)
                ),
              ),
<<<<<<< HEAD
              onItemTap: (context, item) {
                _openProcessDetail(
                  item,
                  openUpdateOnStart: item['status'] == 'Diproses',
                );
              },
              filterWidget: ListFilter(
                title: 'Filter',
                params: params,
                onHandleFilter: _handleFilter,
                onSubmitFilter: () {
                  _submitFilter();
                },
                dariTanggal: dariTanggal,
                sampaiTanggal: sampaiTanggal,
              ),
              firstLoading: _firstLoading,
              isFiltered: _isFiltered,
              hasMore: _hasMore,
              handleLoadMore: _loadMore,
              handleRefetch: _refetch,
              handleSearch: _handleSearch,
              dataList: _dataList,
            ),
          ),
        ),
>>>>>>> 993ef462 (fix: card navigate to update (#16))
=======
>>>>>>> d8439a42 (fix: refactor code)
=======
                ),
              ),
>>>>>>> ceebe357 (fix: fetch list process)
        floatingActionButton: AnimatedSlide(
          duration: Duration(milliseconds: 200),
          offset: _showFab ? Offset.zero : Offset(0, 1),
          child: AnimatedOpacity(
            duration: Duration(milliseconds: 200),
            opacity: _showFab ? 1 : 0,
            child: CustomFloatingButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      final actions = [
                        DialogActionItem(
                          icon: Icons.add_outlined,
                          iconColor: CustomTheme().buttonColor('primary'),
                          title: 'Mulai Long Slitting',
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => CreateLongSitting(),
                              ),
                            );
                          },
                        ),
                        DialogActionItem(
                          icon: Icons.task_alt_outlined,
                          iconColor: CustomTheme().buttonColor('warning'),
                          title: 'Selesai Long Slitting',
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => FinishLongSitting(),
                              ),
                            );
                          },
                        ),
                      ];
                      return ActionDialog(actions: actions);
                    },
                  );
                },
                icon: Icon(
                  Icons.add,
                  color: Colors.white,
                  size: 72,
                )),
          ),
        ),
      ),
    );
  }
}
