import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';

class MinisterCard extends StatelessWidget {
  const MinisterCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(10),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(color: AppTheme.cardBorderColor, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                _buildPortrait(),
                const SizedBox(height: 32),
                _buildTitles(),
                const SizedBox(height: 32),
                _buildMessage(),
                const SizedBox(height: 32),
                _buildReadMoreButton(),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
      child: Row(
        children: [
          Container(
            width: 3,
            height: 16,
            decoration: BoxDecoration(
              color: AppTheme.accentGold,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          const Text(
            'MESSAGE DU MINISTRE',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: AppTheme.primaryBlue,
              letterSpacing: 2.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPortrait() {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Transform.translate(
            offset: const Offset(15, 15),
            child: Container(
              width: 240,
              height: 340,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppTheme.accentGold.withAlpha(51), width: 1),
              ),
            ),
          ),
          Container(
            width: 240,
            height: 340,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white, width: 4),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(38),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
              image: const DecorationImage(
                image: AssetImage('medias/Min_MASS_PROFILE.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitles() {
    return Column(
      children: [
        const Text(
          'SEM Férdinand MASSAMBA',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w900,
            color: AppTheme.primaryBlue,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: AppTheme.primaryBlue.withAlpha(13),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            'Ministre de l\'Emploi et du Travail',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: AppTheme.primaryBlue.withAlpha(179),
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMessage() {
    return const Text(
      'Chers travailleurs, employeurs et partenaires sociaux,\n\n'
      'La République Démocratique du Congo s’est engagée résolument sur la voie de la promotion du travail décent, du respect des droits des travailleurs et du renforcement de la justice sociale.\n\n'
      'Aucun développement durable ne peut être envisagé dans un environnement où les abus, les discriminations ou les violations de la législation du travail demeurent impunis. Cette plateforme est votre outil...',
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 14,
        height: 1.8,
        color: Colors.black87,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  Widget _buildReadMoreButton() {
    return Center(
      child: OutlinedButton(
        onPressed: () {
          HapticFeedback.lightImpact();
        },
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Color(0xFFE0E4E8)),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'LIRE LA SUITE',
              style: TextStyle(
                color: AppTheme.primaryBlue,
                fontWeight: FontWeight.w800,
                fontSize: 12,
                letterSpacing: 1.1,
              ),
            ),
            SizedBox(width: 12),
            Icon(Icons.arrow_forward_ios, size: 12, color: AppTheme.primaryBlue),
          ],
        ),
      ),
    );
  }
}
