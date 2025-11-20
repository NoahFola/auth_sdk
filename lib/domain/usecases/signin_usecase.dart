import 'package:auth_sdk/domain/repositories/auth_repository.dart';
import 'package:auth_sdk/core/entities/user.dart';


class SignIn {
  final AuthRepository repository;

  SignIn(this.repository);

  Future<User> call(String email, String password) {
    return repository.signIn(email, password);
  }
}