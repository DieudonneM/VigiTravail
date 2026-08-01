import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AProposScreen extends StatefulWidget {
  const AProposScreen({super.key});

  @override
  State<AProposScreen> createState() => _AProposScreenState();
}

class _AProposScreenState extends State<AProposScreen> {
  final List<bool> _showValues = List.generate(8, (_) => false);
  final List<bool> _showSections = List.generate(8, (_) => false);

  // Couleurs basées sur votre thème
  static const Color primaryBlue = Color(0xFF134294);
  static const Color primaryLight = Color(0xFF1E5BB5);

  @override
  void initState() {
    super.initState();

    for (var i = 0; i < _showValues.length; i++) {
      Future.delayed(Duration(milliseconds: 120 * i), () {
        if (mounted) setState(() => _showValues[i] = true);
      });
    }

    for (var i = 0; i < _showSections.length; i++) {
      Future.delayed(Duration(milliseconds: 180 + (110 * i)), () {
        if (mounted) setState(() => _showSections[i] = true);
      });
    }
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (_) {}
  }

  Widget _sectionTitle(String text, {IconData? icon}) => LayoutBuilder(builder: (context, constraints) {
        return Padding(
          padding: const EdgeInsets.only(top: 8.0, bottom: 10.0),
          child: Row(
            children: [
              if (icon != null)
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: primaryBlue.withAlpha(30),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 18, color: primaryBlue),
                ),
              if (icon != null) const SizedBox(width: 10),
              Expanded(
                child: Text(text, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: primaryBlue)),
              ),
            ],
          ),
        );
      });

  Widget _animatedValueCard(int idx, IconData icon, String title, String desc) {
    return AnimatedSlide(
      offset: _showValues[idx] ? Offset.zero : const Offset(0, 0.06),
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOut,
      child: AnimatedOpacity(
        opacity: _showValues[idx] ? 1 : 0,
        duration: const Duration(milliseconds: 350),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE8EEF7)),
            boxShadow: [
              BoxShadow(color: primaryBlue.withAlpha(15), blurRadius: 12, offset: const Offset(0, 6)),
            ],
          ),
          child: _valueTile(icon, title, desc),
        ),
      ),
    );
  }

  Widget _animatedSectionCard(int idx, Widget child) {
    return AnimatedSlide(
      offset: _showSections[idx] ? Offset.zero : const Offset(0, 0.06),
      duration: const Duration(milliseconds: 360),
      curve: Curves.easeOut,
      child: AnimatedOpacity(
        opacity: _showSections[idx] ? 1 : 0,
        duration: const Duration(milliseconds: 360),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _animatedSectionCard(0, Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [primaryBlue, primaryLight],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(color: primaryBlue.withAlpha(45), blurRadius: 20, offset: const Offset(0, 12)),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 74,
                          height: 74,
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(color: Colors.white.withAlpha(40), borderRadius: BorderRadius.circular(18)),
                          child: Image.asset('medias/logo_min.png', fit: BoxFit.contain),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('À PROPOS DE NOUS', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
                              SizedBox(height: 6),
                              Text('Découvrez notre mission et nos valeurs pour protéger les droits des travailleurs en RDC.', style: TextStyle(color: Colors.white70, height: 1.4, fontSize: 13)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _heroPill('Signalement confidentiel'),
                        _heroPill('Suivi sécurisé'),
                        _heroPill('Protection des droits'),
                      ],
                    ),
                  ],
                ),
              )),
              const SizedBox(height: 16),

              _animatedSectionCard(1, Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _sectionTitle('Notre mission', icon: Icons.flag_outlined),
                      const Text(
                        'La Plateforme de Gestion des Dénonciations du Ministère de l\'Emploi et du Travail a pour mission de garantir un mécanisme sécurisé, confidentiel et accessible permettant aux travailleurs, employeurs et autres parties prenantes de signaler toute violation de la législation du travail en République Démocratique du Congo. Elle contribue à la promotion du respect des droits des travailleurs, au renforcement de la justice sociale, à l\'amélioration des conditions de travail et à l\'application effective des dispositions du Code du travail, dans le strict respect des principes de confidentialité, d\'impartialité et de protection des dénonciateurs..',
                        style: TextStyle(fontSize: 14.5, height: 1.6),
                      ),
                    ],
                  ),
                ),
              )),
              const SizedBox(height: 12),

              _animatedSectionCard(2, Column(
                children: [
                  _sectionTitle('Nos valeurs', icon: Icons.auto_awesome_outlined),
                  _animatedValueCard(0, Icons.lock_person_outlined, 'Confidentialité', 'Nous garantissons la protection des informations et de l\'identité des dénonciateurs afin d\'assurer un traitement sécurisé des signalements.'),
                  const SizedBox(height: 8),
                  _animatedValueCard(1, Icons.verified_outlined, 'Intégrité', 'Nous agissons avec honnêteté, impartialité et transparence dans l\'examen de chaque dénonciation.'),
                  const SizedBox(height: 8),
                  _animatedValueCard(2, Icons.policy_outlined, 'Respect des droits', 'Nous veillons à la promotion et à la protection des droits des travailleurs et des employeurs, conformément au Code du travail de la RDC et aux conventions internationales ratifiées.'),
                  const SizedBox(height: 8),
                  _animatedValueCard(3, Icons.balance_outlined, 'Équité', 'Chaque dénonciation est traitée de manière objective, sans discrimination, favoritisme ni parti pris.'),
                  const SizedBox(height: 8),
                  _animatedValueCard(4, Icons.task_alt_outlined, 'Responsabilité', 'Nous nous engageons à assurer un suivi rigoureux des dossiers et à contribuer à l\'application effective de la législation du travail.'),
                  const SizedBox(height: 8),
                  _animatedValueCard(5, Icons.health_and_safety_outlined, 'Protection des dénonciateurs', 'Nous encourageons les signalements de bonne foi et veillons à protéger les personnes contre toute forme de représailles.'),
                  const SizedBox(height: 8),
                  _animatedValueCard(6, Icons.devices_outlined, 'Accessibilité', 'Nous facilitons l\'accès à la plateforme afin que toute personne concernée puisse signaler une violation de ses droits, où qu\'elle se trouve sur le territoire national.'),
                  const SizedBox(height: 8),
                  _animatedValueCard(7, Icons.business_center_outlined, 'Professionnalisme', 'Nous mettons en œuvre des procédures fiables, efficaces et conformes aux normes administratives et juridiques pour garantir un service de qualité.'),
                ],
              )),
              const SizedBox(height: 12),

              _animatedSectionCard(3, Column(
                children: [
                  _sectionTitle('Qui sommes-nous ?', icon: Icons.group_outlined),
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                    child: const Padding(
                      padding: EdgeInsets.all(14.0),
                      child: Text(
                        'Nous sommes le Ministère de l\'Emploi et Travail de la République Démocratique du Congo, responsable de la protection des droits des travailleurs et de l\'application de la législation du travail. Cette plateforme représente notre engagement à offrir aux citoyens un moyen efficace et accessible de signaler les violations de leurs droits.',
                        style: TextStyle(fontSize: 14.5, height: 1.6),
                      ),
                    ),
                  ),
                ],
              )),
              const SizedBox(height: 12),

              _animatedSectionCard(4, Column(
                children: [
                  _sectionTitle('Qui peut dénoncer ?', icon: Icons.person_outline),
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                    child: Padding(
                      padding: const EdgeInsets.all(14.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Toute personne victime, témoin ou ayant connaissance d\'une situation susceptible de constituer un abus, une violation de la législation du travail ou une pratique irrégulière dans le monde professionnel peut déposer un signalement via cette plateforme.', style: TextStyle(fontSize: 14.5, height: 1.5)),
                          const SizedBox(height: 16),
                          _bulletCard(Icons.work_outline, 'Les travailleurs des secteurs public et privé'),
                          _bulletCard(Icons.person_search_outlined, 'Les demandeurs d\'emploi'),
                          _bulletCard(Icons.school_outlined, 'Les apprentis, stagiaires et personnes en formation'),
                          _bulletCard(Icons.groups_outlined, 'Les représentants des organisations syndicales'),
                          _bulletCard(Icons.business_outlined, 'Les employeurs (pour signaler une non-conformité)'),
                          _bulletCard(Icons.visibility_outlined, 'Les collègues ou témoins directs des faits'),
                          _bulletCard(Icons.family_restroom_outlined, 'Les membres de la famille (si justifié)'),
                        ],
                      ),
                    ),
                  ),
                ],
              )),
              const SizedBox(height: 12),

              _animatedSectionCard(5, Column(
                children: [
                  _sectionTitle('Pour quelle finalité ?', icon: Icons.bolt_outlined),
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                    child: Padding(
                      padding: const EdgeInsets.all(14.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Cette plateforme facilite le signalement des abus pour contribuer à un environnement professionnel sûr, équitable et conforme à la législation.', style: TextStyle(fontSize: 14.5, height: 1.5)),
                          const SizedBox(height: 16),
                          _finalityItem(Icons.security, 'Renforcer la protection des travailleurs'),
                          _finalityItem(Icons.thumb_up_alt_outlined, 'Promouvoir le travail décent'),
                          _finalityItem(Icons.gavel_outlined, 'Encourager le respect de la législation sociale'),
                          _finalityItem(Icons.assignment_turned_in_outlined, 'Faciliter le traitement par les services compétents'),
                          _finalityItem(Icons.search_off_outlined, 'Prévenir et détecter les pratiques abusives'),
                          _finalityItem(Icons.trending_up_outlined, 'Améliorer la gouvernance et la transparence'),
                        ],
                      ),
                    ),
                  ),
                ],
              )),
              const SizedBox(height: 12),

              _animatedSectionCard(6, Column(
                children: [
                  _sectionTitle('Notre engagement', icon: Icons.favorite_outline),
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                    child: Padding(
                      padding: const EdgeInsets.all(14.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _engagementTile(Icons.verified_user_outlined, 'Traitement sérieux et diligence de chaque dossier'),
                          _engagementTile(Icons.lock_outline, 'Garantie de confidentialité complète des données'),
                          _engagementTile(Icons.balance_outlined, 'Enquêtes menées avec totale impartialité'),
                          _engagementTile(Icons.auto_fix_high_outlined, 'Mise en œuvre de mesures correctives appropriées'),
                          _engagementTile(Icons.history_edu_outlined, 'Suivi transparent du traitement des signalements'),
                        ],
                      ),
                    ),
                  ),
                ],
              )),
              const SizedBox(height: 12),

              _animatedSectionCard(7, Column(
                children: [
                  _sectionTitle('Nous contacter', icon: Icons.contact_support_outlined),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFFE8EEF7)),
                      boxShadow: [
                        BoxShadow(color: primaryBlue.withAlpha(15), blurRadius: 14, offset: const Offset(0, 8)),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(14.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Ministère de l\'Emploi et du Travail', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                          const SizedBox(height: 8),
                          _contactRow(Icons.phone_outlined, '+243 816 719 709'),
                          const SizedBox(height: 6),
                          _contactRow(Icons.email_outlined, 'contact@denonciation-abus-rdc.net', onTap: () => _openUrl('mailto:contact@denonciation-abus-rdc.net')),
                        ],
                      ),
                    ),
                  ),
                ],
              )),

              const SizedBox(height: 20),
              const Center(child: Text('© 2026 Gestion des Dénonciations | Développé par NUR SARL', style: TextStyle(color: Colors.black54, fontSize: 12))),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _valueTile(IconData icon, String title, String desc) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: primaryBlue.withAlpha(25), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, size: 22, color: primaryBlue),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                const SizedBox(height: 4),
                Text(desc, style: const TextStyle(fontSize: 13, color: Colors.black87, height: 1.4)),
              ],
            ),
          ),
        ],
      );

  Widget _heroPill(String text) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(45),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: Colors.white.withAlpha(60)),
        ),
        child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
      );

  Widget _contactRow(IconData icon, String text, {VoidCallback? onTap}) {
    final content = Row(
      children: [
        Icon(icon, color: primaryBlue, size: 18),
        const SizedBox(width: 10),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
      ],
    );

    if (onTap == null) {
      return content;
    }

    return InkWell(onTap: onTap, borderRadius: BorderRadius.circular(10), child: Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: content));
  }

  Widget _bulletCard(IconData icon, String text) => Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: primaryBlue.withAlpha(10),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: primaryBlue.withAlpha(20)),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: primaryBlue),
            const SizedBox(width: 12),
            Expanded(child: Text(text, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w500))),
          ],
        ),
      );

  Widget _finalityItem(IconData icon, String text) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(color: Color(0xFFE0F2FE), shape: BoxShape.circle),
              child: Icon(icon, size: 14, color: const Color(0xFF0369A1)),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(text, style: const TextStyle(fontSize: 14, height: 1.3))),
          ],
        ),
      );

  Widget _engagementTile(IconData icon, String text) => Container(
        margin: const EdgeInsets.only(bottom: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: primaryBlue, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(text, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, height: 1.3)),
                  const SizedBox(height: 4),
                  Container(height: 1, width: 40, color: primaryBlue.withAlpha(50)),
                ],
              ),
            ),
          ],
        ),
      );
}
