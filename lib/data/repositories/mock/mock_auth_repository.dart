import '../../models/user_model.dart';
import '../interfaces/auth_repository_interface.dart';

class MockAuthRepository implements AuthRepositoryInterface {
  UserModel? _currentUser;

  @override
  Future<UserModel?> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = UserModel(
      id: 'mock_user_1',
      email: email,
      name: 'Test User',
      vibeCoins: 100,
      memberStatus: 'Rising',
    );
    return _currentUser;
  }

  @override
  Future<UserModel?> register(
      String email, String password, String name) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = UserModel(
      id: 'mock_user_${DateTime.now().millisecondsSinceEpoch}',
      email: email,
      name: name,
      vibeCoins: 0,
      memberStatus: 'Starter',
      createdAt: DateTime.now(),
    );
    return _currentUser;
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _currentUser = null;
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    return _currentUser;
  }

  @override
  Future<UserModel?> loginAsGuest() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _currentUser = UserModel(
      id: 'guest_${DateTime.now().millisecondsSinceEpoch}',
      email: '',
      name: 'Guest',
      isGuest: true,
    );
    return _currentUser;
  }

  @override
  Future<void> updateProfile(
      String userId, Map<String, dynamic> data) async {
    await Future.delayed(const Duration(milliseconds: 300));
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(
        name: data['name'] ?? _currentUser!.name,
      );
    }
  }

  @override
  Future<void> sendPasswordReset(String email) async {
    await Future.delayed(const Duration(milliseconds: 300));
  }
}
