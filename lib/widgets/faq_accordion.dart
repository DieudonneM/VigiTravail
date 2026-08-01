import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class FaqAccordion extends StatelessWidget {
  const FaqAccordion({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'CENTRE D\'AIDE',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: AppTheme.primaryBlue,
              letterSpacing: 2.0,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Questions Fréquentes',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: AppTheme.primaryBlue,
            ),
          ),
          const SizedBox(height: 24),
          _buildFaqItem(
            'Est-ce vraiment anonyme ?',
            'Absolument. La plateforme est conçue pour protéger l\'identité des dénonciateurs. Aucune donnée personnelle n\'est transmise sans votre consentement explicite.',
          ),
          const SizedBox(height: 12),
          _buildFaqItem(
            'Quels types d\'abus puis-je signaler ?',
            'Tout manquement au code du travail : arriérés de salaire, conditions d\'hygiène déplorables, harcèlement, licenciement abusif, travail des enfants, etc.',
          ),
        ],
      ),
    );
  }

  Widget _buildFaqItem(String question, String answer) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.cardBorderColor),
      ),
      child: ExpansionTile(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
        collapsedShape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
        title: Text(
          question,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 15,
            color: AppTheme.primaryBlue,
          ),
        ),
        iconColor: AppTheme.accentGold,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Text(
              answer,
              style: TextStyle(
                fontSize: 14,
                color: Colors.black.withAlpha(153),
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
