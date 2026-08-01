import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';

class MinisterCard extends StatefulWidget {
  const MinisterCard({super.key});

  @override
  State<MinisterCard> createState() => _MinisterCardState();
}

class _MinisterCardState extends State<MinisterCard> {
  bool _isExpanded = false;

  static const String _excerpt =
      'Chers travailleurs, employeurs et partenaires sociaux,\n\n'
      'La République Démocratique du Congo s’est engagée résolument sur la voie de la promotion du travail décent, du respect des droits des travailleurs et du renforcement de la justice sociale.\n\n'
      'Cette plateforme est votre outil. Elle vous permet de dénoncer les abus, d’être entendu et de contribuer à un monde du travail plus juste.';

  static const String _fullMessage =
      'Chers travailleurs, employeurs et partenaires sociaux,\n\n'
      'La République Démocratique du Congo s’est engagée résolument sur la voie de la promotion du travail décent, du respect des droits des travailleurs et du renforcement de la justice sociale.\n\n'
      'Aucun développement durable ne peut être envisagé dans un environnement où les abus, les discriminations ou les violations de la législation du travail demeurent impunis.\n\n'
      'Cette plateforme est votre outil. Elle vous permet de dénoncer les abus, d’être entendu et de contribuer à un monde du travail plus juste, plus sûr et plus responsable.\n\n'
      'Je vous invite à utiliser ce dispositif avec responsabilité et confiance. Ensemble, protégeons la dignité au travail et consolidons l’état de droit social dans notre pays.';

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isWide = constraints.maxWidth >= 760;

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
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: isWide ? _buildWideLayout() : _buildNarrowLayout(),
              ),
              const SizedBox(height: 32),
            ],
          ),
        );
      },
    );
  }

  Widget _buildWideLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildPortrait(220),
        const SizedBox(width: 28),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTitles(),
              const SizedBox(height: 18),
              _buildMetaRow(),
              const SizedBox(height: 22),
              _buildMessage(),
              const SizedBox(height: 24),
              _buildReadMoreButton(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNarrowLayout() {
    return Column(
      children: [
        _buildPortrait(240),
        const SizedBox(height: 28),
        _buildTitles(),
        const SizedBox(height: 14),
        _buildMetaRow(),
        const SizedBox(height: 22),
        _buildMessage(),
        const SizedBox(height: 24),
        _buildReadMoreButton(),
      ],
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

  Widget _buildPortrait(double width) {
    final double height = width * 1.42;

    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Transform.translate(
            offset: const Offset(15, 15),
            child: Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppTheme.accentGold.withAlpha(51), width: 1),
              ),
            ),
          ),
          Container(
            width: width,
            height: height,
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'SEM Ferdinand MASSAMBA',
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

  Widget _buildMetaRow() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _buildMetaChip(Icons.verified_rounded, 'Message officiel'),
        _buildMetaChip(Icons.update_rounded, 'Mise à jour 2026'),
      ],
    );
  }

  Widget _buildMetaChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppTheme.primaryBlue.withAlpha(10),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppTheme.primaryBlue),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppTheme.primaryBlue,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessage() {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      child: Text(
        _isExpanded ? _fullMessage : _excerpt,
        key: ValueKey<bool>(_isExpanded),
        textAlign: TextAlign.left,
        style: const TextStyle(
          fontSize: 14,
          height: 1.75,
          color: Colors.black87,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  Widget _buildReadMoreButton() {
    return Center(
      child: OutlinedButton(
        onPressed: () {
          HapticFeedback.lightImpact();
          setState(() {
            _isExpanded = !_isExpanded;
          });
        },
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Color(0xFFE0E4E8)),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _isExpanded ? 'RÉDUIRE LE MESSAGE' : 'LIRE LA SUITE',
              style: TextStyle(
                color: AppTheme.primaryBlue,
                fontWeight: FontWeight.w800,
                fontSize: 12,
                letterSpacing: 1.1,
              ),
            ),
            SizedBox(width: 12),
            Icon(
              _isExpanded ? Icons.keyboard_arrow_up : Icons.arrow_forward_ios,
              size: 14,
              color: AppTheme.primaryBlue,
            ),
          ],
        ),
      ),
    );
  }
}
