import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:auth_sdk/domain/repositories/auth_repository.dart';
import 'package:auth_sdk/domain/usecases/signin_usecase.dart';
import 'package:auth_sdk/domain/usecases/signup_usecase.dart';
import 'package:auth_sdk/core/entities/user.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late MockAuthRepository mockRepository;
  late SignIn signInUseCase;
  late SignUp signUpUseCase;

  setUp(() {
    mockRepository = MockAuthRepository();
    signInUseCase = SignIn(mockRepository);
    signUpUseCase = SignUp(mockRepository);
  });

  const tEmail = 'test@email.com';
  const tPassword = 'password';
  const tUser = User(id: '1', email: tEmail, token: 'token');

  test('should get user from repository when SignIn is successful', () async {
    // Arrange
    when(() => mockRepository.signIn(any(), any()))
        .thenAnswer((_) async => tUser);

    // Act
    final result = await signInUseCase(tEmail, tPassword);

    // Assert
    expect(result, tUser);
    verify(() => mockRepository.signIn(tEmail, tPassword)).called(1);
  });

  test('should get user from repository when SignUp is successful', () async {
    // Arrange
    when(() => mockRepository.signUp(any(), any()))
        .thenAnswer((_) async => tUser);

    // Act
    final result = await signUpUseCase(tEmail, tPassword);

    // Assert
    expect(result, tUser);
    verify(() => mockRepository.signUp(tEmail, tPassword)).called(1);
  });
}