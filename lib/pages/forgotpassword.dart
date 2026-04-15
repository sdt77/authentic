import 'package:authentic/Widget/button.dart';
import 'package:authentic/fihcier_configuration.dart';
import 'package:authentic/methode/AuthServices.dart';
import 'package:authentic/pages/login.dart';
import 'package:flutter/material.dart';


class Forgotpassword extends StatefulWidget {
  const Forgotpassword({super.key});

  @override
  State<Forgotpassword> createState() => _ForgotpasswordState();
}

class _ForgotpasswordState extends State<Forgotpassword> {
  final TextEditingController _emailController = TextEditingController();
  final AuthService _authService = AuthService();
  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void resetPassword () async {
    final String email = _emailController.text.trim();
    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please fill out all fields'))
      );
      return;
    }
    try {
      await _authService.sendPasswordResetEmail(email);
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Password reset email sent'))
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Password reset failed error $e '))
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
            TextFieldPersonnalise(
                controller: _emailController,
                labelText: 'labelText',
                hintText: 'hintText',
                prefixIcon: Icons.account_circle_outlined
            ),
            SizedBox(height: screenHeight * 0.05),
            ConnectButton(
                onPressed: resetPassword,
                text: 'reset'
            )


          ],
        ),
      ),
    );
  }
}