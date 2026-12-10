// ignore_for_file: use_build_context_synchronously, deprecated_member_use

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:textile_tracking/components/master/form/login/login_form.dart';
import 'package:textile_tracking/helpers/auth/storage.dart';
import 'package:textile_tracking/helpers/result/show_alert_dialog.dart';
import 'package:textile_tracking/providers/api_client.dart';
import 'package:textile_tracking/providers/user_provider.dart';
import 'package:textile_tracking/screens/auth/user_menu.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:textile_tracking/services/fcm_service.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController _username = TextEditingController();
  final TextEditingController _password = TextEditingController();

  final _key = GlobalKey<FormState>();
  bool _isLoading = false;
  bool _isFormValid = false;

  @override
  void initState() {
    super.initState();
    _handleCheckLogin();

    _username.addListener(_handleValidateForm);
    _password.addListener(_handleValidateForm);
  }

  void _handleValidateForm() {
    final isValid = _username.text.isNotEmpty && _password.text.isNotEmpty;
    if (isValid != _isFormValid) {
      setState(() {
        _isFormValid = isValid;
      });
    }
  }

  void _proceedLogin(
    BuildContext context,
    String username,
    String name,
    String token,
  ) {
    Provider.of<UserProvider>(
      context,
      listen: false,
    ).handleLogin(username, name, token);

    Navigator.pushReplacementNamed(context, '/dashboard');
    FcmService.instance.registerForCurrentUser();
    _flushPendingNavigationAfterDashboard();
  }

  void _flushPendingNavigationAfterDashboard() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        FcmService.instance.flushPendingNavigation();
      });
    });
  }

  Future<void> _handleCheckLogin() async {
    final token = await ApiClient.instance.getValidToken(context);

    if (!context.mounted) return;

    if (token != null) {
      final prefs = await SharedPreferences.getInstance();

      Provider.of<UserProvider>(context, listen: false).handleLogin(
        prefs.getString('username') ?? '',
        prefs.getString('name') ?? '',
        token,
      );

      Navigator.pushReplacementNamed(context, '/dashboard');
      FcmService.instance.registerForCurrentUser();
      _flushPendingNavigationAfterDashboard();
    }
  }

  Future<void> _handleSubmit(BuildContext context) async {
    final username = _username.text.trim();
    final password = _password.text.trim();

    final url = Uri.parse('${dotenv.env['API_URL']}/login');

    try {
      setState(() => _isLoading = true);

      final res = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'username': username, 'password': password}),
      );

      if (res.statusCode != 200) {
        _showError(context, 'Invalid username or password');
        return;
      }

      final response = jsonDecode(res.body);

      final token = response['access_token'];
      if (token == null) {
        _showError(context, 'Login failed');
        return;
      }

      final prefs = await SharedPreferences.getInstance();

      await prefs.setString('access_token', token);
      await prefs.setString('username', response['username'] ?? '');
      await prefs.setString('name', response['name'] ?? '');

      await Storage.instance.insertUserData(response);

      await MenuService().handleFetchMenu(context);

      if (!context.mounted) return;

      _proceedLogin(
        context,
        response['username'] ?? '',
        response['name'] ?? '',
        token,
      );

      _username.clear();
      _password.clear();
    } catch (e) {
      _showError(context, 'Something went wrong');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(BuildContext context, String message) {
    if (!context.mounted) return;
    showAlertDialog(context: context, title: 'Error', message: message);
  }

  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 600;
          final isSmallMobile = constraints.maxWidth < 400;

          if (isMobile) {
            return _buildMobileLogin(isSmallMobile);
          }

          return _buildDesktopLogin(isMobile, isSmallMobile);
        },
      ),
    );
  }

  Widget _buildMobileLogin(bool isSmallMobile) {
    return Scaffold(
      backgroundColor: Colors.black,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  children: [
                    SizedBox(
                      height: isSmallMobile ? 150 : 190,
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.asset(
                                'assets/images/ic_launcher.png',
                                height: isSmallMobile ? 42 : 48,
                                width: isSmallMobile ? 42 : 48,
                                fit: BoxFit.contain,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Textile Tracking',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: isSmallMobile ? 22 : 26,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: (constraints.maxHeight -
                                (isSmallMobile ? 150 : 190))
                            .clamp(0.0, double.infinity),
                      ),
                      child: Container(
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(32),
                          ),
                        ),
                        child: SafeArea(
                          top: false,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                            child: LoginForm(
                              key: _key,
                              username: _username,
                              password: _password,
                              isDisabled: !_isFormValid,
                              isLoading: _isLoading,
                              isMobile: true,
                              isSmallMobile: isSmallMobile,
                              handlePress: () {
                                _handleSubmit(context);
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildDesktopLogin(bool isMobile, bool isSmallMobile) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset('assets/images/login-bg.jpg', fit: BoxFit.cover),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          resizeToAvoidBottomInset: true,
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final height = constraints.maxHeight;

                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 32,
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: height - 64,
                    ),
                    child: Center(
                      child: LoginForm(
                        key: _key,
                        username: _username,
                        password: _password,
                        isDisabled: !_isFormValid,
                        isLoading: _isLoading,
                        isMobile: isMobile,
                        isSmallMobile: isSmallMobile,
                        handlePress: () {
                          _handleSubmit(context);
                        },
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
