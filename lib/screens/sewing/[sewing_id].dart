// ignore_for_file: file_names, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:textile_tracking/helpers/result/show_alert_dialog.dart';
import 'package:textile_tracking/helpers/util/bold_message.dart';
import 'package:textile_tracking/screens/sewing/model/sewing.dart';
import 'package:textile_tracking/screens/detail/%5Bprocess_id%5D.dart';

class SewingDetail extends StatefulWidget {
  final String id;
  final String no;
  final canDelete;
  final canUpdate;
  final bool openUpdateOnStart;

  const SewingDetail(
      {super.key,
      required this.id,
      required this.no,
      this.canDelete,
      this.canUpdate,
      this.openUpdateOnStart = false});

  @override
  State<SewingDetail> createState() => _SewingDetailState();
}

class _SewingDetailState extends State<SewingDetail> {
  final SewingService _sewingService = SewingService();

  @override
  Widget build(BuildContext context) {
    return ProcessDetail<Sewing>(
      id: widget.id,
      no: widget.no,
      label: 'Sewing',
      prefix: 'SEW',
      isMultiMachine: true,
      service: Provider.of<SewingService>(context, listen: false),
      handleUpdateService: (context, id, item, isLoading) =>
          Provider.of<SewingService>(context, listen: false)
              .updateItem(context, id, item, isLoading),
      handleDeleteService: (context, id, isLoading) =>
          Provider.of<SewingService>(context, listen: false)
              .deleteItem(context, id, isLoading),
      modelBuilder: (form, data) => Sewing(
          wo_id: int.tryParse(form['wo_id']?.toString() ?? ''),
          unit_id: form['item_unit_id'] != null
              ? int.tryParse(form['item_unit_id'].toString())
              : 1,
          weight_unit_id: form['weight_unit_id'] != null
              ? int.tryParse(form['weight_unit_id'].toString())
              : 1,
          length_unit_id: form['length_unit_id'] != null
              ? int.tryParse(form['length_unit_id'].toString())
              : 1,
          width_unit_id: form['width_unit_id'] != null
              ? int.tryParse(form['width_unit_id'].toString())
              : 1,
          machine_id: int.tryParse(form['machine_id']?.toString() ?? ''),
          qty: form['item_qty'] ?? '0',
          weight: form['weight'] ?? '0',
          width: form['width'] ?? '0',
          length: form['length'] ?? '0',
          notes: form['notes'] ?? data['notes'],
          attachments: [
            ...List<Map<String, dynamic>>.from(data['attachments'] ?? []),
            ...List<Map<String, dynamic>>.from(form['attachments'] ?? []),
          ],
          machine_ids: form['machine_ids'],
          machines: form['machines'],
          maklon: form['maklon'],
          maklon_name: form['maklon_name'],
          greige_item_id:
              int.tryParse(form['greige_item_id']?.toString() ?? ''),
          semifinished_products: form['semifinished_products'],
          items: form['items']),
      canDelete: widget.canDelete,
      canUpdate: widget.canUpdate,
      openUpdateOnStart: widget.openUpdateOnStart,
      route: '/sewings',
      fetchMachine: (service, currentMachineIds) => service.fetchOptionsSewing(
        currentMachineIds: currentMachineIds,
      ),
      getMachineOptions: (service) => service.dataListOption,
      withItemGrade: false,
      withQtyAndWeight: true,
      withMaklon: true,
      onlySewing: true,
      forDyeing: false,
      forSewing: true,
      idProcess: 'sewing_id',
      processService: _sewingService,
      forPacking: false,
      fetchFinish: (service) => service.fetchSewingFinishOptions(),
      handleSubmitToService: (context, id, form, isLoading) async {
        final sewing = Sewing(
          wo_id: int.tryParse(form['wo_id']?.toString() ?? ''),
          machine_id: int.tryParse(form['machine_id']?.toString() ?? ''),
          unit_id: int.tryParse(form['item_unit_id']?.toString() ?? '1'),
          weight_unit_id:
              int.tryParse(form['weight_unit_id']?.toString() ?? '2'),
          width_unit_id: int.tryParse(form['width_unit_id']?.toString() ?? '3'),
          length_unit_id:
              int.tryParse(form['length_unit_id']?.toString() ?? '3'),
          qty: form['item_qty'],
          weight: form['weight'],
          width: form['width'],
          length: form['length'],
          notes: form['notes'],
          start_time: form['start_time'],
          end_time: form['end_time'],
          start_by_id: int.tryParse(form['start_by_id']?.toString() ?? ''),
          end_by_id: int.tryParse(form['end_by_id']?.toString() ?? ''),
          attachments: form['attachments'],
          machines: form['machines'] ?? [],
          machine_ids: form['machine_ids'] ?? [],
          maklon: form['maklon'],
          maklon_name: form['maklon_name'],
          greige_item_id:
              int.tryParse(form['greige_item_id']?.toString() ?? ''),
          items: form['items'] ?? [],
          semifinished_products: form['semifinished_products'] ?? [],
        );

        final message = await Provider.of<SewingService>(context, listen: false)
            .finishItem(context, id, sewing, isLoading);

        Navigator.pushNamedAndRemoveUntil(context, '/sewings', (_) => false);

        WidgetsBinding.instance.addPostFrameCallback((_) {
          showAlertDialog(
              context: context,
              title: 'Sewing Selesai',
              child: buildBoldMessage(
                message: message,
                prefix: "SEW",
              ));
        });
      },
    );
  }
}
