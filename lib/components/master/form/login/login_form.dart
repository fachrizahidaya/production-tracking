import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:textile_tracking/components/master/form/login/custom_form.dart';
import 'package:textile_tracking/components/master/button/form_button.dart';
import 'package:textile_tracking/components/master/theme.dart';
import 'package:textile_tracking/helpers/util/separated_column.dart';

class LoginForm extends StatefulWidget {
  final TextEditingController username;
  final TextEditingController password;
  final VoidCallback handlePress;
  final bool isDisabled;
  final bool isLoading;
  final bool isMobile;
  final bool isSmallMobile;

  const LoginForm(
      {super.key,
      required this.username,
      required this.password,
      required this.handlePress,
      this.isDisabled = false,
      this.isLoading = false,
      this.isMobile = false,
      this.isSmallMobile = false});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  @override
  Widget build(BuildContext context) {
    if (widget.isMobile) {
      return _buildMobileForm();
    }

    return _buildDesktopForm();
  }

  Widget _buildMobileForm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Selamat Datang',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Login dengan akun Anda.',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(height: 28),
        CustomForm(
          label: 'Username',
          hintText: 'Masukkan username',
          controller: widget.username,
        ),
        const SizedBox(height: 16),
        CustomForm(
          label: 'Password',
          hintText: 'Masukkan password',
          controller: widget.password,
          isPassword: true,
        ),
        const SizedBox(height: 28),
        SizedBox(
          width: double.infinity,
          child: FormButton(
            label: 'Login',
            onPressed: widget.handlePress,
            isDisabled: widget.isDisabled,
            isLoading: widget.isLoading,
            backgroundColor: widget.isDisabled
                ? Colors.grey.shade400
                : CustomTheme().buttonColor('primary'),
            customHeight: 50.0,
            fontSize: 16.0,
          ),
        ),
        const SizedBox(height: 20),
        Center(
          child: Text(
            'Version ${dotenv.env['APP_VERSION'] ?? '-'}',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDesktopForm() {
    final horizontalPadding = 40.0;
    final logoSize = 100.0;
    final titleSize = 20.0;

    return ConstrainedBox(
      constraints: const BoxConstraints(
        maxWidth: 480,
      ),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: 32,
        ),
        decoration: CustomTheme().containerCardDecoration(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              children: [
                Image.asset(
                  'assets/images/ic_launcher.png',
                  height: logoSize,
                  width: logoSize,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 20),
                Text(
                  'Textile Automation Tracking',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: titleSize,
                    fontWeight: FontWeight.w600,
                    color: CustomTheme().colors('text-primary'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
            Column(
              children: [
                CustomForm(
                  hintText: 'Username',
                  controller: widget.username,
                ),
                CustomForm(
                  hintText: 'Password',
                  controller: widget.password,
                  isPassword: true,
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: FormButton(
                    label: 'LOG IN',
                    onPressed: widget.handlePress,
                    isDisabled: widget.isDisabled,
                    isLoading: widget.isLoading,
                    backgroundColor: CustomTheme().buttonColor('primary'),
                    customHeight: 56.0,
                    fontSize: 18.0,
                  ),
                ),
              ].separatedBy(CustomTheme().vGap('xl')),
            ),
            const SizedBox(height: 40),
            Text(
              'Version ${dotenv.env['APP_VERSION'] ?? '-'}',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15.0,
                color: CustomTheme().colors('text-secondary'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
