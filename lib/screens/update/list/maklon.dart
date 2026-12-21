import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/container/template.dart';
import 'package:textile_tracking/components/master/form/text_form.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class Maklon extends StatefulWidget {
  final data;
  final withMaklon;
  final form;
  final maklon;
  final bool isMaklon;
  final ValueChanged<bool>? onMaklonChanged;

  const Maklon(
      {super.key,
      this.data,
      this.withMaklon,
      this.form,
      this.maklon,
      required this.isMaklon,
      this.onMaklonChanged});

  @override
  State<Maklon> createState() => _MaklonState();
}

class _MaklonState extends State<Maklon> {
  late bool _isMaklon;

  @override
  void initState() {
    super.initState();
    _isMaklon = widget.isMaklon == true;
  }

  @override
  void didUpdateWidget(covariant Maklon oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isMaklon != widget.isMaklon) {
      _isMaklon = widget.isMaklon == true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return TemplateCard(
      title: 'Maklon',
      icon: Icons.business_outlined,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (widget.withMaklon == true)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Maklon',
                          style:
                              TextStyle(fontSize: CustomTheme().fontSize('lg')),
                        ),
                        Row(
                          children: [
                            Switch(
                              value: _isMaklon,
                              onChanged: widget.data['can_update']
                                  ? (value) {
                                      setState(() {
                                        _isMaklon = value;
                                        widget.form['maklon'] = value;
                                      });
                                      widget.onMaklonChanged?.call(value);
                                    }
                                  : null,
                              activeColor: Colors.green,
                              inactiveThumbColor: Colors.redAccent,
                            ),
                            Text(_isMaklon ? 'Ya' : 'Tidak'),
                          ],
                        ),
                      ],
                    ),
                  if (_isMaklon)
                    TextForm(
                      label: 'Nama Maklon',
                      req: false,
                      controller: widget.maklon,
                      handleChange: (value) {
                        setState(() {
                          widget.maklon.text = value.toString();
                          widget.form['maklon_name'] = value.toString();
                        });
                      },
                    ),
                ].separatedBy(CustomTheme().vGap('lg')),
              ),
            ].separatedBy(CustomTheme().vGap('lg')),
          ),
        ].separatedBy(CustomTheme().vGap('lg')),
      ),
    );
  }
}
