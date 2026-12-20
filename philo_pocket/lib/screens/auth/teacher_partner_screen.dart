import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import 'package:url_launcher/url_launcher.dart';
import '../legal/legal_document_viewer_screen.dart';
import '../../core/services/supabase_service.dart';

class TeacherPartnerScreen extends StatefulWidget {
  const TeacherPartnerScreen({super.key});

  @override
  State<TeacherPartnerScreen> createState() => _TeacherPartnerScreenState();
}

class _TeacherPartnerScreenState extends State<TeacherPartnerScreen> {
  static const List<String> _provincesGabon = [
    'Estuaire',
    'Haut-Ogooué',
    'Moyen-Ogooué',
    'Ngounié',
    'Nyanga',
    'Ogooué-Ivindo',
    'Ogooué-Lolo',
    'Ogooué-Maritime',
    'Woleu-Ntem',
  ];

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _degreeController = TextEditingController();
  final _subjectController = TextEditingController();
  final _schoolController = TextEditingController();
  final _chapterController = TextEditingController();

  String _educationOrder = 'Général';
  String? _selectedProvince;
  bool _isSubmitting = false;
  bool _isFormExpanded = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _degreeController.dispose();
    _subjectController.dispose();
    _schoolController.dispose();
    _chapterController.dispose();
    super.dispose();
  }

  void _copyToClipboard(BuildContext context, String text, String label) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Text('$label copié : $text'),
          ],
        ),
        backgroundColor: Colors.green.shade800,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _openWhatsAppDirect(BuildContext context) {
    _copyToClipboard(context, '+24177141912', 'Numéro WhatsApp');
    final url = Uri.parse('https://wa.me/24177141912');
    launchUrl(url, mode: LaunchMode.externalNonBrowserApplication).catchError((_) {
      return launchUrl(url, mode: LaunchMode.platformDefault);
    });
  }

  void _openEmailDirect(BuildContext context) {
    _copyToClipboard(context, 'axseylle@gmail.com', 'Email');
    final url = Uri.parse('mailto:axseylle@gmail.com');
    launchUrl(url).catchError((_) => false);
  }

  Future<void> _submitApplication({required bool viaWhatsApp}) async {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez remplir les champs obligatoires du formulaire.'),
          backgroundColor: Colors.orange,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    final name = _nameController.text.trim();
    final phone = _phoneController.text.trim();
    final email = _emailController.text.trim();
    final degree = _degreeController.text.trim();
    final subject = _subjectController.text.trim();
    final school = _schoolController.text.trim();
    final chapter = _chapterController.text.trim();
    final province = _selectedProvince;

    // 1. Sauvegarde en base de données Supabase (si connectivité active)
    try {
      await SupabaseService().client.from('teacher_applications').insert({
        'full_name': name,
        'phone_whatsapp': phone,
        'email': email.isNotEmpty ? email : null,
        'highest_degree': degree,
        'teaching_subject': subject,
        'education_order': _educationOrder,
        'school_name': school,
        'city': school,
        'province': province,
        'preferred_chapters': chapter.isNotEmpty ? chapter : null,
      });
    } catch (e) {
      debugPrint('Tentative insertion Supabase candidature: $e');
      // On continue l'exécution : la transmission WhatsApp / Email assure la réception garantie
    }

    if (!mounted) return;
    setState(() => _isSubmitting = false);

    // 2. Structuration du message de candidature officiel
    final buffer = StringBuffer()
      ..writeln('📋 *CANDIDATURE ENSEIGNANT PARTENAIRE EDUPOCKET GABON*')
      ..writeln('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━')
      ..writeln('👤 *Nom & Prénom(s)* : $name')
      ..writeln('📞 *Téléphone / WhatsApp* : $phone')
      ..writeln('📧 *Email* : $email')
      ..writeln('🎓 *Diplôme / Certification* : $degree')
      ..writeln('📚 *Matière enseignée* : $subject')
      ..writeln('🎯 *Filière / Ordre* : $_educationOrder');
    if (province != null && province.isNotEmpty) {
      buffer.writeln('🗺️ *Province* : $province');
    }
    buffer.writeln('🏫 *Établissement & Ville* : $school');
    if (chapter.isNotEmpty) {
      buffer.writeln('✍️ *Chapitre / contribution souhaitée* : $chapter');
    }
    buffer.writeln('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    buffer.writeln('Je souhaite rejoindre le réseau des enseignants partenaires volontaires d\'EduPocket Gabon.');

    final applicationText = buffer.toString();

    // 3. Transmission via le canal choisi
    if (viaWhatsApp) {
      _copyToClipboard(context, applicationText, 'Dossier de candidature');
      final uri = Uri.parse('https://wa.me/24177141912?text=${Uri.encodeComponent(applicationText)}');
      await launchUrl(uri, mode: LaunchMode.externalNonBrowserApplication).catchError((_) {
        return launchUrl(uri, mode: LaunchMode.platformDefault);
      });
    } else {
      final uri = Uri.parse(
        'mailto:axseylle@gmail.com?subject=${Uri.encodeComponent('Candidature Enseignant Partenaire - $name')}&body=${Uri.encodeComponent(applicationText)}',
      );
      await launchUrl(uri).catchError((_) => false);
    }

    if (!mounted) return;

    // 4. Modale de confirmation
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.check_circle_rounded, color: Colors.green, size: 28),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Candidature Transmise !',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        content: Text(
          'Merci cher collègue $name !\n\nVotre fiche de candidature a été transmise à la coordination pédagogique (WhatsApp +241 77 14 19 12).\n\nNous reviendrons vers vous sous peu pour activer votre accès Enseignant Partenaire et votre progression annuelle officielle IPN/DGEC.',
          style: const TextStyle(fontSize: 13.5, height: 1.45),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Parfait'),
          ),
        ],
      ),
    );
  }

  void _openOfficialOnboardingWizard(BuildContext context) {
    final supabase = SupabaseService();
    if (supabase.isAuthenticated) {
      context.push('/teacher-onboarding');
    } else {
      context.go('/auth?redirect=%2Fteacher-onboarding');
    }
  }

  Widget _buildAccreditationProfileRow({
    required IconData icon,
    required String badge,
    required String title,
    required String requirement,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFD4AF37).withValues(alpha: 0.22),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: const Color(0xFFFDE68A), size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13.5,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD4AF37).withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        badge,
                        style: const TextStyle(
                          color: Color(0xFFFDE68A),
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  requirement,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final supabase = SupabaseService();
    final isConnected = supabase.isAuthenticated;
    final isAdmin = supabase.isCreatorOrAdmin;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: const EduAppBar(
        title: Text('Espace Enseignant Partenaire'),
        centerTitle: true,
        fallbackRoute: '/welcome',
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Illustration & Entête
              const Center(
                child: Icon(
                  Icons.handshake_rounded,
                  size: 72,
                  color: AppColors.primary,
                ),
              ).animate().fade().scale(delay: 100.ms),
              const SizedBox(height: 14),
              
              Text(
                'Devenez Enseignant Partenaire EduPocket',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                textAlign: TextAlign.center,
              ).animate().fade(delay: 200.ms).slideY(begin: 0.1),
              
              const SizedBox(height: 8),
              const Text(
                'Parcours officiel d\'habilitation ouvert aux enseignants fonctionnaires (matricule), contractuels, du secteur privé et étrangers (justificatifs sécurisés), avec signature électronique de la charte IPN.',
                style: TextStyle(fontSize: 13, color: AppColors.textMuted, height: 1.4),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              // =======================================================
              // BLOC PRIORITAIRE : PARCOURS OFFICIEL D'HABILITATION EN 4 ÉTAPES
              // (Matricule Fonctionnaire / Justificatifs Contractuel & Étranger)
              // =======================================================
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF001B2A), Color(0xFF0F3D2E)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: const Color(0xFFD4AF37).withValues(alpha: 0.65),
                    width: 1.4,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.16),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFD4AF37).withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.verified_user_rounded,
                            color: Color(0xFFFDE68A),
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Dossier Officiel d\'Habilitation (4 étapes)',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16.5,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Vérification adaptée à votre statut + Signature électronique',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    _buildAccreditationProfileRow(
                      icon: Icons.badge_rounded,
                      badge: 'Flux A · Fonction Publique',
                      title: 'Enseignant Fonctionnaire',
                      requirement:
                          'Numéro de matricule Fonction Publique obligatoire (+ arrêté d\'affectation ou carte professionnelle en option).',
                    ),
                    _buildAccreditationProfileRow(
                      icon: Icons.assignment_ind_rounded,
                      badge: 'Flux B · Dépôt sécurisé',
                      title: 'Enseignant Contractuel / Vacataire & Secteur Privé',
                      requirement:
                          'Diplôme académique ou professionnel (CAPES, Master, Licence…) + contrat de travail, attestation de vacation ou autorisation d\'enseigner.',
                    ),
                    _buildAccreditationProfileRow(
                      icon: Icons.public_rounded,
                      badge: 'Flux B · International',
                      title: 'Enseignant Étranger / International',
                      requirement:
                          'Diplôme certifié + justificatif d\'exercice + pièce d\'identité ou passeport valide (stockage chiffré privé PDF/JPG/PNG ≤ 10 Mo).',
                    ),

                    const SizedBox(height: 8),
                    ElevatedButton.icon(
                      onPressed: () {
                        if (isConnected) {
                          context.go('/hub?view=disciplines');
                        } else {
                          context.go(
                            '/auth?redirect=%2Fteacher-guest-setup&mode=signup',
                          );
                        }
                      },
                      icon: const Icon(Icons.explore_rounded, size: 19),
                      label: Text(
                        isConnected
                            ? 'Accéder à la vitrine de l\'application'
                            : 'Découvrir l\'application (Mode Visiteur Enseignant)',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF001B2A),
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed: () => _openOfficialOnboardingWizard(context),
                      icon: const Icon(Icons.rocket_launch_rounded, size: 19),
                      label: Text(
                        isConnected
                            ? 'Postuler comme Enseignant Partenaire'
                            : 'Se connecter & Postuler comme Enseignant Partenaire',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD4AF37),
                        foregroundColor: const Color(0xFF001B2A),
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                    if (!isConnected) ...[
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () => context.go(
                          '/auth?redirect=%2Fteacher-guest-setup&mode=signup',
                        ),
                        child: const Text(
                          'Nouveau sur EduPocket ? Créer mon compte enseignant →',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFFFDE68A),
                            fontWeight: FontWeight.w600,
                            fontSize: 12.5,
                          ),
                        ),
                      ),
                    ],
                    if (isAdmin) ...[
                      const SizedBox(height: 10),
                      const Divider(color: Colors.white24),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.center,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () => context.push('/teacher-validation'),
                            icon: const Icon(
                              Icons.admin_panel_settings_rounded,
                              size: 17,
                            ),
                            label: const Text('Validation Admin des Dossiers'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: const BorderSide(color: Colors.white38),
                            ),
                          ),
                          OutlinedButton.icon(
                            onPressed: () => context.push('/editorial-queue'),
                            icon: const Icon(
                              Icons.fact_check_rounded,
                              size: 17,
                            ),
                            label: const Text('Modération Éditoriale'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: const BorderSide(color: Colors.white38),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ).animate().fade(delay: 260.ms).slideY(begin: 0.08),

              const SizedBox(height: 22),
              
              // =======================================================
              // LES 4 PILIERS DU PARTENARIAT VOLONTAIRE
              // =======================================================
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // 1. PROGRESSION FINIE & SOCLE IA MODIFIABLE
                    _buildFeatureRow(
                      context,
                      icon: Icons.auto_stories_rounded,
                      title: 'Progression Finie & Socle IA Modifiable',
                      description: 'Profitez dès le départ d\'une progression annuelle officielle déjà prête. Vous pouvez relire, corriger et enrichir les cours générés par IA pour vos classes, ou intégrer librement de nouveaux cours originaux conformes aux programmes IPN/DGEC.',
                    ),
                    const Divider(height: 28),

                    // 2. VOLONTARIAT SOUPLE & RECONNAISSANCE NOMINATIVE
                    _buildFeatureRow(
                      context,
                      icon: Icons.verified_user_rounded,
                      title: 'Volontariat Souple & Reconnaissance Nominative',
                      description: 'Aucun quota ni surcharge : vous contribuez librement à votre rythme. Chaque cours validé porte durablement votre nom (« Relu et certifié par… » ou « Cours original de… »), protège votre paternité morale et profite à toute la communauté éducative.',
                    ),
                    const Divider(height: 28),

                    // 3. RÉMUNÉRATION ÉQUITABLE & GARANTIE (5 % À 15 %)
                    _buildFeatureRow(
                      context,
                      icon: Icons.monetization_on_rounded,
                      title: 'Rémunération Équitable & Garantie (5 % à 15 %)',
                      description: 'Sans parrainage, percevez une part de l\'enveloppe pédagogique dédiée (5 % pour un cours IA relu et certifié, 10 % pour un nouveau cours original complet), répartie au prorata des consultations élèves. Avec votre code parrain, ajoutez +5 % directs sur chaque élève abonné (soit jusqu\'à 10 % ou 15 % au total), reversés via Airtel Money ou Moov Money.',
                    ),
                    const Divider(height: 28),

                    // 4. CODE PARRAIN & CHARTE ÉTHIQUE
                    _buildFeatureRow(
                      context,
                      icon: Icons.psychology_alt_rounded,
                      title: 'Code Parrain & Charte Éthique',
                      description: 'Votre code parrain récompense librement votre recommandation, sans jamais conditionner votre rémunération pédagogique de base. Notre charte interdit strictement toute pression ou démarchage sur les élèves en classe : leur adhésion reste entièrement volontaire.',
                    ),
                  ],
                ),
              ).animate().fade(delay: 350.ms).slideY(begin: 0.1),
              
              const SizedBox(height: 16),
              
              // Lien vers le document officiel
              OutlinedButton.icon(
                onPressed: () => LegalDocumentViewerScreen.show(
                  context,
                  title: 'Manifeste & Vision Fondatrice',
                  assetPath: 'assets/legal/manifeste_vision.md',
                ),
                icon: const Icon(Icons.auto_awesome_rounded, size: 16),
                label: const Text(
                  'Consulter le Manifeste & la Vision',
                  style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ).animate().fade(delay: 400.ms),

              const SizedBox(height: 24),

              // =======================================================
              // FORMULAIRE INTERACTIF DE CANDIDATURE ENSEIGNANT PARTENAIRE
              // =======================================================
              Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0F172A), Color(0xFF1E3A8A)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF1E3A8A).withValues(alpha: 0.3),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.15),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.app_registration_rounded, color: Colors.white, size: 24),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Dépôt de Candidature Enseignant Partenaire',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16.5,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'Transmettez vos informations officielles dès maintenant',
                                  style: TextStyle(color: Colors.white70, fontSize: 11.5),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Bouton d'ouverture du formulaire ou Formulaire déroulé
                      if (!_isFormExpanded)
                        ElevatedButton.icon(
                          onPressed: () => setState(() => _isFormExpanded = true),
                          icon: const Icon(Icons.edit_note_rounded, size: 20),
                          label: const Text(
                            '📝 Remplir ma Fiche de Candidature',
                            style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xFF1E3A8A),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          ),
                        )
                      else
                        Form(
                          key: _formKey,
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                const Text(
                                  'Fiche de Renseignements Officielle',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                    color: AppColors.textDark,
                                  ),
                                ),
                                const SizedBox(height: 14),

                                // 1. Nom & Prénom
                                TextFormField(
                                  controller: _nameController,
                                  decoration: InputDecoration(
                                    labelText: 'Nom et Prénom(s) *',
                                    hintText: 'Ex: M. OBIANG Jean-Pierre',
                                    prefixIcon: const Icon(Icons.person_rounded, size: 20),
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                  ),
                                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Veuillez saisir votre nom' : null,
                                ),
                                const SizedBox(height: 12),

                                // 2. Téléphone WhatsApp
                                TextFormField(
                                  controller: _phoneController,
                                  keyboardType: TextInputType.phone,
                                  decoration: InputDecoration(
                                    labelText: 'Téléphone / WhatsApp actif *',
                                    hintText: 'Ex: +241 77 XX XX XX',
                                    prefixIcon: const Icon(Icons.phone_rounded, size: 20),
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                  ),
                                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Veuillez saisir votre téléphone' : null,
                                ),
                                const SizedBox(height: 12),

                                // 3. Adresse email
                                TextFormField(
                                  controller: _emailController,
                                  keyboardType: TextInputType.emailAddress,
                                  decoration: InputDecoration(
                                    labelText: 'Adresse email *',
                                    hintText: 'Ex: jean.obiang@exemple.com',
                                    prefixIcon: const Icon(Icons.email_outlined, size: 20),
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                  ),
                                  validator: (v) {
                                    final value = v?.trim() ?? '';
                                    if (value.isEmpty || !value.contains('@')) {
                                      return 'Veuillez saisir une adresse email valide';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 12),

                                // 3. Diplôme ou Certification
                                TextFormField(
                                  controller: _degreeController,
                                  decoration: InputDecoration(
                                    labelText: 'Diplôme le plus élevé ou Certification *',
                                    hintText: 'Ex: CAPES, DIPES, Master Philosophie, Licence...',
                                    prefixIcon: const Icon(Icons.school_rounded, size: 20),
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                  ),
                                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Veuillez préciser votre diplôme' : null,
                                ),
                                const SizedBox(height: 12),

                                // 4. Matière enseignée
                                TextFormField(
                                  controller: _subjectController,
                                  decoration: InputDecoration(
                                    labelText: 'Discipline / Matière enseignée *',
                                    hintText: 'Ex: Philosophie, Mathématiques, Génie Mécanique...',
                                    prefixIcon: const Icon(Icons.menu_book_rounded, size: 20),
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                  ),
                                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Veuillez indiquer la matière' : null,
                                ),
                                const SizedBox(height: 12),

                                // 5. Choix de l'Ordre d'Enseignement
                                const Text(
                                  'Ordre d\'enseignement :',
                                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textDark),
                                ),
                                const SizedBox(height: 6),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 6,
                                  children: [
                                    ChoiceChip(
                                      label: const Text('Général'),
                                      selected: _educationOrder == 'Général',
                                      onSelected: (s) => setState(() => _educationOrder = 'Général'),
                                    ),
                                    ChoiceChip(
                                      label: const Text('STI & SI (Industrie & Ingénierie)'),
                                      selected: _educationOrder == 'STI & SI (Industrie & Ingénierie)',
                                      onSelected: (s) => setState(() => _educationOrder = 'STI & SI (Industrie & Ingénierie)'),
                                    ),
                                    ChoiceChip(
                                      label: const Text('STMG (Management & Gestion)'),
                                      selected: _educationOrder == 'STMG (Management & Gestion)',
                                      onSelected: (s) => setState(() => _educationOrder = 'STMG (Management & Gestion)'),
                                    ),
                                    ChoiceChip(
                                      label: const Text('STL (Laboratoires Léconi)'),
                                      selected: _educationOrder == 'STL (Laboratoires Léconi)',
                                      onSelected: (s) => setState(() => _educationOrder = 'STL (Laboratoires Léconi)'),
                                    ),
                                    ChoiceChip(
                                      label: const Text('Bac Pro (Métiers & Agricole)'),
                                      selected: _educationOrder == 'Bac Pro (Métiers & Agricole)',
                                      onSelected: (s) => setState(() => _educationOrder = 'Bac Pro (Métiers & Agricole)'),
                                    ),
                                    ChoiceChip(
                                      label: const Text('CET (CAP, BEP, BT)'),
                                      selected: _educationOrder == 'CET (CAP, BEP, BT)',
                                      onSelected: (s) => setState(() => _educationOrder = 'CET (CAP, BEP, BT)'),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),

                                // Province d'exercice
                                DropdownButtonFormField<String>(
                                  initialValue: _selectedProvince,
                                  decoration: InputDecoration(
                                    labelText: 'Province d\'exercice *',
                                    prefixIcon: const Icon(Icons.map_rounded, size: 20),
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                  ),
                                  items: _provincesGabon
                                      .map(
                                        (p) => DropdownMenuItem<String>(
                                          value: p,
                                          child: Text(p),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (v) => setState(() => _selectedProvince = v),
                                  validator: (v) => (v == null || v.isEmpty) ? 'Veuillez choisir votre province' : null,
                                ),
                                const SizedBox(height: 12),

                                // Établissement et Ville
                                TextFormField(
                                  controller: _schoolController,
                                  decoration: InputDecoration(
                                    labelText: 'Établissement & Ville d\'affectation *',
                                    hintText: 'Ex: Lycée National Léon Mba, Libreville',
                                    prefixIcon: const Icon(Icons.location_city_rounded, size: 20),
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                  ),
                                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Veuillez saisir votre établissement' : null,
                                ),
                                const SizedBox(height: 12),

                                // Chapitre ou cours souhaité
                                TextFormField(
                                  controller: _chapterController,
                                  decoration: InputDecoration(
                                    labelText: 'Chapitre ou cours souhaité (facultatif)',
                                    hintText: 'Ex: La Conscience (relecture IA ou cours original), Électronique F3...',
                                    prefixIcon: const Icon(Icons.bookmark_added_rounded, size: 20),
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                  ),
                                ),
                                const SizedBox(height: 18),

                                // Actions d'envoi
                                if (_isSubmitting)
                                  const Center(child: CircularProgressIndicator())
                                else ...[
                                  ElevatedButton.icon(
                                    onPressed: () => _submitApplication(viaWhatsApp: true),
                                    icon: const Icon(Icons.send_rounded, size: 18),
                                    label: const Text(
                                      'Transmettre ma Candidature (WhatsApp)',
                                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF25D366),
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(vertical: 13),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  OutlinedButton.icon(
                                    onPressed: () => _submitApplication(viaWhatsApp: false),
                                    icon: const Icon(Icons.email_outlined, size: 18),
                                    label: const Text('Transmettre par Email'),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: AppColors.primary,
                                      padding: const EdgeInsets.symmetric(vertical: 12),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ).animate().fade(delay: 450.ms).scale(),

              const SizedBox(height: 24),
              
              // =======================================================
              // CONTACT DIRECT : NUMÉRO WHATSAPP & EMAIL EN CLAIR
              // =======================================================
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.green.shade400, width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.green.withValues(alpha: 0.12),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.support_agent_rounded, color: Colors.green.shade800, size: 26),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Coordination Pédagogique EduPocket',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15.5,
                                  color: Colors.green.shade900,
                                ),
                              ),
                              const SizedBox(height: 2),
                              const Text(
                                'Joignable directement 7j/7 au Gabon :',
                                style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // 1. BLOC WHATSAPP DIRECT
                    InkWell(
                      onTap: () => _openWhatsAppDirect(context),
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF25D366).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: const Color(0xFF25D366).withValues(alpha: 0.4)),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: const BoxDecoration(
                                color: Color(0xFF25D366),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.chat_rounded, color: Colors.white, size: 18),
                            ),
                            const SizedBox(width: 12),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'WhatsApp Officiel Coordination',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF1E7E34),
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  SelectableText(
                                    '+241 77 14 19 12',
                                    style: TextStyle(
                                      fontSize: 16.5,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF0F5132),
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: 'Copier le numéro WhatsApp',
                              icon: const Icon(Icons.copy_rounded, color: Color(0xFF1E7E34), size: 20),
                              onPressed: () => _copyToClipboard(context, '+24177141912', 'Numéro WhatsApp'),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // 2. BLOC EMAIL DIRECT
                    InkWell(
                      onTap: () => _openEmailDirect(context),
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: const BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.email_rounded, color: Colors.white, size: 18),
                            ),
                            const SizedBox(width: 12),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Courriel de la Coordination',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  SelectableText(
                                    'axseylle@gmail.com',
                                    style: TextStyle(
                                      fontSize: 15.5,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: 'Copier l\'adresse email',
                              icon: const Icon(Icons.copy_rounded, color: AppColors.primary, size: 20),
                              onPressed: () => _copyToClipboard(context, 'axseylle@gmail.com', 'Email'),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),
                    Text(
                      'Touchez directement pour ouvrir ou cliquez sur l\'icône pour copier.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 11, color: Colors.grey.shade600, fontStyle: FontStyle.italic),
                    ),
                  ],
                ),
              ).animate().fade(delay: 500.ms).scale(),
              
              const SizedBox(height: 16),
              
              OutlinedButton.icon(
                onPressed: () {
                  if (SupabaseService().isAuthenticated) {
                    context.go('/hub?view=disciplines');
                  } else {
                    context.go('/auth');
                  }
                },
                icon: const Icon(Icons.phone_android_rounded),
                label: Text(
                  SupabaseService().isAuthenticated
                      ? 'Accéder à l\'application'
                      : 'Se connecter à mon compte EduPocket',
                  style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.bold),
                ),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  side: const BorderSide(color: AppColors.primary, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ).animate().fade(delay: 550.ms).scale(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureRow(BuildContext context, {required IconData icon, required String title, required String description}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.secondary.withValues(alpha: 0.3),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: AppColors.primary, size: 24),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[700],
                      height: 1.35,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
