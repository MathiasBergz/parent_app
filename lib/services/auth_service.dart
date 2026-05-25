import 'package:parent_app/models/user.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();

  factory AuthService() {
    return _instance;
  }

  AuthService._internal();

  Parent? _currentUser;

  Parent? get currentUser => _currentUser;

  bool get isAuthenticated => _currentUser != null && _currentUser!.isLoggedIn;

  Future<bool> login(String email, String password) async {
    // Simular delay de rede
    await Future.delayed(const Duration(seconds: 2));

    // Validação básica
    if (email.isEmpty || password.isEmpty) {
      return false;
    }

    // Simular usuário logado
    _currentUser = Parent(
      id: 'parent_001',
      name: 'João Silva',
      email: email,
      phone: '(11) 98765-4321',
      password: password,
      childrenIds: ['child_001', 'child_002'],
      createdAt: DateTime.now(),
    );

    return true;
  }

  Future<bool> signup({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String confirmPassword,
  }) async {
    // Simular delay de rede
    await Future.delayed(const Duration(seconds: 2));

    // Validações
    if (name.isEmpty || email.isEmpty || phone.isEmpty || password.isEmpty) {
      return false;
    }

    if (password != confirmPassword) {
      return false;
    }

    // Simular criação de conta
    _currentUser = Parent(
      id: 'parent_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      email: email,
      phone: phone,
      password: password,
      childrenIds: [],
      createdAt: DateTime.now(),
    );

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

    return true;
  }
}
