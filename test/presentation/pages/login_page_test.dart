import 'dart:async'; // Required for Completer
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:auth_sdk/presentation/pages/login_page.dart';
import 'package:auth_sdk/domain/repositories/auth_repository.dart';
import 'package:auth_sdk/core/entities/user.dart';
import 'package:auth_sdk/auth_sdk.dart'; 

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late MockAuthRepository mockRepo;

  setUp(() {
    mockRepo = MockAuthRepository();
    AuthGlobals.authRepository = mockRepo;
  });

  testWidgets('Login Page shows loading indicator then completes', (tester) async {
    // 1. Create a "Remote Control" (Completer) to pause the mock
    final completer = Completer<User>();

    // 2. Tell the mock: "Return this future, which won't complete until I say so"
    when(() => mockRepo.signIn(any(), any())).thenAnswer(
      (_) => completer.future,
    );

    // Act: Build the page
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));
    
    // Fill in form
    await tester.enterText(find.byType(TextField).at(0), 'email@test.com');
    await tester.enterText(find.byType(TextField).at(1), 'password');
    
    // Click Login
    await tester.tap(find.byType(ElevatedButton));
    
    // 3. Pump the frame ONCE. The app enters "Loading" state and waits for our completer.
    await tester.pump(); 
    
    // ASSERT: The Loading Indicator should be visible now
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // 4. Hit "Play" on the remote control (finish the login)
    completer.complete(const User(id: '1', email: 'test', token: 't'));
    
    // 5. Pump again to settle the UI (Loading indicator should disappear)
    await tester.pump(); 
    
    // ASSERT: Logic verified
    verify(() => mockRepo.signIn('email@test.com', 'password')).called(1);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });
}