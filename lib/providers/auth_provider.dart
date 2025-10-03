import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/user_dao.dart';

class AuthUser {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? avatarPath;

  const AuthUser({required this.id, required this.name, required this.email, this.phone, this.avatarPath});
}

class AuthProvider with ChangeNotifier {
  static const String _kUserIdKey = 'auth_user_id';
  static const String _kUserNameKey = 'auth_user_name';
  static const String _kUserEmailKey = 'auth_user_email';
  static const String _kUserPhoneKey = 'auth_user_phone';
  static const String _kUserAvatarKey = 'auth_user_avatar';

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
    final phone = prefs.getString(_kUserPhoneKey);
    final avatar = prefs.getString(_kUserAvatarKey);
    if (id != null && name != null && email != null) {
      _currentUser = AuthUser(id: id, name: name, email: email, phone: phone, avatarPath: avatar);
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

      final prefs = await SharedPreferences.getInstance();
      final avatar = prefs.getString(_kUserAvatarKey);
      _currentUser = AuthUser(id: user.id.toString(), name: user.name, email: user.email, phone: user.phone, avatarPath: avatar);

      await prefs.setString(_kUserIdKey, _currentUser!.id);
      await prefs.setString(_kUserNameKey, _currentUser!.name);
      await prefs.setString(_kUserEmailKey, _currentUser!.email);
      if (_currentUser!.phone != null) {
        await prefs.setString(_kUserPhoneKey, _currentUser!.phone!);
      }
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
    await prefs.remove(_kUserPhoneKey);
    await prefs.remove(_kUserAvatarKey);
    _currentUser = null;
    notifyListeners();
  }

  Future<String?> updateProfile({String? name, String? email, String? phone}) async {
    if (_currentUser == null) return 'Chưa đăng nhập';
    
    // Validate inputs
    if (name != null && name.trim().isEmpty) return 'Tên không được để trống';
    if (email != null && !_isValidEmail(email)) return 'Email không hợp lệ';
    if (phone != null && phone.trim().isNotEmpty && !_isValidPhone(phone)) return 'Số điện thoại không hợp lệ';

    _isLoading = true;
    notifyListeners();
    
    try {
      final updatedUser = await _userDao.updateUser(
        id: int.parse(_currentUser!.id),
        name: name,
        email: email,
        phone: phone,
      );
      
      if (updatedUser == null) return 'Cập nhật thất bại';
      
      _currentUser = AuthUser(
        id: updatedUser.id.toString(),
        name: updatedUser.name,
        email: updatedUser.email,
        phone: updatedUser.phone,
      );
      
      // Update SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kUserNameKey, _currentUser!.name);
      await prefs.setString(_kUserEmailKey, _currentUser!.email);
      if (_currentUser!.phone != null) {
        await prefs.setString(_kUserPhoneKey, _currentUser!.phone!);
      } else {
        await prefs.remove(_kUserPhoneKey);
      }
      
      return null;
    } catch (e) {
      return 'Cập nhật thất bại';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r'^.+@.+\..+$');
    return emailRegex.hasMatch(email);
  }

  bool _isValidPhone(String phone) {
    final phoneRegex = RegExp(r'^[0-9]{10,11}$');
    return phoneRegex.hasMatch(phone);
  }

  Future<void> updateAvatarPath(String? filePath) async {
    if (_currentUser == null) return;
    final prefs = await SharedPreferences.getInstance();
    if (filePath == null || filePath.isEmpty) {
      await prefs.remove(_kUserAvatarKey);
      _currentUser = AuthUser(
        id: _currentUser!.id,
        name: _currentUser!.name,
        email: _currentUser!.email,
        phone: _currentUser!.phone,
        avatarPath: null,
      );
    } else {
      await prefs.setString(_kUserAvatarKey, filePath);
      _currentUser = AuthUser(
        id: _currentUser!.id,
        name: _currentUser!.name,
        email: _currentUser!.email,
        phone: _currentUser!.phone,
        avatarPath: filePath,
      );
    }
    notifyListeners();
  }
} 