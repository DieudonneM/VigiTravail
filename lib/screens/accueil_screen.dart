import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/hero_carousel.dart';
import '../widgets/minister_card.dart';
import '../widgets/process_stepper.dart';
import '../widgets/faq_accordion.dart';
import '../widgets/app_footer.dart';

class AccueilScreen extends StatefulWidget {
  final ValueChanged<int>? onNavigateToTab;

  const AccueilScreen({super.key, this.onNavigateToTab});

  @override
  State<AccueilScreen> createState() => _AccueilScreenState();
}

class _AccueilScreenState extends State<AccueilScreen> {
  // Les données pourraient être déplacées dans un modèle ou un provider plus tard
  final List<Map<String, String>> carouselData = [
    {
      'image': 'medias/CARROUSEL01.png',
      't1': 'STOP',
      't2': 'AUX ABUS',
      't3': 'AU TRAVAIL',
      'desc':
          'Signalez les violations des droits du travail en toute confidentialité et contribuez à un cadre professionnel plus juste, plus sûr et plus responsable.',
    },
    {
      'image': 'medias/CARROUSEL02.png',
      't1': 'DENONCEZ AVEC',
      't2': 'CONFIANCE',
      't3': 'DES MAINTENANT',
      'desc':
          "Déposez votre signalement, joignez vos preuves et suivez l'évolution de votre dossier avec une expérience numérique claire et professionnelle.",
    },
    {
      'image': 'medias/CARROUSEL03.png',
      't1': 'VOS MEILLEURES',
      't2': 'CONDITIONS AU TRAVAIL',
      't3': 'NOTRE PRIORITÉ',
      'desc':
          "Sous l'impulsion du Président de la République Félix-Antoine TSHISEKEDI TSHILOMBO, chaque Congolais doit travailler dans la dignité, la sécurité et le respect de ses droits.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppTheme.backgroundColor,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Semantics(
              container: true,
              label: 'Section principale de présentation',
              child: HeroCarousel(
                carouselData: carouselData,
                onPageChanged: (index) {
                  // Logique optionnelle si l'écran parent doit réagir
                },
                onPrimaryAction: () => widget.onNavigateToTab?.call(1),
              ),
            ),
            Semantics(
              container: true,
              label: 'Section message du ministre',
              child: const MinisterCard(),
            ),
            Semantics(
              container: true,
              label: 'Section étapes du processus',
              child: const ProcessStepper(),
            ),
            Semantics(
              container: true,
              label: 'Section questions fréquentes',
              child: const FaqAccordion(),
            ),
            Semantics(
              container: true,
              label: 'Pied de page institutionnel',
              child: const AppFooter(),
            ),
          ],
        ),
      ),
    );
  }
}
