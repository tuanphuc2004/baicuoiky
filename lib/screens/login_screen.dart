import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../providers/auth_provider.dart';
import '../providers/progress_provider.dart';
import '../widgets/dialogs.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();
  bool _obscure = true;
  bool _rememberMe = false; // comment: remember password toggle state

  static const String _kRememberKey = 'login_remember_me';
  static const String _kRememberEmailKey = 'login_email';
  static const String _kRememberPasswordKey = 'login_password';

  @override
  void initState() {
    super.initState();
    _loadRememberedCredentials();
    _emailController.addListener(() => setState(() {}));
    _passwordController.addListener(() => setState(() {}));
    _emailFocus.addListener(() => setState(() {}));
    _passwordFocus.addListener(() => setState(() {}));
  }

  Future<void> _loadRememberedCredentials() async {
    // comment: load saved email/password if remember is enabled
    try {
      final prefs = await SharedPreferences.getInstance();
      final remember = prefs.getBool(_kRememberKey) ?? false;
      if (!mounted) return;
      setState(() {
        _rememberMe = remember;
      });
      if (remember) {
        final savedEmail = prefs.getString(_kRememberEmailKey) ?? '';
        final savedPassword = prefs.getString(_kRememberPasswordKey) ?? '';
        _emailController.text = savedEmail;
        _passwordController.text = savedPassword;
      }
    } catch (_) {
      // comment: ignore storage errors; keep defaults
    }
  }

  Future<void> _persistRememberState({required bool remember, required String email, required String password}) async {
    // comment: persist or clear remember settings after successful login
    try {
      final prefs = await SharedPreferences.getInstance();
      if (remember) {
        await prefs.setBool(_kRememberKey, true);
        await prefs.setString(_kRememberEmailKey, email);
        await prefs.setString(_kRememberPasswordKey, password);
      } else {
        await prefs.setBool(_kRememberKey, false);
        await prefs.remove(_kRememberEmailKey);
        await prefs.remove(_kRememberPasswordKey);
      }
    } catch (_) {
      // comment: ignore persistence errors to keep UX smooth
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Đăng nhập'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Chào mừng trở lại',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _emailController,
                        focusNode: _emailFocus,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: 'Email',
                          prefixIcon: const Icon(Icons.email_outlined),
                          suffixIcon: !_emailFocus.hasFocus || _emailController.text.isEmpty
                              ? null
                              : IconButton(
                                  tooltip: 'Xóa',
                                  icon: const Icon(Icons.clear),
                                  onPressed: () {
                                    _emailController.clear();
                                  },
                                ),
                        ),
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) return 'Vui lòng nhập email';
                          final ok = RegExp(r'^.+@.+\..+$').hasMatch(v.trim());
                          return ok ? null : 'Email không hợp lệ';
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _passwordController,
                        focusNode: _passwordFocus,
                        obscureText: _obscure,
                        decoration: InputDecoration(
                          labelText: 'Mật khẩu',
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (_passwordFocus.hasFocus && _passwordController.text.isNotEmpty)
                                IconButton(
                                  tooltip: 'Xóa',
                                  icon: const Icon(Icons.clear),
                                  onPressed: () {
                                    _passwordController.clear();
                                  },
                                ),
                              IconButton(
                                icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
                                onPressed: () => setState(() => _obscure = !_obscure),
                              ),
                            ],
                          ),
                        ),
                        validator: (v) {
                          if (v == null || v.isEmpty) return 'Vui lòng nhập mật khẩu';
                          return null;
                        },
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Checkbox(
                            value: _rememberMe,
                            onChanged: auth.isLoading
                                ? null
                                : (v) {
                                    if (v == null) return;
                                    setState(() => _rememberMe = v);
                                  },
                          ),
                          const SizedBox(width: 4),
                          const Expanded(
                            child: Text('Ghi nhớ mật khẩu'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      FilledButton(
                        onPressed: auth.isLoading
                            ? null
                            : () async {
                                if (!_formKey.currentState!.validate()) return;
                                final email = _emailController.text.trim();
                                final password = _passwordController.text;
                                final err = await context.read<AuthProvider>().login(
                                      email: email,
                                      password: password,
                                    );
                                if (!mounted) return;
                                if (err != null) {
                                  await showAuthDialog(context, title: 'Lỗi đăng nhập', message: err, success: false);
                                } else {
                                  await _persistRememberState(remember: _rememberMe, email: email, password: password);
                                  // comment: set ProgressProvider user id for DB-backed progress
                                  final current = context.read<AuthProvider>().currentUser;
                                  if (current != null) {
                                    await context.read<ProgressProvider>().setCurrentUserId(current.id);
                                  }
                                  await showAuthDialog(context, title: 'Đăng nhập', message: 'Đăng nhập thành công');
                                  if (!mounted) return;
                                  Navigator.of(context).pushReplacementNamed('/');
                                }
                              },
                        child: auth.isLoading
                            ? const SizedBox(
                                height: 18,
                                width: 18,
                                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                              )
                            : const Text('Đăng nhập'),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: auth.isLoading
                            ? null
                            : () => Navigator.of(context).pushReplacementNamed('/register'),
                        icon: const Icon(Icons.person_add_alt),
                        label: const Text('Tạo tài khoản mới'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
} 