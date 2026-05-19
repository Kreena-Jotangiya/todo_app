import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:todo_app/core/constants/app_image.dart';
import '../../../../core/constants/app_colors.dart'
as backgroundColor
    show AppColors;
import '../../../home/presentation/pages/home_screen.dart';
import 'login_screen.dart';
import 'signup_screen.dart';

class WelcomeScreen extends StatefulWidget {

  const WelcomeScreen({
    super.key,
  });

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {

  @override
  void initState() {super.initState();
    checkLogin();
  }

  void checkLogin() {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      Future.microtask(() {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const HomeScreen(),
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(

      backgroundColor: backgroundColor.AppColors.background,

      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    children: [

                      /// TOP IMAGE SECTION
                      Expanded(
                        flex: 5,
                        child: Container(
                          width: double.infinity,
                          decoration: const BoxDecoration(
                            color:
                            backgroundColor.AppColors.background,
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(40),
                              bottomRight: Radius.circular(40),
                            ),
                          ),

                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 20,
                            ),
                            child: Center(
                              child: Image.asset(
                                AppImages.welcome,
                                width: double.infinity,
                                height: height * 0.50,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                      ),

                      /// BOTTOM SECTION
                      Expanded(
                        flex: 4,

                        child: Padding(

                          padding:
                          const EdgeInsets.symmetric(
                            horizontal: 25,
                            vertical: 30,
                          ),

                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text(
                                "Hello",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 34,
                                  fontWeight: FontWeight.bold,
                                  color: backgroundColor.AppColors.text,
                                ),
                              ),

                              const SizedBox(height: 10),

                              const Text(

                                "Let's get work done",

                                textAlign: TextAlign.center,

                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey,
                                ),
                              ),

                              SizedBox(
                                height: height * 0.05,
                              ),

                              /// SIGN UP BUTTON
                              SizedBox(

                                width: double.infinity,
                                height: 55,

                                child: ElevatedButton(

                                  style:
                                  ElevatedButton.styleFrom(

                                    backgroundColor:
                                    backgroundColor.AppColors.secondaryButton,

                                    elevation: 0,

                                    shape:
                                    RoundedRectangleBorder(

                                      borderRadius:
                                      BorderRadius.circular(30),
                                    ),
                                  ),

                                  onPressed: () {

                                    Navigator.push(

                                      context,

                                      MaterialPageRoute(
                                        builder: (_) =>
                                        const SignupScreen(),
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
                              ),

                              const SizedBox(height: 20),

                              /// LOGIN BUTTON
                              SizedBox(

                                width: double.infinity,
                                height: 55,

                                child: ElevatedButton(

                                  style:
                                  ElevatedButton.styleFrom(

                                    backgroundColor:
                                    backgroundColor.AppColors.primaryButton,

                                    elevation: 0,

                                    shape:
                                    RoundedRectangleBorder(

                                      borderRadius:
                                      BorderRadius.circular(30),
                                    ),
                                  ),

                                  onPressed: () {

                                    Navigator.push(

                                      context,

                                      MaterialPageRoute(
                                        builder: (_) =>
                                        const LoginScreen(),
                                      ),
                                    );
                                  },

                                  child: const Text(

                                    "Sign In",

                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight:
                                      FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),

                              SizedBox(
                                height: height * 0.02,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
