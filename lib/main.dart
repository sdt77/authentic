import 'package:authentic/methode/AuthServices.dart';
import 'package:authentic/methode/wrapper.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(
      MultiProvider(
          providers: [
            Provider<AuthService>(
              create: (_) => AuthService(),
            ),
          ],
      child: const Authentic()));
}
class Authentic extends StatefulWidget {
  const Authentic({super.key});
  @override
  State<Authentic> createState() => _AuthenticState();
}
class _AuthenticState extends State<Authentic> {
  final AuthService _authService = AuthService();
  final bool _isLoggedIn = false;

  final ThemeData _light = ThemeData(
      useMaterial3: true,

      textTheme: const TextTheme(
          displayLarge: TextStyle(fontSize: 25, color: Color(0xFF4C6C49)),
          displayMedium: TextStyle(fontSize: 20, color: Color(0xFF4C6C49)),
          labelLarge: TextStyle(fontSize: 30, color: Colors.white),
          bodyLarge: TextStyle(color: Colors.black),
          labelMedium: TextStyle(fontSize: 25, color: Color(0xFF4C6C49))

      ),

      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Color(0xFF4C6C49),
        selectedItemColor: Color(0xFFFFFFFF),
        unselectedItemColor: Colors.black,
      ),

      appBarTheme: AppBarTheme(
          color: Color(0xFF121212)
      ),
      scaffoldBackgroundColor: Color(0xFF121212),

      iconButtonTheme:  IconButtonThemeData(
          style: IconButton.styleFrom(
            foregroundColor: Color(0xFF4C6C49),
          )
      )

  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Authentic",
      debugShowCheckedModeBanner: false,
      theme: _light,
      home: Wrapper(),
    );
  }
}
