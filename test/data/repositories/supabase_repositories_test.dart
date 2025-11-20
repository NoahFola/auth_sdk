import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:auth_sdk/data/repositories/supabase_auth_repository_impl.dart';

// Mocks
class MockSupabaseClient extends Mock implements supabase.SupabaseClient {}
class MockGoTrueClient extends Mock implements supabase.GoTrueClient {}
class MockAuthResponse extends Mock implements supabase.AuthResponse {}
class MockUser extends Mock implements supabase.User {}
class MockSession extends Mock implements supabase.Session {}

void main() {
  late SupabaseAuthRepository repository;
  late MockSupabaseClient mockClient;
  late MockGoTrueClient mockAuth;

  setUp(() {
    mockClient = MockSupabaseClient();
    mockAuth = MockGoTrueClient();
    
    // Wiring up the mocks
    when(() => mockClient.auth).thenReturn(mockAuth);
    repository = SupabaseAuthRepository(client: mockClient);
  });

  test('signIn returns User model when successful', () async {
    // Arrange
    final mockResponse = MockAuthResponse();
    final mockUser = MockUser();
    final mockSession = MockSession();

    when(() => mockUser.id).thenReturn('123');
    when(() => mockUser.email).thenReturn('test@test.com');
    when(() => mockSession.accessToken).thenReturn('access_token');
    
    when(() => mockResponse.user).thenReturn(mockUser);
    when(() => mockResponse.session).thenReturn(mockSession);

    when(() => mockAuth.signInWithPassword(email: 'a', password: 'b'))
        .thenAnswer((_) async => mockResponse);

    // Act
    final result = await repository.signIn('a', 'b');

    // Assert
    expect(result.email, 'test@test.com');
    expect(result.token, 'access_token');
  });
}