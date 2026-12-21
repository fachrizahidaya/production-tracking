import 'package:flutter/material.dart';
import 'package:textile_tracking/screens/detail/list/tablet/process_info.dart';
import 'package:textile_tracking/screens/detail/list/sorting_detail_grade.dart';
import 'package:textile_tracking/components/master/container/template.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';
import 'package:textile_tracking/screens/detail/list/tablet/attachment.dart';
import 'package:textile_tracking/screens/detail/list/tablet/header.dart';
import 'package:textile_tracking/screens/detail/list/tablet/machine.dart';
import 'package:textile_tracking/screens/detail/list/tablet/material_changes.dart';
import 'package:textile_tracking/screens/detail/list/tablet/material_detail.dart';
import 'package:textile_tracking/screens/detail/list/tablet/material_info.dart';
import 'package:textile_tracking/screens/detail/list/tablet/material_wo.dart';
import 'package:textile_tracking/screens/detail/list/tablet/note.dart';
import 'package:textile_tracking/screens/detail/list/tablet/note_wo.dart';
import 'package:textile_tracking/screens/detail/list/tablet/packing_summary.dart';
import 'package:textile_tracking/screens/detail/list/tablet/rework.dart';
import 'package:textile_tracking/screens/detail/list/tablet/rework_detail.dart';
import 'package:textile_tracking/screens/detail/list/tablet/timeline.dart';
import 'package:textile_tracking/screens/detail/list/tablet/total_sorting.dart';

class TabletLayout extends StatelessWidget {
  final label;
  final data;
  final no;
  final forDyeing;
  final withItemGrade;
  final withQtyAndWeight;

  const TabletLayout(
      {super.key,
      this.data,
      this.label,
      this.no,
      this.forDyeing,
      this.withItemGrade,
      this.withQtyAndWeight = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Header(
          data: data,
          forDyeing: forDyeing,
          label: label,
          no: no,
        ),
        if (label == 'Dyeing' ||
            label == 'Press' ||
            label == 'Tumbler' ||
            label == 'Long Slitting' ||
            label == 'Long Hemming' ||
            label == 'Cross Cutting' ||
            label == 'Sewing')
          _buildInfoCard(
            title: 'Informasi Mesin',
            icon: Icons.local_laundry_service_outlined,
            child: Machine(
              data: data,
            ),
          ),
        if (withQtyAndWeight == true ||
            (forDyeing == false &&
                withItemGrade == false &&
                label != 'Dyeing' &&
                label != 'Press' &&
                label != 'Tumbler' &&
                label != 'Stenter' &&
                label != 'Long Slitting' &&
                label != 'Long Hemming' &&
                label != 'Cross Cutting' &&
                label != 'Sewing' &&
                label != 'Embroidery' &&
                label != 'Printing'))
          _buildInfoCard(
            title: 'Informasi Proses',
            icon: Icons.settings_outlined,
            child: ProcessInfo(
              data: data,
              forDyeing: forDyeing,
              label: label,
              withQtyAndWeight: withQtyAndWeight,
            ),
          ),
        if (data['rework'] == true)
          _buildInfoCard(
            title: 'Informasi Rework',
            icon: Icons.replay_outlined,
            child: Rework(
              data: data,
              label: label,
            ),
          ),
        if (data['rework'] == true)
          _buildInfoCard(
            title: 'Detail Rework',
            icon: Icons.build_circle_outlined,
            child: ReworkDetail(
              data: data,
            ),
          ),
        if (label == 'Packing')
          _buildInfoCard(
            title: 'Informasi Packing',
            icon: Icons.inventory_2_outlined,
            child: PackingSummary(
              data: data,
            ),
          ),
        if (label == 'Sorting')
          Padding(
            padding: CustomTheme().padding('card'),
            child: SortingDetailGradeList(sortingData: data),
          ),
        if (label == 'Sorting')
          _buildInfoCard(
            title: 'Total Sortir',
            icon: Icons.attachment_outlined,
            child: TotalSorting(
              data: data,
            ),
          ),
        if ((data['item_changes'] as List? ?? []).isNotEmpty)
          _buildInfoCard(
            title: 'Ganti Material',
            icon: Icons.swap_horiz_outlined,
            child: MaterialChanges(
              data: data,
            ),
          ),
        if ((label == 'Dyeing'))
          _buildInfoCard(
            title: 'Produk Setengah Jadi',
            icon: Icons.inventory_2_outlined,
            child: MaterialInfo(
              data: data,
              label: label,
            ),
          ),
        if (label == 'Long Hemming' ||
            label == 'Cross Cutting' ||
            label == 'Sewing' ||
            label == 'Packing')
          _buildInfoCard(
            title: 'Detail Per Material',
            icon: Icons.scale_outlined,
            child: MaterialDetail(
              data: data,
              label: label,
            ),
          ),
        _buildInfoCard(
          title: 'Material WO',
          icon: Icons.inventory_2_outlined,
          child: MaterialWo(
            data: data,
            label: label,
          ),
        ),
        _buildInfoCard(
          title: 'Catatan $label',
          icon: Icons.note_outlined,
          child: Note(
            data: data,
          ),
        ),
        _buildInfoCard(
          title: 'Lampiran',
          icon: Icons.attachment_outlined,
          child: Attachment(
            data: data,
          ),
        ),
        _buildInfoCard(
          title: 'Catatan Work Order',
          icon: Icons.note_outlined,
          child: NoteWo(
            data: data,
          ),
        ),
        _buildInfoCard(
          title: 'Timeline Proses',
          icon: Icons.timeline_outlined,
          child: Timeline(
            data: data,
          ),
        ),
      ].separatedBy(CustomTheme().vGap('xl')),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Padding(
      padding: CustomTheme().padding('card-detail'),
      child: TemplateCard(
        title: title,
        icon: icon,
        child: child,
      ),
    );
  }
}
