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
          const SizedBox(height: 8),
          Text(
            'Un parcours clair en 3 étapes pour agir vite et suivre votre dossier.',
            style: TextStyle(
              fontSize: 14,
              height: 1.5,
              color: Colors.black.withAlpha(150),
            ),
          ),
          const SizedBox(height: 32),
          _buildStepCard(
            stepNumber: '01',
            Icons.edit_note_rounded,
            'Remplir le formulaire',
            'Vous pouvez choisir l\'anonymat si vous le souhaitez.',
            'Durée estimée: 2-4 min',
            const Color(0xFFE3F2FD),
            showConnector: true,
          ),
          const SizedBox(height: 16),
          _buildStepCard(
            stepNumber: '02',
            Icons.security_rounded,
            'Enregistrement',
            'Connectez-vous pour un suivi complet de votre dossier.',
            'Durée estimée: moins de 1 min',
            const Color(0xFFE8F5E9),
            showConnector: true,
          ),
          const SizedBox(height: 16),
          _buildStepCard(
            stepNumber: '03',
            Icons.insights_rounded,
            'Restez informé',
            'Suivez l\'avancement en temps réel avec votre code.',
            'Mises à jour: en continu',
            const Color(0xFFFFF3E0),
            showConnector: false,
          ),
          const SizedBox(height: 26),
          _buildChecklistCard(),
        ],
      ),
    );
  }

  Widget _buildStepCard(
    IconData icon,
    String title,
    String desc,
    String eta,
    Color accentColor, {
    required String stepNumber,
    required bool showConnector,
  }) {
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              _buildPremiumIcon(icon, accentColor, stepNumber),
              if (showConnector)
                Container(
                  width: 2,
                  height: 28,
                  margin: const EdgeInsets.only(top: 10),
                  color: AppTheme.cardBorderColor,
                ),
            ],
          ),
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
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryBlue.withAlpha(10),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    eta,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppTheme.primaryBlue,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPremiumIcon(IconData icon, Color color, String stepNumber) {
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
          Positioned(
            right: 4,
            bottom: 4,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                stepNumber,
                style: const TextStyle(
                  fontSize: 9,
                  color: AppTheme.primaryBlue,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChecklistCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppTheme.cardBorderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.inventory_2_outlined, color: AppTheme.primaryBlue),
              SizedBox(width: 10),
              Text(
                'Ce dont vous aurez besoin',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.primaryBlue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _buildChecklistItem('Nom de l\'employeur ou de l\'entreprise'),
          _buildChecklistItem('Description factuelle de la situation'),
          _buildChecklistItem('Preuves utiles (facultatif): photos, documents'),
          _buildChecklistItem('Coordonnées de suivi (si non anonyme)'),
        ],
      ),
    );
  }

  Widget _buildChecklistItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 2),
            child: Icon(Icons.check_circle, size: 16, color: AppTheme.accentGold),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13,
                color: Colors.black.withAlpha(150),
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
