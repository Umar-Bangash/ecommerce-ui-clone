import 'package:flutter/material.dart';
import 'package:stylish/Authentication/login_page.dart';
import 'package:stylish/Authentication/signup_page.dart';

class AuthenticationPage extends StatelessWidget {
  const AuthenticationPage({super.key});

  final bool showLoginPage = true;
  @override
  Widget build(BuildContext context) {
    if (showLoginPage) {
      return const LoginPage();
    } else {
      return const SignUpPage();
    }
  }
}
