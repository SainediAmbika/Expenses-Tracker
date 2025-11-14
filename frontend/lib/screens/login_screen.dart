// import 'package:flutter/material.dart';
// import 'package:frontend/screens/get_started_screen.dart';
// import 'package:frontend/screens/signup_screen.dart';
// import 'package:frontend/utils/colors.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   TextEditingController emailController = TextEditingController();
//   TextEditingController passwordController = TextEditingController();
//   final bool _isInvalid = false;
//   late SharedPreferences prefs;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 24.0),
//         child: Center(
//           child: SingleChildScrollView(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 IconButton(
//                   onPressed: () {
//                     Navigator.pop(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => const GetStartedScreen(),
//                       ),
//                     );
//                   },
//                   icon: Icon(Icons.arrow_back, color: Colors.white, size: 30),
//                 ),
//                 // Title
//                 Text(
//                   'Expenses Tracker',
//                   style: TextStyle(
//                     fontSize: 35,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                   ),
//                 ),
//                 const SizedBox(height: 45),

//                 // Email Field
//                 TextField(
//                   controller: emailController,
//                   keyboardType: TextInputType.emailAddress,
//                   style: TextStyle(color: Colors.white),
//                   decoration: InputDecoration(
//                     prefixIcon: const Icon(Icons.email, color: Colors.white),
//                     hintText: 'Email',
//                     hintStyle: TextStyle(color: AppColors.coloredTextColor),
//                     filled: true,
//                     fillColor: AppColors.textfiledBgColor, // Dark blue input
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                       borderSide: BorderSide.none,
//                     ),
//                     errorText: _isInvalid ? "Enter a valid email" : null,
//                     errorStyle: TextStyle(color: Colors.red[700]),
//                   ),
//                 ),
//                 const SizedBox(height: 20),

//                 // Password Field
//                 TextField(
//                   controller: passwordController,
//                   obscureText: true,
//                   style: TextStyle(color: Colors.white),
//                   decoration: InputDecoration(
//                     prefixIcon: Icon(Icons.lock, color: Colors.white),
//                     hintText: 'Password',
//                     hintStyle: TextStyle(color: AppColors.coloredTextColor),
//                     filled: true,
//                     fillColor: AppColors.textfiledBgColor,
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                       borderSide: BorderSide.none,
//                     ),
//                     errorText: _isInvalid ? "Enter a valid email" : null,
//                     errorStyle: TextStyle(color: Colors.red[700]),
//                   ),
//                 ),
//                 const SizedBox(height: 30),

//                 // Login Button
//                 ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppColors.loginButtonBgColor,
//                     minimumSize: Size(double.infinity, 50),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   onPressed: () {
//                     // Handle login
//                   },
//                   child: Text(
//                     'Login',
//                     style: TextStyle(
//                       fontSize: 20,
//                       color: AppColors.textWhiteColor,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 30),

//                 // Signup
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Text(
//                       "Don't have an account : ",
//                       style: TextStyle(fontSize: 16, color: Colors.white70),
//                     ),
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.pushReplacement(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => const SignUpScreen(),
//                           ),
//                         );
//                       },
//                       child: const Text(
//                         "Signup",
//                         style: TextStyle(
//                           fontSize: 16,
//                           color: AppColors.textWhiteColor,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:frontend/screens/get_started_screen.dart';
import 'package:frontend/screens/home_screen.dart';
import 'package:frontend/screens/signup_screen.dart';
import 'package:frontend/utils/colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final bool _isInvalid = false;
  late SharedPreferences prefs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor, // Optional
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const GetStartedScreen()),
            );
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Title
                const Text(
                  'Expenses Tracker',
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 45),

                // Email Field
                TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.email, color: Colors.white),
                    hintText: 'Email',
                    hintStyle: TextStyle(color: AppColors.coloredTextColor),
                    filled: true,
                    fillColor: AppColors.textfiledBgColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    errorText: _isInvalid ? "Enter a valid email" : null,
                    errorStyle: TextStyle(color: Colors.red[700]),
                  ),
                ),

                const SizedBox(height: 20),

                // Password Field
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.lock, color: Colors.white),
                    hintText: 'Password',
                    hintStyle: TextStyle(color: AppColors.coloredTextColor),
                    filled: true,
                    fillColor: AppColors.textfiledBgColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    errorText: _isInvalid ? "Enter a valid email" : null,
                    errorStyle: TextStyle(color: Colors.red[700]),
                  ),
                ),

                const SizedBox(height: 30),

                // Login Button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.loginButtonBgColor,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 20,
                      color: AppColors.textWhiteColor,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Signup
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don't have an account? ",
                      style: TextStyle(fontSize: 16, color: Colors.white70),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignUpScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        "Signup",
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.textWhiteColor,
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
    );
  }
}
