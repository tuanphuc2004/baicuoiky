import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/user_dao.dart';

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

  AuthUser? _currentUser;
  bool _isLoading = false;
  final UserDao _userDao = UserDao();

  AuthUser? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;
  bool get isLoading => _isLoading;

  AuthProvider() {
    _restoreSession();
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
      final existing = await _userDao.findByEmail(email);
      if (existing != null) return 'Email đã tồn tại';
      final created = await _userDao.createUser(email: email, name: name, password: password);
      if (created == null) return 'Đăng ký thất bại';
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
      final user = await _userDao.verifyLogin(email: email, password: password);
      if (user == null) return 'Email hoặc mật khẩu không đúng';

      _currentUser = AuthUser(id: user.id.toString(), name: user.name, email: user.email);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kUserIdKey, _currentUser!.id);
      await prefs.setString(_kUserNameKey, _currentUser!.name);
      await prefs.setString(_kUserEmailKey, _currentUser!.email);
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
    _currentUser = null;
    notifyListeners();
  }

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r'^.+@.+\..+$');
    return emailRegex.hasMatch(email);
  }
} 