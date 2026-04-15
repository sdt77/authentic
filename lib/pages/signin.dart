import 'package:authentic/Widget/button.dart';
import 'package:authentic/fihcier_configuration.dart';
import 'package:authentic/methode/AuthServices.dart';
import 'package:authentic/pages/home.dart';
import 'package:authentic/pages/login.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() => _SigninState();
}

class _SigninState extends State<Signin> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthService _authService = AuthService();

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _signUp() async {
    try {
      final username = _usernameController.text.trim();
      final email = _emailController.text.trim();
      final password = _passwordController.text.trim();

      if (email.isEmpty || password.isEmpty || username.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Veuillez remplir tous les champs')),
        );
        return;
      }

      final User? user = await _authService.SignUpMailPass(email, password);
      if (user != null) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const Home()),
              (route) => false,
        );

      }
    } on FirebaseAuthException catch (e) {
      String message = "Erreur d'inscription";
      if (e.code == 'weak-password') {
        message = 'Le mot de passe est trop faible';
      } else if (e.code == 'email-already-in-use') {
        message = 'Un compte existe déjà avec cet email';
      } else if (e.code == 'invalid-email') {
        message = 'Email invalide';
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Une erreur est survenue')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
            gradient: LinearGradient(
                colors: [Color(0xFF4C6C49), Color(0xFF121212)]
            )
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextFieldPersonnalise(
                controller: _usernameController,
                labelText: 'Username',
                hintText: 'Entrez votre nom d\'utilisateur',
                prefixIcon: Icons.person
            ),
            SizedBox(height: ScreenUtils.screenHeight(context) * 0.01),
            TextFieldPersonnalise(
                controller: _emailController,
                labelText: 'Email',
                hintText: 'Entrez votre email',
                prefixIcon: Icons.email
            ),
            SizedBox(height: ScreenUtils.screenHeight(context) * 0.01),
            TextFieldPersonnalise(
                controller: _passwordController,
                labelText: 'Password',
                hintText: 'Entrez votre mot de passe',
                prefixIcon: Icons.lock,
                obscureText: true
            ),
            SizedBox(height: ScreenUtils.screenHeight(context) * 0.02),
            ConnectButton(
              onPressed: _signUp,
              text: 'S\'inscrire',
              textStyle: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            Textbuttonbuild(
                text: 'Déjà un compte? Connectez-vous',
                onPressed: () {
                  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => Login())
                  );
                }
            ),
          ],
        ),
      ),
    );
  }
}