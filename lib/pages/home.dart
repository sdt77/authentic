import 'package:authentic/pages/learn.dart';
import 'package:authentic/pages/messages.dart';
import 'package:authentic/pages/recystation.dart';
import 'package:authentic/pages/settings.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _currentIndex = 0; // Index pour la navigation

  // Méthode pour mettre à jour l'index de navigation

  final List<Widget> _screens = [
    Recystation(),
    Learn(),
    Messages(),
    Settings(),
  ];

  static const List<BottomNavigationBarItem> _bottomNavItems = [
    BottomNavigationBarItem(
      icon: Icon(Icons.home_outlined),
      label: 'home',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.book_online_outlined),
      label: 'Learn',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.message_outlined),
      label: 'Messages',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.account_circle_outlined),
      label: 'account',
    ),
  ];

  void setCurrentIndex(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: setCurrentIndex,
        iconSize: 30,
        type: BottomNavigationBarType.fixed,
        items: _bottomNavItems,
      ),
    );
  }
}
