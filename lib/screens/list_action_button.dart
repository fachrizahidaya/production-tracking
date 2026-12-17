import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/dialog/action_dialog.dart';
import 'package:textile_tracking/components/master/button/custom_floating_button.dart';

class ListActionButton extends StatefulWidget {
  final bool showFab;
  final List<DialogActionItem> actions;

  const ListActionButton({super.key, required this.showFab, required this.actions});

  @override
  State<ListActionButton> createState() => _ListActionButtonState();
}

class _ListActionButtonState extends State<ListActionButton> {
  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: Duration(milliseconds: 200),
      opacity: widget.showFab ? 1 : 0,
      child: CustomFloatingButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => ActionDialog(actions: widget.actions),
          );
        },
        icon: Icon(
          Icons.add,
          color: Colors.white,
          size: 72,
        ),
      ),
    );
  }
}
