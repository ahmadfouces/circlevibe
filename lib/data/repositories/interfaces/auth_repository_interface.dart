import '../../models/user_model.dart';

abstract class AuthRepositoryInterface {
  Future<UserModel?> login(String email, String password);
  Future<UserModel?> register(String email, String password, String name);
  Future<void> logout();
  Future<UserModel?> getCurrentUser();
  Future<UserModel?> loginAsGuest();
  Future<void> updateProfile(String userId, Map<String, dynamic> data);
  Future<void> sendPasswordReset(String email);
}
