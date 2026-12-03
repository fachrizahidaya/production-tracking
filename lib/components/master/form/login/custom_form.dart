import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';

class CustomForm extends StatefulWidget {
  final String hintText;
  final String? label;
  final bool isPassword;
  final TextEditingController controller;
  final ValueChanged<String>? handleChange;

  const CustomForm({
    super.key,
    required this.hintText,
    this.label,
    this.isPassword = false,
    required this.controller,
    this.handleChange,
  });

  @override
  State<CustomForm> createState() => _CustomFormState();
}

class _CustomFormState extends State<CustomForm> {
  bool _obscureText = true;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  void _handleToggleVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  Widget? renderSuffix() {
    if (!widget.isPassword) {
      return null;
    }

    return IconButton(
      onPressed: _handleToggleVisibility,
      icon: Icon(
        _obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
        color: Colors.grey.shade600,
      ),
    );
  }

  String? renderValidate(String? value) {
    if (value == null || value.isEmpty) {
      return '${widget.label ?? widget.hintText} is required';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final field = TextFormField(
      controller: widget.controller,
      obscureText: widget.isPassword && _obscureText,
      textInputAction:
          widget.isPassword ? TextInputAction.done : TextInputAction.next,
      keyboardType: widget.isPassword
          ? TextInputType.visiblePassword
          : TextInputType.text,
      onChanged: widget.handleChange,
      decoration: CustomTheme().inputDecoration(
        widget.hintText,
        null,
        renderSuffix(),
      ),
      validator: renderValidate,
    );

    if (widget.label == null) {
      return field;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label!,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        field,
      ],
    );
  }
}
