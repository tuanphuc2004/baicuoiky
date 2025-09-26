import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthUser {
  final String id;
  final String name;
  final String email;

  const AuthUser({required this.id, required this.name, required this.email});
}

class AuthProvider with ChangeNotifier {
  static const String _kUserIdKey = 'auth_user_id';
  static const String _kUserNameKey = 'auth_user_name';
  static const String _kUserEmailKey = 'auth_user_email';
  static const String _kUserPasswordKey = 'auth_user_password'; // demo only

  AuthUser? _currentUser;
  bool _isLoading = false;

  AuthUser? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;
  bool get isLoading => _isLoading;

  AuthProvider() {
    _initialize();
  }

  Future<void> _initialize() async {
    await _ensureDefaultAccount();
    await _restoreSession();
  }

  Future<void> _ensureDefaultAccount() async {
    // comment: create a default account if none exists (not logged in)
    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString(_kUserEmailKey);
    final savedPassword = prefs.getString(_kUserPasswordKey);
    final savedName = prefs.getString(_kUserNameKey);
    if (savedEmail == null || savedPassword == null || savedName == null) {
      await prefs.setString(_kUserEmailKey, 'test123@gmail.com');
      await prefs.setString(_kUserPasswordKey, 'admin123');
      await prefs.setString(_kUserNameKey, 'Test User');
      // note: do not set _kUserIdKey to avoid auto-login
    }
  }

  Future<void> _restoreSession() async {
    final prefs = await SharedPreferences.getInstance();
    final id = prefs.getString(_kUserIdKey);
    final name = prefs.getString(_kUserNameKey);
    final email = prefs.getString(_kUserEmailKey);
    if (id != null && name != null && email != null) {
      _currentUser = AuthUser(id: id, name: name, email: email);
      notifyListeners();
    }
  }

  Future<String?> register({required String name, required String email, required String password}) async {
    // comment: simple validations
    if (name.trim().isEmpty) return 'Vui lòng nhập tên';
    if (!_isValidEmail(email)) return 'Email không hợp lệ';
    if (password.length < 6) return 'Mật khẩu tối thiểu 6 ký tự';

    _isLoading = true;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      // comment: for demo, allow single user; overwrite if same email exists
      await prefs.setString(_kUserIdKey, email);
      await prefs.setString(_kUserNameKey, name);
      await prefs.setString(_kUserEmailKey, email);
      await prefs.setString(_kUserPasswordKey, password);

      _currentUser = AuthUser(id: email, name: name, email: email);
      return null;
    } catch (e) {
      return 'Đăng ký thất bại';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> login({required String email, required String password}) async {
    if (!_isValidEmail(email)) return 'Email không hợp lệ';
    if (password.isEmpty) return 'Vui lòng nhập mật khẩu';

    _isLoading = true;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedEmail = prefs.getString(_kUserEmailKey);
      final savedPassword = prefs.getString(_kUserPasswordKey);
      final savedName = prefs.getString(_kUserNameKey);

      if (savedEmail == null || savedPassword == null || savedName == null) {
        return 'Tài khoản không tồn tại';
      }
      if (email != savedEmail || password != savedPassword) {
        return 'Email hoặc mật khẩu không đúng';
      }

      _currentUser = AuthUser(id: savedEmail, name: savedName, email: savedEmail);
      return null;
    } catch (e) {
      return 'Đăng nhập thất bại';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kUserIdKey);
    await prefs.remove(_kUserNameKey);
    await prefs.remove(_kUserEmailKey);
    // comment: keep password to allow re-login in demo
    _currentUser = null;
    notifyListeners();
  }

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r'^.+@.+\..+$');
    return emailRegex.hasMatch(email);
  }
} 