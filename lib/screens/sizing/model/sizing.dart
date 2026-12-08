// ignore_for_file: non_constant_identifier_names

import 'package:textile_tracking/helpers/service/base_crud_service.dart';

class Sizing {
  final int? id;
  final String? sizingNo;
  final int? machineId;

  final orderBeamId;
  final yarnQty;
  final length;
  final section;
  final notes;
  final panjangGulungan;
  final attachments;
  final machines;
  final machine_ids;

  Sizing(
      {this.id,
      this.sizingNo,
      this.machineId,
      this.length,
      this.orderBeamId,
      this.section,
      this.yarnQty,
      this.notes,
      this.panjangGulungan,
      this.attachments,
      this.machine_ids,
      this.machines});

  factory Sizing.fromJson(Map<String, dynamic> json) {
    return Sizing(
      id: json['id'],
      sizingNo: json['sizing_no'],
      machineId: json['machine_id'],
      orderBeamId: json['order_beam_id'],
      yarnQty: json['yarn_qty'],
      notes: json['notes'],
      length: json['length'],
      section: json['section'],
      panjangGulungan: json['roll_length'],
      machines: json['machines'] ?? [],
      machine_ids: json['machine_ids'] ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{
      'id': id,
      'sizing_no': sizingNo,
      'machine_id': machineId,
      'order_beam_id': orderBeamId,
      'yarn_qty': yarnQty,
      'notes': notes,
      'length': length,
      'section': section,
      'roll_length': panjangGulungan,
      'machines': machines,
      'machine_ids': machine_ids,
    };

    data.removeWhere((key, value) => value == null);

    return data;
  }
}

class SizingService extends BaseCrudService<Sizing> {
  SizingService()
      : super(
          endpoint: 'sizings',
          fromJson: (json) => Sizing.fromJson(json),
          toJson: (item) => item.toJson(),
        );
}
