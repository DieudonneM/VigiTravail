import 'package:flutter/material.dart';

class TopAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onMenuPressed;
  final Function(int) onNavItemSelected;

  const TopAppBar({
    super.key,
    required this.onMenuPressed,
    required this.onNavItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: 80.0,
      backgroundColor: const Color(0xFF134294),
      elevation: 1,
      leading: IconButton(
        icon: const Icon(Icons.menu, color: Colors.white),
        onPressed: onMenuPressed,
      ),
      title: Row(
        children: [
          Image.asset(
            'medias/logo_min.png',
            height: 40,
          ),
          const SizedBox(width: 20),
          if (MediaQuery.of(context).size.width > 600) ...[
            _buildNavButton('Accueil', 0),
            _buildNavButton('Mon Espace', 3),
            _buildNavButton('Dashboard', 4),
            _buildNavButton('Dénoncer', 1),
            _buildNavButton('Suivi', 2),
            _buildNavButton('À Propos', 5),
          ],
        ],
      ),
    );
  }

  Widget _buildNavButton(String label, int index) {
    return TextButton(
      onPressed: index == -1 ? null : () => onNavItemSelected(index),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(80.0);
}
