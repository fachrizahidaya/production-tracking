import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:textile_tracking/components/master/container/template.dart';
import 'package:textile_tracking/components/master/form/select_form.dart';
import 'package:textile_tracking/helpers/result/show_select_dialog.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';
import 'package:textile_tracking/screens/update/process/machine_edit.dart';
import 'package:textile_tracking/services/machine.dart';

class Machine extends StatefulWidget {
  final data;
  final label;
  final form;
  final service;
  final fetchMachine;
  final getMachineOptions;

  const Machine(
      {super.key,
      this.label,
      this.form,
      this.service,
      this.fetchMachine,
      this.getMachineOptions,
      this.data});

  @override
  State<Machine> createState() => _MachineState();
}

class _MachineState extends State<Machine> {
  bool _isFetchingMachine = false;
  List<dynamic> _machineOptions = [];
  final List<Map<String, dynamic>> _newMachines = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadMachineOptions());
  }

  Future<void> _loadMachineOptions() async {
    if (widget.fetchMachine == null || widget.getMachineOptions == null) return;
    final currentMachineIds =
        List<dynamic>.from(widget.form['machine_ids'] ?? []);
    if (_isMultiSelect) widget.form['machine_ids'] = <dynamic>[];
    setState(() => _isFetchingMachine = true);
    try {
      await widget.fetchMachine(
        widget.service,
        currentMachineIds,
      );
      final options = widget.getMachineOptions(widget.service);
      if (!mounted) return;
      setState(() => _machineOptions = List<dynamic>.from(options ?? []));
    } finally {
      if (mounted) setState(() => _isFetchingMachine = false);
    }
  }

  String _getMachineStatus(dynamic machineId) {
    final option = _machineOptions.firstWhere(
      (item) => item['value'].toString() == machineId.toString(),
      orElse: () => null,
    );
    if (option != null && option['status'] != null) {
      return option['status'].toString();
    }
    try {
      final service = Provider.of<MachineMasterService>(context, listen: false);
      final machine = service.items.firstWhere(
        (item) => item.id.toString() == machineId.toString(),
      );
      return machine.status ?? 'Tersedia';
    } catch (_) {
      return 'Tersedia';
    }
  }

  bool get _isMultiSelect => const [
        'Dyeing',
        'Press',
        'Tumbler',
        'Long Slitting',
        'Long Hemming',
        'Cross Cutting',
        'Sewing',
      ].contains(widget.label);

  Future<Map<String, dynamic>?> _selectMachine() async {
    Map<String, dynamic>? selectedMachine;
    await showSelectDialog(
      context: context,
      title: 'Mesin',
      isFetching: _isFetchingMachine,
      option: _machineOptions,
      selected:
          _isMultiSelect ? '' : widget.form['machine_id']?.toString() ?? '',
      handleChangeValue: (selected) {
        selectedMachine = {
          'id': selected['value'],
          'name': selected['label'],
          'code': selected['code'],
          'status': selected['status'] ?? 'Tersedia',
        };
        if (!_isMultiSelect) {
          setState(() {
            widget.form['machine_id'] = selected['value'].toString();
            widget.form['nama_mesin'] = selected['label'].toString();
          });
        }
      },
    );
    return _isMultiSelect ? selectedMachine : null;
  }

  void _syncNewMachineIds() {
    widget.form['machine_ids'] = _newMachines
        .map((item) => item['machine']?['id'])
        .where((id) => id != null)
        .toList();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return TemplateCard(
      title: 'Mesin',
      icon: Icons.local_laundry_service_outlined,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_isMultiSelect)
            MachineEditSection(
              data: widget.data,
              form: widget.form,
              getMachineStatus: _getMachineStatus,
              handleSelectMachine: _selectMachine,
              newMachines: _newMachines,
              onMachineChanged: _syncNewMachineIds,
            )
          else
            SelectForm(
              label: 'Mesin',
              onTap: _selectMachine,
              selectedLabel: widget.form['nama_mesin'] ?? '',
              selectedValue: widget.form['machine_id'].toString(),
              required: false,
            ),
        ].separatedBy(CustomTheme().vGap('lg')),
      ),
    );
  }
}
