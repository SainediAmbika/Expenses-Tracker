import 'package:flutter/material.dart';
import 'package:frontend/screens/get_started_screen.dart';
import 'package:frontend/screens/login_screen.dart';
import 'package:frontend/services/configuration.dart';
import 'package:frontend/utils/colors.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  TextEditingController signupuserNameController = TextEditingController();
  TextEditingController signupemailController = TextEditingController();
  TextEditingController signuppasswordController = TextEditingController();
  TextEditingController signupconfirmpasswordController =
      TextEditingController();

  bool _isPasswordMismatched = false;
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  var IPV4 = getLocalIpAddress();
  @override
  void initState() {
    super.initState();
    // Listen to both password fields for real-time mismatch detection
    signuppasswordController.addListener(_checkPasswordMatch);
    signupconfirmpasswordController.addListener(_checkPasswordMatch);
  }

  void _checkPasswordMatch() {
    setState(() {
      _isPasswordMismatched =
          signuppasswordController.text !=
              signupconfirmpasswordController.text &&
          signupconfirmpasswordController.text.isNotEmpty;
    });
  }

  void userSignup() async {
    if (_isPasswordMismatched) return; // Prevent signup if mismatch

    if (signupemailController.text.isNotEmpty &&
        signuppasswordController.text.isNotEmpty) {
      var regBody = {
        "username": signupuserNameController.text,
        "email": signupemailController.text,
        "password": signuppasswordController.text,
      };

      var response = await http.post(
        Uri.parse(signup),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(regBody),
      );

      var jsonResponse = jsonDecode(response.body);
      print("jsonResponse: $jsonResponse");
      if (jsonResponse['status'] == true) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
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
                Text(
                  "IpV4 Address: $IPV4",
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.coloredTextColor,
                  ),
                ),
                const Text(
                  'Expenses Tracker',
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 45),

                // Username
                TextField(
                  controller: signupuserNameController,
                  keyboardType: TextInputType.name,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.person, color: Colors.white),
                    hintText: 'User Name',
                    hintStyle: TextStyle(color: AppColors.coloredTextColor),
                    filled: true,
                    fillColor: AppColors.textfiledBgColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Email
                TextField(
                  controller: signupemailController,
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
                  ),
                ),
                const SizedBox(height: 20),

                // Password
                TextField(
                  controller: signuppasswordController,
                  obscureText: !_isPasswordVisible,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.lock, color: Colors.white),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                    ),
                    hintText: 'Password',
                    hintStyle: TextStyle(color: AppColors.coloredTextColor),
                    filled: true,
                    fillColor: AppColors.textfiledBgColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    errorText: _isPasswordMismatched
                        ? "Password Mismatched"
                        : null,
                    errorStyle: TextStyle(color: Colors.red[700]),
                  ),
                ),
                const SizedBox(height: 20),

                // Confirm Password
                TextField(
                  controller: signupconfirmpasswordController,
                  obscureText: !_isConfirmPasswordVisible,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.lock, color: Colors.white),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isConfirmPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          _isConfirmPasswordVisible =
                              !_isConfirmPasswordVisible;
                        });
                      },
                    ),
                    hintText: 'Confirm Password',
                    hintStyle: TextStyle(color: AppColors.coloredTextColor),
                    filled: true,
                    fillColor: AppColors.textfiledBgColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    errorText: _isPasswordMismatched
                        ? "Password Mismatched"
                        : null,
                    errorStyle: TextStyle(color: Colors.red[700]),
                  ),
                ),
                const SizedBox(height: 30),

                // Signup Button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.loginButtonBgColor,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: userSignup,
                  child: const Text(
                    'Signup',
                    style: TextStyle(
                      fontSize: 20,
                      color: AppColors.textWhiteColor,
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // Navigate to Login
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Already have an account? ",
                      style: TextStyle(fontSize: 16, color: Colors.white70),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        "Login",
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

  @override
  void dispose() {
    signupuserNameController.dispose();
    signupemailController.dispose();
    signuppasswordController.dispose();
    signupconfirmpasswordController.dispose();
    super.dispose();
  }
}
