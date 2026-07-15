<<<<<<< HEAD
<<<<<<< HEAD
// ignore_for_file: use_build_context_synchronously, unused_element, unused_element_parameter

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:textile_tracking/components/detail/greige_process_detail_list.dart';
import 'package:textile_tracking/components/master/appbar/custom_app_bar.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/result/show_alert_dialog.dart';
import 'package:textile_tracking/helpers/result/show_confirmation_dialog.dart';
import 'package:textile_tracking/models/option/option_greige_order.dart';
import 'package:textile_tracking/screens/warping/detail/edit_warping.dart';
=======
=======
// ignore_for_file: use_build_context_synchronously

>>>>>>> 12b70b7f (fix: mulai weaving)
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:textile_tracking/helpers/result/show_alert_dialog.dart';
import 'package:textile_tracking/helpers/util/bold_message.dart';
import 'package:textile_tracking/screens/detail/%5Bprocess_id%5D.dart';
>>>>>>> 7fd183df (feat: create and finish warping, weaving)
import 'package:textile_tracking/screens/warping/model/warping.dart';

class WarpingDetailScreen extends StatefulWidget {
  final id;
  final no;
<<<<<<< HEAD
<<<<<<< HEAD
  final canDelete;
  final canUpdate;
  final bool openUpdateOnStart;

  const WarpingDetailScreen({
    super.key,
    this.id,
    this.no,
    this.canDelete,
    this.canUpdate,
    this.openUpdateOnStart = false,
  });
=======

  const WarpingDetailScreen({super.key, this.id, this.no});
>>>>>>> 7fd183df (feat: create and finish warping, weaving)
=======
  final canDelete;
  final canUpdate;
  final bool openUpdateOnStart;

  const WarpingDetailScreen(
      {super.key,
      this.id,
      this.no,
      this.canDelete,
      this.canUpdate,
      this.openUpdateOnStart = false});
>>>>>>> 12b70b7f (fix: mulai weaving)

  @override
  State<WarpingDetailScreen> createState() => _WarpingDetailScreenState();
}

class _WarpingDetailScreenState extends State<WarpingDetailScreen> {
<<<<<<< HEAD
  final ValueNotifier<bool> _deleteLoading = ValueNotifier(false);
  bool _isLoading = true;
  String? _errorMessage;
  final OptionGreigeOrderService _greigeOrderService =
      OptionGreigeOrderService();

  Map<String, dynamic> _greigeOrder = {};
  Map<String, dynamic> _data = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchDetail();
    });
  }

  @override
  void dispose() {
    _deleteLoading.dispose();
    super.dispose();
  }

  Future<void> _fetchDetail() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final warpingService =
          Provider.of<WarpingService>(context, listen: false);

      await warpingService.getDataView(context, widget.id);

      final detail = _detailData(warpingService.dataView);

      final orderGreige = detail['order_greige'] is Map
          ? Map<String, dynamic>.from(detail['order_greige'])
          : <String, dynamic>{};

      final orderGreigeId = orderGreige['id'];

      if (orderGreigeId != null) {
        await _greigeOrderService.getDataView(orderGreigeId.toString());

        final response = _greigeOrderService.dataView;
        final fetchedOrderGreige = response['data'] is Map<String, dynamic>
            ? Map<String, dynamic>.from(response['data'])
            : Map<String, dynamic>.from(response);

        // Keep fields returned by the warping detail response, such as
        // order_greige.warping_type, when the second endpoint omits them.
        _greigeOrder = Map<String, dynamic>.from(orderGreige);
        fetchedOrderGreige.forEach((key, value) {
          if (value != null) _greigeOrder[key] = value;
        });
      } else {
        _greigeOrder = {};
      }
      setState(() {
        _data = detail;

        if (_greigeOrder.isNotEmpty) {
          _data['order_greige'] = _greigeOrder;
        }

        _isLoading = false;
      });
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      if (mounted && _isLoading) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Map<String, dynamic> _detailData(Map<String, dynamic> response) {
    final data = response['data'];
    if (data is Map<String, dynamic>) return data;
    return response;
  }

  Future _handleDelete(dynamic _) async {
    final data = _data;

    final hasDeletePermission = widget.canDelete == true;
    final canDeleteItem = data['can_delete'] != false;

    if (!hasDeletePermission || !canDeleteItem) {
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
      message: 'Apakah Anda yakin ingin menghapus proses warping?',
      isLoading: _deleteLoading,
      buttonBackground: CustomTheme().buttonColor('danger'),
      onConfirm: () async {
        try {
          final message =
              await Provider.of<WarpingService>(context, listen: false)
                  .deleteItem(
            context,
            widget.id.toString(),
            _deleteLoading,
          );

          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }

          await showAlertDialog(
            context: context,
            title: 'Warping Dihapus',
            message: message,
          );

          if (mounted) {
            Navigator.pop(context, true);
          }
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
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: CustomAppBar(
          title: 'Detail Proses Warping',
          onReturn: () => Navigator.pop(context),
          handleDelete: _handleDelete,
          handleUpdate: () async {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => EditWarpingScreen(
                  id: widget.id,
                ),
              ),
            );

            if (!mounted) return;

            if (result == true) {
              Navigator.pop(context, true);
            }
          },
          id: widget.id,
          updateStatus:
              widget.canUpdate == true && (_data['can_update'] != false),
          deleteStatus:
              widget.canDelete == true && (_data['can_delete'] != false),
          label: 'Warping',
        ),
        backgroundColor: const Color(0xFFF7F8FA),
        body: SafeArea(
          child: Consumer<WarpingService>(
            builder: (context, service, _) {
              if (_isLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (_errorMessage != null) {
                return _ErrorView(
                  message: _errorMessage!,
                  onRetry: _fetchDetail,
                );
              }

              final data = Map<String, dynamic>.from(
                _detailData(service.dataView),
              );

              if (_greigeOrder.isNotEmpty) {
                data['order_greige'] = _greigeOrder;
              }
              return GreigeProcessDetailList(
                data: data,
                processName: 'Warping',
                processNoKey: 'warping_no',
                withMultiMachine: true,
                withBrokenYarns: true,
                onRefresh: _fetchDetail,
                canDelete: widget.canDelete,
                canUpdate: widget.canUpdate,
                onDelete: () => _handleDelete(data),
                onEdit: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => EditWarpingScreen(
                        id: widget.id,
                      ),
                    ),
                  );

                  if (!mounted) return;

                  if (result == true) {
                    Navigator.pop(context, true);
                  }
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, size: 42, color: Colors.red.shade400),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade700),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: onRetry,
              child: const Text('Coba Lagi'),
            ),
          ],
        ),
      ),
    );
  }
}
=======
  final WarpingService _warpingService = WarpingService();

  @override
  Widget build(BuildContext context) {
    return ProcessDetail<Warping>(
      id: widget.id,
      no: widget.no,
      label: 'Warping',
      prefix: 'WAR',
      isMultiMachine: false,
      service: Provider.of<WarpingService>(context, listen: false),
      handleUpdateService: (context, id, item, isLoading) =>
          Provider.of<WarpingService>(context, listen: false)
              .updateItem(context, id, item, isLoading),
      handleDeleteService: (context, id, isLoading) =>
          Provider.of<WarpingService>(context, listen: false)
              .deleteItem(context, id, isLoading),
      modelBuilder: (form, data) => Warping(
        notes: form['notes'] ?? data['notes'],
        attachments: [
          ...List<Map<String, dynamic>>.from(data['attachments'] ?? []),
          ...List<Map<String, dynamic>>.from(form['attachments'] ?? []),
        ],
      ),
      canDelete: widget.canDelete,
      canUpdate: widget.canUpdate,
      openUpdateOnStart: widget.openUpdateOnStart,
      route: '/warping',
      fetchMachine: (service, _) => service.fetchOptionsWarping(),
      getMachineOptions: (service) => service.dataListOption,
      withItemGrade: false,
      withMaklon: false,
      forDyeing: false,
      idProcess: 'warping_id',
      processService: _warpingService,
      forPacking: false,
      fetchFinish: (service) => service.fetchWarpingFinishOptions(),
      handleSubmitToService: (context, id, form, isLoading) async {
        final warping = Warping(
          notes: form['notes'],
          attachments: form['attachments'],
        );

        final message =
            await Provider.of<WarpingService>(context, listen: false)
                .finishItem(context, id, warping, isLoading);

        Navigator.pushNamedAndRemoveUntil(context, '/warping', (_) => false);

        WidgetsBinding.instance.addPostFrameCallback((_) {
          showAlertDialog(
              context: context,
              title: 'Warping Selesai',
              child: buildBoldMessage(
                message: message,
                prefix: "WAR",
              ));
        });
      },
    );
  }
}
>>>>>>> 7fd183df (feat: create and finish warping, weaving)
