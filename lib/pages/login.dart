import 'package:authentic/Widget/button.dart';
import 'package:authentic/fihcier_configuration.dart';
import 'package:authentic/pages/forgotpassword.dart';
import 'package:authentic/methode/AuthServices.dart';
import 'package:authentic/pages/home.dart';
import 'package:authentic/pages/settings.dart';
import 'package:authentic/pages/signin.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});
  @override
  State<Login> createState() => _LoginState();
}
class _LoginState extends State<Login> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthService _authService = AuthService();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() async {
    final String email = _emailController.text.trim();
    final String password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill out all fields')),
      );
      return;
    }

    try {
      final User? user = await _authService.SignInMailPass(email, password);
      if (user != null) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => Home()),
              (route) => false,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Login failed')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error during login: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(

      body: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
            gradient: LinearGradient(
                colors: [
                  Color(0xFF4C6C49),
                  Color(0xFF121212)
                ]
            )
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox( height: ScreenUtils.screenHeight(context) * 0.01),
            TextFieldPersonnalise(
                controller: _emailController,
                labelText: 'mail',
                hintText: 'enter your mail',
                prefixIcon: Icons.mail_outline_outlined
            ),
            SizedBox( height: ScreenUtils.screenHeight(context) * 0.01),
            TextFieldPersonnalise(
                controller: _passwordController,
                labelText: 'Password',
                hintText: 'enter your password',
                prefixIcon: Icons.password_outlined
            ),

            SizedBox( height: ScreenUtils.screenHeight(context) * 0.02),

            ConnectButton(
              onPressed: _login,
              text: 'signUp', textStyle: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),

            ),
            Align(
              alignment: Alignment.topRight,
              child: Textbuttonbuild(
                  text: 'dont/t have an account? Sign Up',
                  onPressed: () {
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => Signin())
                    );
                  }
              ),

            ),
            Text('or login with'),

          ],
        ),
      ),
    );
  }
}