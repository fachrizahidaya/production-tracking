import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/container/template.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';
import 'package:textile_tracking/screens/greige-order/list/greige_info.dart';
import 'package:textile_tracking/screens/greige-order/list/mobile/attachment_list.dart';
import 'package:textile_tracking/screens/greige-order/list/mobile/broken_yarn.dart';
import 'package:textile_tracking/screens/greige-order/list/mobile/header.dart';
import 'package:textile_tracking/screens/greige-order/list/mobile/loom_beam.dart';
import 'package:textile_tracking/screens/greige-order/list/mobile/machine_list.dart';
import 'package:textile_tracking/screens/greige-order/list/mobile/pasang_section.dart';
import 'package:textile_tracking/screens/greige-order/list/mobile/result_info.dart';
import 'package:textile_tracking/screens/greige-order/list/mobile/timeline.dart';
import 'package:textile_tracking/screens/greige-order/list/mobile/yarn_item.dart';
import 'package:textile_tracking/screens/greige-order/list/mobile/note.dart';

class MobileLayout extends StatelessWidget {
  final data;
  final processNoKey;
  final processName;
  final withMultiMachine;
  final withBrokenYarns;
  final withAttachments;
  const MobileLayout(
      {super.key,
      this.data,
      this.processNoKey,
      this.withMultiMachine,
      this.processName,
      this.withAttachments,
      this.withBrokenYarns});

  @override
  Widget build(BuildContext context) {
    Map<String, dynamic> mapValue(dynamic value) {
      if (value is Map<String, dynamic>) return value;
      if (value is Map) return Map<String, dynamic>.from(value);
      return <String, dynamic>{};
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GreigeInfo(data: data),
        Padding(
          padding: CustomTheme().padding('card-detail'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Header(
                data: data,
                processNoKey: processNoKey,
                withMultiMachine: withMultiMachine,
              ),
              if (withMultiMachine)
                _buildSectionCard(
                  title: 'Informasi Mesin',
                  icon: Icons.local_laundry_service_outlined,
                  child: MachineList(data: data),
                ),
              _buildSectionCard(
                title: 'Hasil $processName',
                icon: Icons.account_tree_outlined,
                child: ResultInfo(data: data, processName: processName),
              ),
              if (withBrokenYarns)
                _buildSectionCard(
                  title: 'Benang Putus',
                  icon: Icons.content_cut_outlined,
                  child: BrokenYarn(data: data),
                ),
              if (withAttachments)
                _buildSectionCard(
                  title: 'Lampiran',
                  icon: Icons.attachment_outlined,
                  child: AttachmentList(data: data),
                ),
              PasangSection(data: data),
              _buildSectionCard(
                title: 'Timeline Proses',
                icon: Icons.timeline_outlined,
                child: Timeline(data: data),
              ),
              _buildSectionCard(
                title: 'Catatan $processName',
                icon: Icons.note_outlined,
                child: Note(value: data['notes']),
              ),
              _buildSectionCard(
                title: 'Kebutuhan Benang',
                icon: Icons.layers_outlined,
                child: YarnItem(data: data),
              ),
              _buildSectionCard(
                title: 'Kebutuhan Loom Beam',
                icon: Icons.inventory_2_outlined,
                child: LoomBeam(data: data),
              ),
              _buildSectionCard(
                title: 'Catatan Order Greige',
                icon: Icons.note_alt_outlined,
                child: Note(value: mapValue(data['order_greige'])['notes']),
              ),
            ].separatedBy(CustomTheme().vGap('lg')),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return TemplateCard(
      icon: icon,
      title: title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          child,
        ].separatedBy(CustomTheme().vGap('lg')),
      ),
    );
  }
}
