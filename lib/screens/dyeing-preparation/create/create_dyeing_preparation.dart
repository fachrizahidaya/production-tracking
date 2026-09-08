// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:textile_tracking/helpers/result/show_alert_dialog.dart';
import 'package:textile_tracking/helpers/util/bold_message.dart';
import 'package:textile_tracking/screens/dyeing-preparation/create/create_form.dart';
import 'package:textile_tracking/screens/dyeing-preparation/create/create_dyeing_preparation_process.dart';
import 'package:textile_tracking/screens/dyeing-preparation/model/dyeing_preparation.dart';

class CreateDyeingPreparation extends StatelessWidget {
  const CreateDyeingPreparation({super.key});

<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 4fb34730 (fix: persiapan dyeing buat ddan edit)
  List<Map<String, dynamic>> _mapCreateItems(dynamic items) {
    return List<dynamic>.from(items ?? []).map<Map<String, dynamic>>((rawItem) {
      final item = Map<String, dynamic>.from(rawItem);
      final workOrderItemId = item.remove('work_order_item_id');

      return {
        ...item,
        'wo_item_id': item['wo_item_id'] ?? workOrderItemId,
      };
    }).toList();
  }

<<<<<<< HEAD
=======
>>>>>>> aaa92328 (feat: persiapan dyeing)
=======
>>>>>>> 4fb34730 (fix: persiapan dyeing buat ddan edit)
  Future<void> _submitToService(
      BuildContext context, Map<String, dynamic> form, isLoading) async {
    final dyeingPreparation = DyeingPreparation(
      woId: int.tryParse(form['wo_id']?.toString() ?? ''),
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
=======
>>>>>>> 4fb34730 (fix: persiapan dyeing buat ddan edit)
      items: _mapCreateItems(form['items']),
      notes: form['notes']?.toString() ?? '',
      attachments: form['attachments'],
=======
>>>>>>> aaa92328 (feat: persiapan dyeing)
=======
      items: form['items'] ?? [],
      notes: form['notes']?.toString() ?? '',
<<<<<<< HEAD
>>>>>>> 0c42bb91 (feat: buat persiapan dyeing)
=======
      attachments: form['attachments'],
>>>>>>> ac275d71 (fix: attachment for dyeing preparation)
    );

    final message =
        await Provider.of<DyeingPreparationService>(context, listen: false)
<<<<<<< HEAD
<<<<<<< HEAD
            .createPreparation(context, dyeingPreparation, isLoading);
=======
            .addItem(context, dyeingPreparation, isLoading);
>>>>>>> aaa92328 (feat: persiapan dyeing)
=======
            .createPreparation(context, dyeingPreparation, isLoading);
>>>>>>> 4fb34730 (fix: persiapan dyeing buat ddan edit)

    Navigator.pushNamedAndRemoveUntil(
        context, '/dyeing-preparations', (route) => false);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      showAlertDialog(
          context: context,
          title: 'Persiapan Dyeing Dimulai',
          child: buildBoldMessage(
            message: message,
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
            prefix: "PD",
=======
            prefix: "PDP",
>>>>>>> aaa92328 (feat: persiapan dyeing)
=======
            prefix: "PRE",
>>>>>>> 0c42bb91 (feat: buat persiapan dyeing)
=======
            prefix: "PD",
>>>>>>> e4d5800d (fix: buat persiapan dyeing)
          ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return CreateDyeingPreparationProcess(
      title: 'Buat Persiapan Dyeing',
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
