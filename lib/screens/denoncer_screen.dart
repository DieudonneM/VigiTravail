import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class DenoncerScreen extends StatefulWidget {
  const DenoncerScreen({super.key});

  @override
  State<DenoncerScreen> createState() => _DenoncerScreenState();
}

class _DenoncerScreenState extends State<DenoncerScreen> {
  final _pageController = PageController();
  final _formKey = GlobalKey<FormState>();
  
  // Couleurs du thème
  static const Color primaryBlue = Color(0xFF134294);
  static const Color primaryLight = Color(0xFF1E5BB5);

  // Form Controllers
  final _employer = TextEditingController();
  final _offenderDetails = TextEditingController();
  final _companyAddress = TextEditingController();
  final _description = TextEditingController();
  final _cityController = TextEditingController();
  
  int _currentStep = 0;
  bool _submitting = false;
  final List<File> _selectedFiles = [];

  static const int _totalSteps = 5;

  @override
  void dispose() {
    _pageController.dispose();
    _employer.dispose();
    _offenderDetails.dispose();
    _companyAddress.dispose();
    _description.dispose();
    _cityController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < _totalSteps - 1) {
      _pageController.nextPage(duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      _pageController.previousPage(duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
    }
  }

  Future<void> _pickFiles() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(allowMultiple: true);
    if (result != null) {
      setState(() {
        _selectedFiles.addAll(result.paths.where((path) => path != null).map((path) => File(path!)));
      });
    }
  }

  Future<void> _submit() async {
    setState(() => _submitting = true);
    // Simulation d'envoi
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;
    setState(() => _submitting = false);
    _showSuccess();
  }

  void _showSuccess() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
      builder: (context) => Container(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Lottie.network(
              'https://assets10.lottiefiles.com/packages/lf20_rc67v4qs.json',
              width: 150,
              height: 150,
              repeat: false,
            ),
            const SizedBox(height: 16),
            const Text(
              'Dénonciation Envoyée !',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: primaryBlue),
            ),
            const SizedBox(height: 12),
            const Text(
              'Votre signalement a été reçu avec succès. Un inspecteur traitera votre dossier dans les plus brefs délais.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryBlue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('RETOUR'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _buildHeader(),
                const SizedBox(height: 24),
                _buildProgressBar(),
                const SizedBox(height: 24),
                SizedBox(
                  height: 380,
                  child: PageView(
                    controller: _pageController,
                    onPageChanged: (i) => setState(() => _currentStep = i),
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _buildStep1(),
                      _buildStep2(),
                      _buildStep3(),
                      _buildStep4(),
                      _buildStep5(),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                _buildNavigationButtons(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: const LinearGradient(
          colors: [primaryBlue, primaryLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(color: primaryBlue.withAlpha(45), blurRadius: 20, offset: const Offset(0, 10)),
        ],
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Soumettre une Dénonciation',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.white),
          ),
          SizedBox(height: 8),
          Text(
            'Votre anonymat est notre priorité absolue. Remplissez ce formulaire par étapes.',
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    return Row(
      children: List.generate(_totalSteps, (index) => Expanded(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 6,
          decoration: BoxDecoration(
            color: index <= _currentStep ? primaryBlue : Colors.grey[300],
            borderRadius: BorderRadius.circular(3),
          ),
        ),
      )),
    );
  }

  Widget _buildStep1() {
    return _FormStepContainer(
      title: 'L\'entreprise concernée',
      description: 'Dites-nous quel employeur ou quelle société est visé par ce signalement.',
      children: [
        TextFormField(
          controller: _employer,
          decoration: _inputDecoration('Nom de l\'employeur / Société', Icons.business),
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _offenderDetails,
          decoration: _inputDecoration('Nom de la personne (si connu)', Icons.person_outline),
        ),
      ],
    );
  }

  Widget _buildStep2() {
    return _FormStepContainer(
      title: 'Localisation des faits',
      description: 'Où se situe l\'entreprise ou l\'incident ?',
      children: [
        TextFormField(
          controller: _cityController,
          decoration: _inputDecoration('Ville / Territoire', Icons.location_city),
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _companyAddress,
          decoration: _inputDecoration('Adresse complète / Référence', Icons.map_outlined),
        ),
      ],
    );
  }

  Widget _buildStep3() {
    return _FormStepContainer(
      title: 'Description des faits',
      description: 'Expliquez-nous en détail ce qui s\'est passé.',
      children: [
        TextFormField(
          controller: _description,
          maxLines: 6,
          decoration: _inputDecoration('Racontez l\'incident...', Icons.description_outlined),
        ),
      ],
    );
  }

  Widget _buildStep4() {
    return _FormStepContainer(
      title: 'Preuves & Pièces jointes',
      description: 'Ajoutez des photos, vidéos ou documents pour appuyer votre dénonciation.',
      children: [
        Center(
          child: Column(
            children: [
              IconButton.filledTonal(
                onPressed: _pickFiles,
                icon: const Icon(Icons.add_a_photo_outlined, size: 32),
                style: IconButton.styleFrom(
                  padding: const EdgeInsets.all(24),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                _selectedFiles.isEmpty 
                    ? 'Aucun fichier sélectionné' 
                    : '${_selectedFiles.length} fichiers sélectionnés',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStep5() {
    return _FormStepContainer(
      title: 'Récapitulatif',
      description: 'Vérifiez vos informations avant de soumettre.',
      children: [
        ListTile(
          leading: const Icon(Icons.check_circle, color: Colors.green),
          title: const Text('Identité protégée'),
          subtitle: const Text('Votre anonymat sera garanti.'),
          tileColor: Colors.green.withAlpha(20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        const SizedBox(height: 16),
        const Text(
          'En cliquant sur SOUMETTRE, vous certifiez que les informations fournies sont exactes et de bonne foi.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
        ),
      ],
    );
  }

  Widget _buildNavigationButtons() {
    return Row(
      children: [
        if (_currentStep > 0)
          Expanded(
            child: OutlinedButton(
              onPressed: _submitting ? null : _previousStep,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: const BorderSide(color: primaryBlue),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Précédent', style: TextStyle(color: primaryBlue)),
            ),
          ),
        if (_currentStep > 0) const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            onPressed: _submitting ? null : (_currentStep == _totalSteps - 1 ? _submit : _nextStep),
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryBlue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: _submitting 
              ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
              : Text(_currentStep == _totalSteps - 1 ? 'SOUMETTRE' : 'Suivant'),
          ),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: primaryBlue),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: primaryBlue)),
    );
  }
}

class _FormStepContainer extends StatelessWidget {
  final String title;
  final String description;
  final List<Widget> children;

  const _FormStepContainer({required this.title, required this.description, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF0F172A))),
        const SizedBox(height: 4),
        Text(description, style: const TextStyle(fontSize: 14, color: Colors.black54)),
        const SizedBox(height: 24),
        ...children,
      ],
    );
  }
}
