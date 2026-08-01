import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProcessStepper extends StatelessWidget {
  const ProcessStepper({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Processus Simple',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: AppTheme.primaryBlue,
              letterSpacing: 2.0,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Comment ça marche ?',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: AppTheme.primaryBlue,
            ),
          ),
          const SizedBox(height: 32),
          _buildStepCard(
            Icons.edit_note_rounded,
            'Remplir le formulaire',
            'Vous pouvez choisir l\'anonymat si vous le souhaitez.',
            const Color(0xFFE3F2FD),
          ),
          const SizedBox(height: 16),
          _buildStepCard(
            Icons.security_rounded,
            'Enregistrement',
            'Connectez-vous pour un suivi complet de votre dossier.',
            const Color(0xFFE8F5E9),
          ),
          const SizedBox(height: 16),
          _buildStepCard(
            Icons.insights_rounded,
            'Restez informé',
            'Suivez l\'avancement en temps réel avec votre code.',
            const Color(0xFFFFF3E0),
          ),
        ],
      ),
    );
  }

  Widget _buildStepCard(IconData icon, String title, String desc, Color accentColor) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppTheme.cardBorderColor.withAlpha(128), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryBlue.withAlpha(8),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildPremiumIcon(icon, accentColor),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 17,
                    color: AppTheme.primaryBlue,
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  desc,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.black.withAlpha(140),
                    height: 1.5,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPremiumIcon(IconData icon, Color color) {
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.withAlpha(25),
            color.withAlpha(5),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: color.withAlpha(40),
          width: 1,
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Subtle glow effect
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: color.withAlpha(20),
              shape: BoxShape.circle,
            ),
          ),
          Icon(
            icon,
            color: AppTheme.primaryBlue.withAlpha(230),
            size: 28,
          ),
          // Iridescent border highlight
          Positioned(
            top: 2,
            left: 2,
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(100),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
