import 'package:flutter/material.dart';
import 'package:frontend/screens/signup_screen.dart';
import 'package:frontend/utils/colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login_screen.dart';

class GetStartedScreen extends StatefulWidget {
  const GetStartedScreen({super.key});

  @override
  State<GetStartedScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<GetStartedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Title
              Text(
                'Expenses Tracker',
                style: TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              // Image.asset(
              //   'assets/images/overallui.png',
              //   width: 150,
              //   height: 150,
              //   fit: BoxFit.contain,
              // ),
              const Text(
                'Track • Save • Grow',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),

              const SizedBox(height: 45),

              // Login Button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.loginButtonBgColor,
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                  );
                },
                child: Text(
                  'Login',
                  style: TextStyle(
                    fontSize: 20,
                    color: AppColors.textWhiteColor,
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Signup
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.loginButtonBgColor,
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SignUpScreen(),
                    ),
                  );
                },
                child: Text(
                  'Signup',
                  style: TextStyle(
                    fontSize: 20,
                    color: AppColors.textWhiteColor,
                  ),
                ),
              ),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   children: [
              //     const Text(
              //       "Don't have an account : ",
              //       style: TextStyle(fontSize: 16, color: Colors.white70),
              //     ),
              //     GestureDetector(
              //       onTap: () {
              //         Navigator.pushReplacement(
              //           context,
              //           MaterialPageRoute(
              //             builder: (context) => const SignUpScreen(),
              //           ),
              //         );
              //       },
              //       child: const Text(
              //         "Signup",
              //         style: TextStyle(
              //           fontSize: 16,
              //           color: AppColors.textWhiteColor,
              //           fontWeight: FontWeight.bold,
              //         ),
              //       ),
              //     ),
              //   ],
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
