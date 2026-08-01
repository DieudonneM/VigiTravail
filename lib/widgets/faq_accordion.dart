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
          const SizedBox(height: 8),
          Text(
            'Retrouvez rapidement les réponses essentielles avant de déposer ou suivre votre dossier.',
            style: TextStyle(
              fontSize: 14,
              height: 1.5,
              color: Colors.black.withAlpha(150),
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
          const SizedBox(height: 12),
          _buildFaqItem(
            'Puis-je joindre des preuves ?',
            'Oui. Vous pouvez ajouter des pièces justificatives (captures, photos, documents) pour appuyer votre signalement.',
          ),
          const SizedBox(height: 12),
          _buildFaqItem(
            'Combien de temps prend le dépôt ?',
            'Le dépôt complet prend généralement entre 2 et 5 minutes selon le niveau de détail fourni.',
          ),
          const SizedBox(height: 12),
          _buildFaqItem(
            'Comment suivre mon dossier ?',
            'Après soumission, utilisez votre code de suivi dans la section dédiée pour consulter les mises à jour en temps réel.',
          ),
          const SizedBox(height: 20),
          _buildHelpCard(context),
        ],
      ),
    );
  }

  Widget _buildHelpCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.cardBorderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Besoin d\'aide supplémentaire ?',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: AppTheme.primaryBlue,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Notre équipe peut vous orienter si votre situation ne figure pas dans les questions ci-dessus.',
            style: TextStyle(
              fontSize: 13,
              color: Colors.black.withAlpha(145),
              height: 1.45,
            ),
          ),
          const SizedBox(height: 14),
          OutlinedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Utilisez les contacts en bas de page pour assistance.')),
              );
            },
            icon: const Icon(Icons.support_agent_rounded, size: 18),
            label: const Text('Contacter l\'assistance'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppTheme.primaryBlue,
              side: BorderSide(color: AppTheme.primaryBlue.withAlpha(80)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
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
