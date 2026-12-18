// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:textile_tracking/screens/detail/detail_list.dart';
import 'package:textile_tracking/components/master/appbar/custom_app_bar.dart';
import 'package:textile_tracking/components/master/text/no_data.dart';

class Detail extends StatelessWidget {
  final data;
  final isLoading;
  final form;
  final isSubmitting;
  final refetch;
  final no;
  final withItemGrade;
  final withQtyAndWeight;
  final maklon;
  final label;
  final forDyeing;
  final handleDelete;
  final handleRefetch;
  final handleNavigateToUpdate;
  final idProcess;
  final processService;
  final forPacking;
  final fetchFinish;
  final itemGradeOption;
  final fetchItemGrade;
  final getItemGradeOptions;
  final canDelete;

  const Detail(
      {super.key,
      required this.data,
      required this.isLoading,
      required this.form,
      this.isSubmitting,
      this.refetch,
      this.no,
      this.withItemGrade,
      this.withQtyAndWeight,
      this.maklon,
      this.label,
      this.forDyeing,
      this.handleNavigateToUpdate,
      this.handleDelete,
      this.handleRefetch,
      this.idProcess,
      this.processService,
      this.forPacking,
      this.fetchFinish,
      this.itemGradeOption,
      this.fetchItemGrade,
      this.getItemGradeOptions,
      this.canDelete});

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
          title: 'Detail Proses ${label == 'Sorting' ? 'Sortir' : label}',
          onReturn: () => Navigator.pop(context),
          handleDelete: handleDelete,
          handleUpdate: handleNavigateToUpdate,
          id: data['id'],
          updateStatus: data['can_update'],
          deleteStatus: canDelete == true && data['can_delete'] == true,
          label: label,
          isLoading: isLoading,
        ),
        body: SafeArea(
          child: isLoading
              ? Center(
                  child: CircularProgressIndicator(),
                )
              : data.isEmpty
                  ? NoData()
                  : DetailList(
                      data: data,
                      no: no,
                      withItemGrade: withItemGrade,
                      withQtyAndWeight: withQtyAndWeight,
                      label: label,
                      forDyeing: forDyeing,
                      maklon: maklon,
                      onRefresh: handleRefetch,
                      form: form,
                    ),
        ),
      ),
    );
  }
}
