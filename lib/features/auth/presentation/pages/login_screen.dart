import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart'
as backgroundColor;

import '../../../../core/constants/app_image.dart';

import '../../../../core/widgets/common_widgets.dart';
import '../../../home/presentation/pages/home_screen.dart';
import '../bloc/auth_block.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {

  const LoginScreen({
    super.key,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final ValueNotifier<bool>isPasswordHidden = ValueNotifier(true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor.AppColors.background,
      body: BlocListener<
          AuthBloc,
          AuthState>(

        listener: (context, state) {
          if (state is AuthSuccess) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) =>
                const HomeScreen(),
              ),
            );
          }
        },

        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                flex: 5,
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: backgroundColor.AppColors.dark,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(40),
                      bottomRight: Radius.circular(40),
                    ),
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(0),
                    child: Image.asset(
                      AppImages.welcome,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      height: 509,
                    ),
                  ),
                ),
              ),

              Expanded(
               flex: 8,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(25),
                  decoration: const BoxDecoration(
                    color: backgroundColor.AppColors.background,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                  ),

                  child: SingleChildScrollView(
                    child: Form(
                      key: formKey,
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.center,
                        children: [
                          const SizedBox(height: 10),
                          const Text(
                            "Sign In",
                            style: TextStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.bold,
                              color: backgroundColor.AppColors.text,
                            ),
                          ),

                          const SizedBox(height: 35),
                          BlocBuilder<
                              AuthBloc,
                              AuthState>(
                            builder: (context, state) {
                              return CustomTextField(
                                textInputAction:
                                TextInputAction.next,
                                controller: emailController,
                                hintText: "Enter Email",
                                prefixIcon: Icons.email_outlined,
                                errorText:
                                state is AuthValidationError
                                    ? state.emailError
                                    : null,
                              );
                            },
                          ),

                          const SizedBox(height: 20),
                          BlocBuilder<
                              AuthBloc,
                              AuthState>(

                            builder: (context, state) {
                              return ValueListenableBuilder(
                                valueListenable: isPasswordHidden,
                                builder:
                                    (context,
                                    value,
                                    child) {

                                  return CustomTextField(
                                    textInputAction:
                                    TextInputAction.done,
                                    onSubmitted: () {
                                      context
                                          .read<AuthBloc>()
                                          .add(
                                        LoginEvent(
                                          email: emailController
                                              .text
                                              .trim(),

                                          password: passwordController
                                              .text
                                              .trim(),
                                        ),
                                      );
                                    },

                                    controller: passwordController,
                                    hintText: "Enter Password",
                                    obscureText: value,
                                    prefixIcon: Icons.lock_outline,

                                    onToggle: () {
                                      isPasswordHidden.value = !isPasswordHidden.value;
                                    },

                                    errorText:
                                    state is AuthValidationError
                                        ? state.passwordError
                                        : null,
                                  );
                                },
                              );
                            },
                          ),

                          const SizedBox(height: 30),

                          BlocBuilder<
                              AuthBloc,
                              AuthState>(

                            builder: (context, state) {

                              if (state
                              is AuthLoading) {

                                return const CustomLoader();
                              }

                              return SizedBox(
                                width: double.infinity,
                                height: 55,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: backgroundColor.AppColors
                                        .primaryButton,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                  ),

                                  onPressed: () {
                                    context
                                        .read<AuthBloc>()
                                        .add(
                                      LoginEvent(
                                        email: emailController
                                            .text
                                            .trim(),

                                        password: passwordController
                                            .text
                                            .trim(),
                                      ),
                                    );
                                  },
                                  child: const Text("Sign In",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                          //For google login
                          const SizedBox(height: 20),
                          SizedBox(
                            width: double.infinity,
                            height: 55,
                            child: OutlinedButton.icon(
                              onPressed: () {
                                context.read<AuthBloc>().add(
                                  GoogleLoginEvent(),
                                );
                              },

                              icon: Image.asset(
                                "assets/images/google.png",
                                height: 24,
                              ),

                              label: const Text(
                                "Continue with Google",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),

                              style: OutlinedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                            ),
                          ),


                          const SizedBox(height: 25),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text("I'm new user?"),
                              TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const SignupScreen(),
                                    ),
                                  );
                                },

                                child: Text(
                                  "Sign Up",
                                  style: TextStyle(
                                    color: backgroundColor
                                        .AppColors
                                        .primaryButton,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}