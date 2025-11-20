import 'package:auth_sdk/domain/repositories/auth_repository.dart';
import 'package:auth_sdk/core/entities/user.dart';

class SignUp {
  final AuthRepository repository;

  SignUp(this.repository);

  Future<User> call(String email, String password) {
    return repository.signUp(email, password);
  }
}