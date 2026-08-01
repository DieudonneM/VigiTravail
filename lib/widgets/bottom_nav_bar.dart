import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const BottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Accueil',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.report_problem),
          label: 'Dénoncer',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.track_changes),
          label: 'Suivi',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Mon Espace',
        ),
      ],
      currentIndex: selectedIndex,
      selectedItemColor: const Color(0xFF134294),
      unselectedItemColor: Colors.grey,
      onTap: onItemTapped,
      type: BottomNavigationBarType.fixed,
    );
  }
}
