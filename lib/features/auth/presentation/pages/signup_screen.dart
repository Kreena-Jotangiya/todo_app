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

class SignupScreen extends StatefulWidget {

  const SignupScreen({
    super.key,
  });

  @override
  State<SignupScreen> createState() =>
      _SignupScreenState();
}

class _SignupScreenState
    extends State<SignupScreen> {

  final _formKey =
  GlobalKey<FormState>();

  final emailController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  final confirmPasswordController =
  TextEditingController();

  final ValueNotifier<bool>
  isPasswordHidden =
  ValueNotifier(true);

  final ValueNotifier<bool>
  isConfirmPasswordHidden =
  ValueNotifier(true);

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      backgroundColor.AppColors.background,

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

                    color:
                    backgroundColor.AppColors.dark,

                    borderRadius: BorderRadius.only(

                      bottomLeft:
                      Radius.circular(40),

                      bottomRight:
                      Radius.circular(40),
                    ),
                  ),

                  child: Padding(

                    padding:
                    const EdgeInsets.all(0),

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

                flex: 6,

                child: Container(

                  width: double.infinity,

                  padding:
                  const EdgeInsets.all(25),

                  decoration: const BoxDecoration(

                    color:
                    backgroundColor.AppColors.background,

                    borderRadius: BorderRadius.only(

                      topLeft:
                      Radius.circular(40),

                      topRight:
                      Radius.circular(40),
                    ),
                  ),

                  child: SingleChildScrollView(

                    child: Form(

                      key: _formKey,

                      child: Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.center,

                        children: [

                          const SizedBox(height: 10),

                          const Text(

                            "Sign Up",

                            style: TextStyle(

                              fontSize: 34,

                              fontWeight:
                              FontWeight.bold,

                              color:
                              backgroundColor.AppColors.text,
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

                                controller:
                                emailController,

                                hintText:
                                "Enter Email",

                                prefixIcon:
                                Icons.email_outlined,

                                errorText:
                                state is AuthValidationError
                                    ? state.emailError
                                    : null,
                              );
                            },
                          ),

                          const SizedBox(height: 12),

                          BlocBuilder<
                              AuthBloc,
                              AuthState>(

                            builder: (context, state) {

                              return ValueListenableBuilder(

                                valueListenable:
                                isPasswordHidden,

                                builder:
                                    (context,
                                    value,
                                    child) {

                                  return CustomTextField(

                                    textInputAction:
                                    TextInputAction.next,

                                    controller:
                                    passwordController,

                                    hintText:
                                    "Enter Password",

                                    obscureText:
                                    value,

                                    prefixIcon:
                                    Icons.lock_outline,

                                    onToggle: () {

                                      isPasswordHidden
                                          .value =
                                      !isPasswordHidden
                                          .value;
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

                          const SizedBox(height: 12),

                          BlocBuilder<
                              AuthBloc,
                              AuthState>(

                            builder: (context, state) {

                              return ValueListenableBuilder(

                                valueListenable:
                                isConfirmPasswordHidden,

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

                                        SignupEvent(

                                          email:
                                          emailController
                                              .text
                                              .trim(),

                                          password:
                                          passwordController
                                              .text
                                              .trim(),

                                          confirmpassword:
                                          confirmPasswordController
                                              .text
                                              .trim(),
                                        ),
                                      );
                                    },

                                    controller:
                                    confirmPasswordController,

                                    hintText:
                                    "Confirm Password",

                                    obscureText:
                                    value,

                                    prefixIcon:
                                    Icons.lock_outline,

                                    onToggle: () {

                                      isConfirmPasswordHidden
                                          .value =
                                      !isConfirmPasswordHidden
                                          .value;
                                    },

                                    errorText:
                                    state is AuthValidationError
                                        ? state.confirmPasswordError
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

                                  style:
                                  ElevatedButton.styleFrom(

                                    backgroundColor:
                                    backgroundColor
                                        .AppColors
                                        .primaryButton,

                                    shape:
                                    RoundedRectangleBorder(

                                      borderRadius:
                                      BorderRadius.circular(
                                        30,
                                      ),
                                    ),
                                  ),

                                  onPressed: () {

                                    context
                                        .read<AuthBloc>()
                                        .add(

                                      SignupEvent(

                                        email:
                                        emailController
                                            .text
                                            .trim(),

                                        password:
                                        passwordController
                                            .text
                                            .trim(),

                                        confirmpassword:
                                        confirmPasswordController
                                            .text
                                            .trim(),
                                      ),
                                    );
                                  },

                                  child: const Text(

                                    "Sign Up",

                                    style: TextStyle(

                                      fontSize: 18,

                                      fontWeight:
                                      FontWeight.bold,

                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),

                          const SizedBox(height: 25),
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