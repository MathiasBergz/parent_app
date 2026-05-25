import 'package:parent_app/models/user.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();

  factory AuthService() {
    return _instance;
  }

  AuthService._internal();

  final Map<String, Parent> _users = {};
  Parent? _currentUser;

  Parent? get currentUser => _currentUser;

  bool get isAuthenticated => _currentUser != null && _currentUser!.isLoggedIn;

  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2));

    if (email.isEmpty || password.isEmpty) {
      return false;
    }

    final storedUser = _users[email.toLowerCase()];
    if (storedUser == null) {
      return false;
    }

    if (storedUser.password != password) {
      return false;
    }

    _currentUser = storedUser;
    return true;
  }

  Future<bool> signup({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String confirmPassword,
  }) async {
    await Future.delayed(const Duration(seconds: 2));

    if (name.isEmpty || email.isEmpty || phone.isEmpty || password.isEmpty) {
      return false;
    }

    if (password != confirmPassword) {
      return false;
    }

    final normalizedEmail = email.toLowerCase();
    if (_users.containsKey(normalizedEmail)) {
      return false;
    }

    final newUser = Parent(
      id: 'parent_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      email: normalizedEmail,
      phone: phone,
      password: password,
      childrenIds: [],
      createdAt: DateTime.now(),
    );

    _users[normalizedEmail] = newUser;
    _currentUser = newUser;
    return true;
  }

  Future<void> logout() async {
    _currentUser = null;
  }

  Future<bool> updateProfile({
    required String name,
    required String phone,
    String? profileImageUrl,
  }) async {
    if (_currentUser == null) return false;

    await Future.delayed(const Duration(seconds: 1));

    _currentUser = Parent(
      id: _currentUser!.id,
      name: name,
      email: _currentUser!.email,
      phone: phone,
      password: _currentUser!.password,
      childrenIds: _currentUser!.childrenIds,
      profileImageUrl: profileImageUrl ?? _currentUser!.profileImageUrl,
      createdAt: _currentUser!.createdAt,
    );

    _users[_currentUser!.email.toLowerCase()] = _currentUser!;
    return true;
  }
}
