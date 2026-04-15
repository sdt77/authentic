import 'package:authentic/pages/login.dart';
import 'package:authentic/pages/signin.dart';
import 'package:flutter/material.dart';
import 'package:authentic/fihcier_configuration.dart';
import 'package:authentic/Widget/button.dart';


class Connection extends StatefulWidget {
  const Connection({super.key});

  @override
  State<Connection> createState() => _ConnectionState();
}

class _ConnectionState extends State<Connection> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF4C6C49),
      body: Stack(
        children: [
          Image.asset(
            'assets/article/image.jpeg',
            fit: BoxFit.cover,
            height: ScreenUtils.screenHeight(context) * 1,
          ),

          Positioned(
            bottom: 150,
            left: 50,
            right: 50,
            child: ConnectButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Login())
                  );
                },
                text: 'Login'),
          ),

          Positioned(
            bottom: 80,
            left: 50,
            right: 50,
            child: Textbuttonbuild(
                text: 'dont/t have an account? Sign Up',
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Signin())
                  );
                }
            ),
          ),

        ],
      ),
    );
  }
}




