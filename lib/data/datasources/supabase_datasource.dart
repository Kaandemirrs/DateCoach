import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/errors/failures.dart';
import '../models/user_model.dart';

class SupabaseFailure extends Failure {
  const SupabaseFailure(String message) : super(message);
}

class SupabaseDatasource {
  final SupabaseClient client;

  SupabaseDatasource(this.client);

  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await client.auth.signInWithPassword(
        email: email,
        password: password,
      );
      final user = response.user;
      if (user == null) {
        throw const SupabaseFailure('User not found');
      }
      return UserModel(
        id: user.id,
        email: user.email ?? '',
        name: user.userMetadata?['name'] as String?,
        avatarUrl: user.userMetadata?['avatar_url'] as String?,
      );
    } on AuthException catch (e) {
      throw SupabaseFailure(e.message);
    } catch (e) {
      throw SupabaseFailure(e.toString());
    }
  }

  Future<UserModel> signUp({
    required String email,
    required String password,
    String? name,
  }) async {
    try {
      final response = await client.auth.signUp(
        email: email,
        password: password,
        data: {
          if (name != null) 'name': name,
        },
      );
      final user = response.user;
      if (user == null) {
        throw const SupabaseFailure('User not created');
      }
      return UserModel(
        id: user.id,
        email: user.email ?? '',
        name: user.userMetadata?['name'] as String?,
        avatarUrl: user.userMetadata?['avatar_url'] as String?,
      );
    } on AuthException catch (e) {
      throw SupabaseFailure(e.message);
    } catch (e) {
      throw SupabaseFailure(e.toString());
    }
  }
}
