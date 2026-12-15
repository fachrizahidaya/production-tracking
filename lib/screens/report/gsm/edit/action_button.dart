import 'package:flutter/material.dart';

class GsmSaveBar extends StatelessWidget {
  final bool enabled;
  final bool saving;
  final VoidCallback onPressed;
  const GsmSaveBar(
      {super.key,
      required this.enabled,
      required this.saving,
      required this.onPressed});

  @override
  Widget build(BuildContext context) => SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          decoration: BoxDecoration(color: Colors.white, boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(.05),
                blurRadius: 8,
                offset: const Offset(0, -2)),
          ]),
          child: SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: enabled && !saving ? onPressed : null,
              style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4561DB),
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.grey.shade300,
                  disabledForegroundColor: Colors.grey.shade600,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12))),
              child: saving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white))
                  : const Text('Simpan'),
            ),
          ),
        ),
      );
}

class GsmNextButton extends StatelessWidget {
  final bool enabled;
  final VoidCallback onPressed;
  const GsmNextButton(
      {super.key, required this.enabled, required this.onPressed});

  @override
  Widget build(BuildContext context) => SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: enabled ? onPressed : null,
          style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4561DB),
              foregroundColor: Colors.white,
              disabledBackgroundColor: Colors.grey.shade300,
              disabledForegroundColor: Colors.grey.shade600,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              minimumSize: const Size.fromHeight(48)),
          child: const Text('Selanjutnya', textAlign: TextAlign.center),
        ),
      );
}
