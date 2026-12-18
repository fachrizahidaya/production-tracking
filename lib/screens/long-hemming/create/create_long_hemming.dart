// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:textile_tracking/helpers/result/show_alert_dialog.dart';
import 'package:textile_tracking/helpers/util/bold_message.dart';
import 'package:textile_tracking/screens/create/index.dart';
import 'package:textile_tracking/screens/long-hemming/model/long_hemming.dart';
import 'package:textile_tracking/screens/long-hemming/create/create_long_hemming_manual.dart';

class CreateLongHemming extends StatelessWidget {
  const CreateLongHemming({super.key});

  Future<void> _submitToService(
      BuildContext context, Map<String, dynamic> form, isLoading) async {
    final longHemming = LongHemming(
        wo_id: form['wo_id'] != null
            ? int.tryParse(form['wo_id'].toString())
            : null,
        machine_id: form['machine_id'] != null
            ? int.tryParse(form['machine_id'].toString())
            : null,
        machine_ids: (form['machines'] as List?)
            ?.map((e) => int.tryParse(e['value'].toString()))
            .where((e) => e != null)
            .cast<int>()
            .toList(),
        notes: form['notes'],
        status: form['status'],
        start_time: form['start_time'],
        end_time: form['end_time'],
        start_by_id: form['start_by_id'] != null
            ? int.tryParse(form['start_by_id'].toString())
            : null,
        end_by_id: form['end_by_id'],
        attachments: form['attachments'],
        semifinished_products: form['semifinished_products'] ?? [],
        items: form['items'] ?? []);

    final message =
        await Provider.of<LongHemmingService>(context, listen: false)
            .addItem(context, longHemming, isLoading);

    Navigator.pushNamedAndRemoveUntil(
        context, '/long-hemmings', (route) => false);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      showAlertDialog(
          context: context,
          title: 'Long Hemming Dimulai',
          child: buildBoldMessage(
            message: message,
            prefix: "LHM",
          ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return CreateProcess(
      title: 'Mulai Long Hemming',
      label: 'Long Hemming',
      handleSubmitToService: _submitToService,
      formPageBuilder: (context, id, processId, data, form, handleSubmit) {
        return CreateLongHemmingManual(
          id: id,
          data: data,
          form: form,
          processId: processId,
          handleSubmit: handleSubmit,
          fetchWorkOrder: (service) => service.fetchLongHemmingOptions(id),
        );
      },
      fetchWorkOrder: (service) => service.fetchLongHemmingOptions(),
      getWorkOrderOptions: (service) => service.dataListOption,
    );
  }
}
