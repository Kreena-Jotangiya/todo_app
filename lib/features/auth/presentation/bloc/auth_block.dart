import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../datasource/auth_remote_datasource.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/signup_usecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  late LoginUseCase loginUseCase;
  late SignupUseCase signupUseCase;

  AuthBloc() : super(AuthInitial()) {
    final repository = AuthRepositoryImpl(
      remoteDataSource: AuthRemoteDataSource(
        firebaseAuth: FirebaseAuth.instance,
      ),
    );

    loginUseCase = LoginUseCase(repository);
    signupUseCase = SignupUseCase(repository);
    on<LoginEvent>(_onLogin);
    on<SignupEvent>(_onSignup);
    on<GoogleLoginEvent>(_onGoogleLogin);
  }

  String? validateEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (email.isEmpty) {
      return "Please enter email";
    }

    if (!emailRegex.hasMatch(email)) {
      return "Please enter valid email";
    }
    return null;
  }

  String? validateLoginPassword(String password) {
    if (password.isEmpty) {
      return "Please enter password";
    }

    if (password.length < 6) {
      return "Password must be at least 6 characters";
    }
    return null;
  }

  String? validateSignupPassword(String password) {
    //uce 8+ more characters, upper letter, lower letter and  number must
    final passwordRegex = RegExp(r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d).{8,}$');

    if (password.isEmpty) {
      return "Please enter password";
    }

    if (!passwordRegex.hasMatch(password)) {
      return "Use 8+ chars, upper, lower & number";
    }
    return null;
  }

  String? validateConfirmPassword(String password, String confirmPassword) {
    if (confirmPassword.isEmpty) {
      return "Please confirm password";
    }

    if (password != confirmPassword) {
      return "Passwords do not match";
    }
    return null;
  }

  Future<void> _onLogin(LoginEvent event, Emitter<AuthState> emit) async {
    final email = event.email.trim();
    final password = event.password.trim();
    final emailError = validateEmail(email);
    final passwordError = validateLoginPassword(password);

    if (emailError != null || passwordError != null) {
      emit(
        AuthValidationError(
          emailError: emailError,
          passwordError: passwordError,
        ),
      );
      return;
    }

    emit(AuthLoading());
    try {
      await loginUseCase(email: email, password: password);

      emit(AuthSuccess());
    } on FirebaseAuthException catch (e) {
      if (e.code == 'wrong-password') {
        emit(AuthValidationError(passwordError: "Incorrect password"));
      } else if (e.code == 'user-not-found') {
        emit(AuthValidationError(emailError: "User not found"));
      } else if (e.code == 'invalid-credential') {
        emit(AuthValidationError(passwordError: "Invalid email or password"));
      } else {
        emit(AuthFailure(e.message ?? "Login failed"));
      }
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
    // catch (e) {
    //   emit(
    //     AuthFailure(
    //       e.toString(),
    //     ),
    //   );
    // }
  }

  Future<void> _onSignup(SignupEvent event, Emitter<AuthState> emit) async {
    final email = event.email.trim();
    final password = event.password.trim();
    final confirmPassword = event.confirmpassword.trim();
    final emailError = validateEmail(email);
    final passwordError = validateSignupPassword(password);
    final confirmPasswordError = validateConfirmPassword(
      password,
      confirmPassword,
    );

    if (emailError != null ||
        passwordError != null ||
        confirmPasswordError != null) {
      emit(
        AuthValidationError(
          emailError: emailError,
          passwordError: passwordError,
          confirmPasswordError: confirmPasswordError,
        ),
      );
      return;
    }

    emit(AuthLoading());
    try {
      await signupUseCase(email: email, password: password);

      emit(AuthSuccess());
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        emit(const AuthFailure("Email already in use"));
      } else {
        emit(AuthFailure(e.message ?? "Signup failed"));
      }
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onGoogleLogin(
      GoogleLoginEvent event,
      Emitter<AuthState> emit,
      ) async {

    emit(AuthLoading());

    try {
      final GoogleAuthProvider googleProvider = GoogleAuthProvider();
      await FirebaseAuth.instance.signInWithProvider(googleProvider);

      emit(AuthSuccess());
    } catch (e) {

      emit(
        AuthFailure(
          e.toString(),
        ),
      );
    }
  }
}
