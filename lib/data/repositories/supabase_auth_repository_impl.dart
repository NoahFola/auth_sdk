// 1. ADD 'as supabase' HERE
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

// 2. This remains the default 'User' (Your entity)
import 'package:auth_sdk/core/entities/user.dart';
import 'package:auth_sdk/domain/repositories/auth_repository.dart';

class SupabaseAuthRepository implements AuthRepository {
  // 3. Update type to use the prefix
  final supabase.SupabaseClient client;

  SupabaseAuthRepository({
    supabase.SupabaseClient? client, // Optional client for testing
    String? supabaseUrl,
    String? supabaseKey,
  }) : client = client ?? supabase.SupabaseClient(supabaseUrl!, supabaseKey!);

  @override
  Future<User> signUp(String email, String password) async {
    final response = await client.auth.signUp(email: email, password: password);
    
    // 'user' here is inferred as the Supabase user type automatically
    final user = response.user; 
    
    if (user == null) throw Exception('Signup failed');

    // 5. This correctly refers to YOUR custom User entity
    return User(
      id: user.id,
      email: user.email!,
      token: response.session?.accessToken ?? '',
    );
  }

  @override
  Future<User> signIn(String email, String password) async {
    final response = await client.auth.signInWithPassword(email: email, password: password);
    final user = response.user;
    
    if (user == null) throw Exception('Sign in failed');

    return User(
      id: user.id,
      email: user.email!,
      token: response.session?.accessToken ?? '',
    );
  }

  @override
  Future<User?> getCurrentUser() async {
    final user = client.auth.currentUser;
    if (user == null) return null;

    final session = client.auth.currentSession;
    
    return User(
      id: user.id,
      email: user.email!,
      token: session?.accessToken ?? '',
    );
  }
}