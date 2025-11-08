import 'package:flutter/material.dart';

class BottomNavigations extends StatelessWidget {
  final int currentIndex;
  const BottomNavigations({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      backgroundColor: const Color.fromARGB(255, 0, 157, 255),
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.white.withValues(alpha: 0.5), // Jika tersedia
      selectedFontSize: 14,
      unselectedFontSize: 14,
      currentIndex: currentIndex,
      onTap: (value) {
        if (value == 0 && currentIndex != 0) {
          Navigator.pushReplacementNamed(context, '/');
        } else if (value == 1 && currentIndex != 1) {
          Navigator.pushReplacementNamed(context, '/favorite');
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(
          icon: Icon(Icons.sports_soccer),
          label: 'Teams',
        ),
      ],
    );
  }
}
