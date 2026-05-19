import '../../datasource/auth_remote_datasource.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
  });

  @override
  Future<void> login({
    required String email,
    required String password,

  }) async {
    await remoteDataSource.login(
      email: email,
      password: password,

    );
  }

  @override
  Future<void> signup({

    required String email,
    required String password,
    required String confirmpassword,
  })
  async
  {
    await remoteDataSource.signup(
      email: email,
      password: password,
    );
  }

  @override
  Future<void> logout() async {
    await remoteDataSource.logout();
  }
}