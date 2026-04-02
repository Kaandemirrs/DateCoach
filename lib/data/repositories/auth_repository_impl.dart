import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/supabase_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final SupabaseDatasource datasource;

  const AuthRepositoryImpl(this.datasource);

  @override
  Future<UserEntity> signIn({
    required String email,
    required String password,
  }) {
    return datasource.signIn(email: email, password: password);
  }

  @override
  Future<UserEntity> signUp({
    required String email,
    required String password,
    String? name,
  }) {
    return datasource.signUp(
      email: email,
      password: password,
      name: name,
    );
  }
}
