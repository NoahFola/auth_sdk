import 'package:auth_sdk/core/entities/user.dart';

abstract class AuthRepository {
  Future<User> signIn(String email, String password);
  Future<User> signUp(String email, String password);
  Future<User?> getCurrentUser(); // from stored token
}
