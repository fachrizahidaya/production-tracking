// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:textile_tracking/helpers/result/show_alert_dialog.dart';
import 'package:textile_tracking/helpers/util/bold_message.dart';
import 'package:textile_tracking/screens/warping/create/create_form.dart';
import 'package:textile_tracking/screens/warping/create/create_warping_process.dart';
import 'package:textile_tracking/screens/warping/model/warping.dart';

class CreateWarping extends StatelessWidget {
  const CreateWarping({super.key});

  Future<void> _submitToService(
      BuildContext context, Map<String, dynamic> form, isLoading) async {
    final warping = Warping(
      orderBeamId: int.tryParse(
        (form['order_beam_id'] ?? form['order_greige_id'])?.toString() ?? '',
      ),
      notes: form['notes']?.toString() ?? '',
      machine_ids: (form['machines'] as List?)
          ?.map((e) => int.tryParse(e['value'].toString()))
          .where((e) => e != null)
          .cast<int>()
          .toList(),
    );

    final message = await Provider.of<WarpingService>(context, listen: false)
        .addItem(context, warping, isLoading);

    Navigator.pushNamedAndRemoveUntil(context, '/warpings', (route) => false);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      showAlertDialog(
          context: context,
          title: 'Warping Dimulai',
          child: buildBoldMessage(
            message: message,
            prefix: "WRP",
          ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return CreateWarpingProcess(
      title: 'Mulai Warping',
      handleSubmitToService: _submitToService,
      formPageBuilder: (context, id, processId, data, form, handleSubmit) {
        return CreateForm(
          id: id,
          data: data,
          processId: processId,
          form: form,
          handleSubmit: handleSubmit,
        );
      },
    );
  }
}
