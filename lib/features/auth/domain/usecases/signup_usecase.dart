import '../repositories/auth_repository.dart';

class SignupUseCase {
  final AuthRepository repository;

  SignupUseCase(this.repository);

  Future<void> call({
    required String email,
    required String password,
  }) async {
    await repository.signup(
      email: email,
      password: password,
      confirmpassword: '',
    );
  }
}