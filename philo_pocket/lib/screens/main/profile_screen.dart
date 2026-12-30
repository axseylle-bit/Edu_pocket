import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../../core/widgets/legal_transparency_notice.dart';
import '../../core/models/academic_progression.dart';
import '../../core/models/class_year_lock.dart';
import '../../core/models/foyer_models.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/supabase_service.dart';
import '../../modules/teacher_onboarding/teacher_partner_service.dart';
import '../../modules/teacher_onboarding/widgets/teacher_access_gate.dart';
import '../../modules/teacher_onboarding/widgets/teacher_partner_card.dart';
import '../chat/widgets/aleckse_avatar_widget.dart';
import '../dashboard/widgets/admin_mode_badge.dart';
import '../dashboard/widgets/campus_status_widgets.dart';
import '../legal/legal_document_viewer_screen.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  final bool embeddedInShell;

  const ProfileScreen({
    super.key,
    this.embeddedInShell = false,
  });

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final service = SupabaseService();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _villeController = TextEditingController();
  final _etablissementController = TextEditingController();
  String? _selectedProvince;
  bool _identityInitialized = false;
  bool _isSavingIdentity = false;
  bool _locationInitialized = false;
  bool _isSavingLocation = false;
  String? invitationCode;
  String? userRole;
  bool isLoadingCode = true;
  Uint8List? _partnerPhotoBytes;
  String? _loadedPhotoPath;

  @override
  void initState() {
    super.initState();
    _loadProfileMetadata();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _villeController.dispose();
    _etablissementController.dispose();
    super.dispose();
  }

  Future<void> _loadProfileMetadata() async {
    final isStillActive = await service.verifyActiveSessionOnServer();
    if (!isStillActive) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Ce compte a été supprimé. Veuillez vous reconnecter ou créer un nouveau compte.'),
            backgroundColor: Colors.orange,
          ),
        );
        GoRouter.maybeOf(context)?.go('/welcome');
      }
      return;
    }

    final role = (await service.getCurrentUserRole())?.trim().toLowerCase();
    final isNonStudent = role == 'parent' ||
        role == 'ip_learner' ||
        role == 'ip_inspector' ||
        role == 'contributor' ||
        role == 'dpf_director' ||
        role == 'dpf_deputy';
    final code = isNonStudent
        ? null
        : await service.getOrCreateStudentInvitationCode();
    if (mounted) {
      setState(() {
        invitationCode = code;
        userRole = role;
        isLoadingCode = false;
      });
    }
  }

  Future<void> _loadPartnerPhotoIfNeeded(String photoPath) async {
    final trimmed = photoPath.trim();
    if (trimmed.isEmpty || trimmed == _loadedPhotoPath) return;
    _loadedPhotoPath = trimmed;
    final bytes = await TeacherPartnerService().downloadProfilePhotoBytes(trimmed);
    if (mounted && bytes != null) {
      setState(() => _partnerPhotoBytes = bytes);
    }
  }

  @override
  Widget build(BuildContext context) {
    final studentState = ref.watch(studentProvider);
    final name = studentState.userName.isNotEmpty
        ? studentState.userName
        : (service.currentUser?.userMetadata?['nom'] ?? 'Élève');
    final email = SupabaseService.formatPublicIdentifier(
      service.currentUser?.email,
    );
    if (studentState.isTeacherPartner &&
        studentState.partnerPhotoPath.isNotEmpty) {
      _loadPartnerPhotoIfNeeded(studentState.partnerPhotoPath);
    }
    if (!_identityInitialized && !studentState.isLoading) {
      _identityInitialized = true;
      if (studentState.hasCustomFirstName) {
        final parts = studentState.userName
            .trim()
            .split(RegExp(r'\s+'))
            .where((p) => p.isNotEmpty)
            .toList();
        if (parts.isNotEmpty) {
          _firstNameController.text = parts.first;
          if (parts.length > 1) {
            _lastNameController.text = parts.sublist(1).join(' ');
          }
        }
      }
    }
    if (!_locationInitialized && !studentState.isLoading) {
      _locationInitialized = true;
      _selectedProvince =
          studentState.province.isNotEmpty ? studentState.province : null;
      _villeController.text = studentState.villePrivee;
      _etablissementController.text = studentState.etablissementPrive;
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final parentCodeAccent = isDark ? AppColors.goldSoft : AppColors.primary;

    return Scaffold(
      appBar: EduAppBar(
        title: const Text('Mon profil'),
        showBackButton: !widget.embeddedInShell,
        fallbackRoute: '/hub?view=disciplines',
        breadcrumbDark: isDark,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          CircleAvatar(
            radius: 42,
            backgroundColor: AppColors.primary,
            child: Semantics(
              label: 'Avatar de $name',
              child: Text(
                name.isNotEmpty ? name[0].toUpperCase() : 'E',
                style: const TextStyle(color: Colors.white, fontSize: 32),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(name,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(email,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey)),
          if (!studentState.isAnyTeacherAccount && userRole != 'parent') ...[
            const SizedBox(height: 12),
            Center(
              child: studentState.isClassLockedForYear
                  ? OutlinedButton.icon(
                      onPressed: () => ClassYearLock.showLockedDialog(
                        context,
                        currentClassLabel:
                            '${studentState.niveau} · ${studentState.serie}',
                      ),
                      icon: const Icon(Icons.lock_outline_rounded, size: 16),
                      label: Text(
                        '${studentState.niveau} · ${studentState.serie} · Réouverture ${ClassYearLock.nextUnlockLabel(short: true)}',
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.textMuted,
                        side: const BorderSide(color: AppColors.border),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    )
                  : OutlinedButton.icon(
                      onPressed: () => context.push('/profile-setup'),
                      icon: const Icon(Icons.school_outlined, size: 17),
                      label: Text(
                        studentState.hasConfiguredProfile
                            ? 'Passer en classe supérieure'
                            : 'Choisir ma classe, série ou voie',
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: parentCodeAccent,
                        side: BorderSide(
                          color: parentCodeAccent.withValues(alpha: 0.45),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
            ),
          ],
          const SizedBox(height: 24),

          if (studentState.isAdmin) ...[
            const AdminPreviewControlCard(),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () => context.push('/editorial-queue'),
              icon: const Icon(Icons.verified_user_rounded),
              label: const Text('File éditoriale & Enseignants'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF001B2A),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],

          if (studentState.isUnvalidatedTeacher) ...[
            TeacherGuestStatusBanner(studentState: studentState),
          ],

          if (studentState.isTeacherPartner && !studentState.isAdmin) ...[
            TeacherPartnerCard(
              fullName: name,
              discipline: studentState.teacherDiscipline,
              partnerCardCode: studentState.partnerCardCode,
              validatedAt: studentState.partnerValidatedAt,
              institutionName: studentState.etablissementPrive,
              photoBytes: _partnerPhotoBytes,
            ),
            const SizedBox(height: 16),
          ],

          if (studentState.isContributor ||
              studentState.isDpfDirector ||
              studentState.hasFullAccess) ...[
            OutlinedButton.icon(
              onPressed: () => context.push('/contributeurs'),
              icon: const Icon(
                Icons.verified_rounded,
                color: Color(0xFF001B2A),
              ),
              label: Text(
                studentState.isDpfDirector
                    ? 'Espace DPF & Quotas Contributeurs'
                    : 'Mon Espace Contributeur',
                style: const TextStyle(color: Color(0xFF001B2A)),
              ),
              style: OutlinedButton.styleFrom(
                backgroundColor: const Color(0xFFFDF1F5),
                side: const BorderSide(color: Color(0xFFF7C6D7)),
                padding:
                    const EdgeInsets.symmetric(vertical: 13, horizontal: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],

          if (studentState.isIpAccount || studentState.hasFullAccess) ...[
            OutlinedButton.icon(
              onPressed: () => context.push('/formation-ip'),
              icon: const Icon(
                Icons.workspace_premium_rounded,
                color: AppColors.techBlueprintDark,
              ),
              label: Text(
                studentState.isIpInspector
                    ? 'Studio Formation Continue (IP)'
                    : 'Espace Formation Continue (IP)',
                style: const TextStyle(color: AppColors.techBlueprintDark),
              ),
              style: OutlinedButton.styleFrom(
                backgroundColor:
                    AppColors.techBlueprintDark.withValues(alpha: 0.06),
                side: BorderSide(
                  color: AppColors.techBlueprintDark.withValues(alpha: 0.35),
                ),
                padding:
                    const EdgeInsets.symmetric(vertical: 13, horizontal: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],

          if ((!studentState.isAnyTeacherAccount && userRole != 'parent') ||
              studentState.hasFullAccess) ...[
          // Section Code Invitation Parent
          Card(
            color: parentCodeAccent.withValues(alpha: isDark ? 0.14 : 0.1),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: parentCodeAccent.withValues(alpha: 0.35),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text(
                    'Code de liaison Parent',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: parentCodeAccent,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Donnez ce code à vos parents pour qu\'ils puissent suivre votre progression.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12),
                  ),
                  const SizedBox(height: 12),
                  if (isLoadingCode)
                    const CircularProgressIndicator()
                  else if (invitationCode != null)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          invitationCode!,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2.0,
                          ),
                        ),
                        IconButton(
                          tooltip: 'Copier le code de liaison parent',
                          icon: Icon(Icons.copy,
                              size: 20, color: parentCodeAccent),
                          onPressed: () {
                            Clipboard.setData(
                                ClipboardData(text: invitationCode!));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Code copié !')),
                            );
                          },
                        )
                      ],
                    )
                  else
                    const Text('Erreur lors du chargement du code',
                        style: TextStyle(color: Colors.red)),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Carte Campus EduPocket (Rang Académique, Pavillon ascendant & Badges d'Effort)
          Card(
            elevation: 2,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => showCampusProgressionSheet(context, studentState),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: studentState.pavilion.headerGradient,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              const AleckseMiniAvatar(
                                size: 40,
                                borderWidth: 1.8,
                                borderColor: AppColors.secondary,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${studentState.academicRank.label} · ${studentState.academicRank.niveauLabel}',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                    Text(
                                      studentState.academicRank.statut,
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: studentState.pavilion.accentColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            studentState.pavilion.shortLabel,
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w900,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${studentState.pavilion.label} · ${studentState.pavilion.campusPerk}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 12.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Rythme semaine : ${studentState.campus.validatedDaysInWeek(DateTime.now())}/4 j · Trimestres validés : ${studentState.campus.validatedTrimesters.length}',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 11.5,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Divider(color: Colors.white24, height: 1),
                    const SizedBox(height: 12),
                    const Text(
                      'Badges d\'Effort du Campus :',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: EffortBadgeTier.values.map((tier) {
                        final earned = studentState.campus.hasBadge(tier);
                        return _buildCampusBadgeChip(
                          '${tier.label} · ${tier.title}',
                          tier.color,
                          earned: earned,
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),
          ],
          Card(
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(
                color: studentState.hasCustomFirstName
                    ? AppColors.border
                    : AppColors.secondary,
                width: studentState.hasCustomFirstName ? 1 : 1.5,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.badge_outlined,
                          color: AppColors.primary, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          studentState.hasCustomFirstName
                              ? 'Mon prénom & mon nom'
                              : 'Comment doit t’appeler Aleckse ?',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: AppColors.textDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Ton prénom s’affiche juste sous « Bonjour, » et permet à Aleckse de te saluer personnellement. Seul ton prénom est visible dans le Foyer.',
                    style: TextStyle(
                      fontSize: 11.5,
                      color: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _firstNameController,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      labelText: 'Prénom (affiché & utilisé par Aleckse)',
                      hintText: 'Ex : Marie, Jean, Axel…',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _lastNameController,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      labelText: 'Nom de famille (optionnel)',
                      hintText: 'Ex : Nguema, Mba…',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton.icon(
                      onPressed: _isSavingIdentity
                          ? null
                          : () async {
                              final messenger = ScaffoldMessenger.of(context);
                              final first = _firstNameController.text.trim();
                              if (first.isEmpty) {
                                messenger.showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Indique au moins ton prénom pour que Aleckse puisse te nommer.',
                                    ),
                                    backgroundColor: Colors.orange,
                                  ),
                                );
                                return;
                              }
                              setState(() => _isSavingIdentity = true);
                              try {
                                await ref
                                    .read(studentProvider.notifier)
                                    .updateIdentity(
                                      firstName: first,
                                      lastName: _lastNameController.text,
                                    );
                                if (!mounted) return;
                                messenger.showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Enregistré ! Aleckse t’appellera désormais « $first ».',
                                    ),
                                    backgroundColor: AppColors.success,
                                  ),
                                );
                              } finally {
                                if (mounted) {
                                  setState(() => _isSavingIdentity = false);
                                }
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.check_rounded, size: 18),
                      label: Text(
                        _isSavingIdentity
                            ? 'Enregistrement...'
                            : 'Enregistrer mon nom',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),
          Card(
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: const BorderSide(color: AppColors.border),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.location_on_outlined,
                          color: AppColors.primary, size: 20),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Localisation & Établissement',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: AppColors.textDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Seule votre province apparaît dans le Foyer d\'entraide. La ville et l\'établissement restent strictement privés.',
                    style: TextStyle(
                      fontSize: 11.5,
                      color: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: gabonProvinces.contains(_selectedProvince)
                        ? _selectedProvince
                        : null,
                    decoration: const InputDecoration(
                      labelText: 'Province (visible au Foyer)',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                    items: gabonProvinces
                        .map(
                          (p) => DropdownMenuItem(value: p, child: Text(p)),
                        )
                        .toList(),
                    onChanged: (val) {
                      setState(() => _selectedProvince = val);
                    },
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _villeController,
                    decoration: const InputDecoration(
                      labelText: 'Ville (privé · optionnel)',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _etablissementController,
                    decoration: const InputDecoration(
                      labelText: 'Établissement (privé · optionnel)',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton.icon(
                      onPressed: _isSavingLocation
                          ? null
                          : () async {
                              final messenger = ScaffoldMessenger.of(context);
                              setState(() => _isSavingLocation = true);
                              await ref
                                  .read(studentProvider.notifier)
                                  .updateLocation(
                                    province: _selectedProvince,
                                    villePrivee: _villeController.text,
                                    etablissementPrive:
                                        _etablissementController.text,
                                  );
                              if (!mounted) return;
                              setState(() => _isSavingLocation = false);
                              messenger.showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Province et informations privées enregistrées.',
                                  ),
                                ),
                              );
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.save_rounded, size: 18),
                      label: Text(_isSavingLocation
                          ? 'Enregistrement...'
                          : 'Enregistrer'),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),
          Card(
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(color: Colors.blue.shade200),
            ),
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.explore_rounded, color: Colors.blue),
              ),
              title: const Text(
                'Orientation & Conseils d\'Aleckse',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle:
                  const Text('Découvrir les séries et filières recommandées'),
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
              onTap: () => context.push('/orientation'),
            ),
          ),
          if (service.isCreatorOrAdmin || userRole == 'parent') ...[
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                leading: const Icon(Icons.family_restroom_rounded,
                    color: AppColors.primary),
                title: const Text('Espace parent'),
                subtitle: const Text('Suivre la progression d’un enfant lié'),
                trailing:
                    const Icon(Icons.arrow_forward_ios_rounded, size: 18),
                onTap: () => context.push('/parent'),
              ),
            ),
          ],
          if (kDebugMode || service.isCreatorOrAdmin) ...[
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const Icon(Icons.swap_horiz_rounded,
                    color: AppColors.primary),
                title: const Text('Changer de profil / Mode Testeur'),
                subtitle:
                    const Text('Basculer entre Élève, Enseignant et Parent'),
                trailing:
                    const Icon(Icons.arrow_forward_ios_rounded, size: 18),
                onTap: () => context.push('/role-selection'),
              ),
            ),
          ],
          const SizedBox(height: 24),

          // Section Informations Légales & Conformité APDPVP
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 8.0),
            child: Text(
              'Informations Légales & Éthique',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Theme.of(context).brightness == Brightness.dark
                    ? AppColors.textLight
                    : AppColors.textDark,
              ),
            ),
          ),
          const LegalIndependenceCard(),
          const SizedBox(height: 12),
          Card(
            elevation: 1,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.auto_awesome_rounded,
                      color: Colors.amber),
                  title: const Text('Manifeste & Vision EduPocket'),
                  subtitle: const Text(
                      'Démocratiser le savoir & valoriser l\'enseignant'),
                  trailing:
                      const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                  onTap: () => LegalDocumentViewerScreen.show(
                    context,
                    title: 'Manifeste & Vision Fondatrice',
                    assetPath: 'assets/legal/manifeste_vision.md',
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading:
                      const Icon(Icons.gavel_rounded, color: AppColors.primary),
                  title: const Text('Mentions Légales & Charte Éthique'),
                  subtitle:
                      const Text('Éditeur, hébergement et charte IA ALECKSE'),
                  trailing:
                      const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                  onTap: () => LegalDocumentViewerScreen.show(
                    context,
                    title: 'Mentions Légales & Charte Éthique',
                    assetPath: 'assets/legal/mentions_legales.md',
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.privacy_tip_outlined,
                      color: AppColors.primary),
                  title: const Text('Politique de Confidentialité'),
                  subtitle:
                      const Text('Protection des mineurs & conformité APDPVP'),
                  trailing:
                      const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                  onTap: () => LegalDocumentViewerScreen.show(
                    context,
                    title: 'Politique de Confidentialité',
                    assetPath: 'assets/legal/politique_confidentialite.md',
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.description_outlined,
                      color: AppColors.primary),
                  title: const Text('Conditions Générales (CGU / CGV)'),
                  subtitle: const Text(
                      'Modalités d\'accès et règles de la plateforme'),
                  trailing:
                      const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                  onTap: () => LegalDocumentViewerScreen.show(
                    context,
                    title: 'Conditions Générales (CGU / CGV)',
                    assetPath: 'assets/legal/cgu_cgv.md',
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),
          OutlinedButton.icon(
            onPressed: () async {
              await service.signOut();
              if (context.mounted) context.go('/welcome');
            },
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Se déconnecter'),
          ),

          const SizedBox(height: 36),
          const Divider(height: 1),
          const SizedBox(height: 16),
          // Section repliable et discrète pour la suppression de compte
          // (Exigence Google Play / APDPVP et fin de parcours après le Bac)
          Card(
            elevation: 0,
            color: AppColors.surfaceLight,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: const BorderSide(color: AppColors.border),
            ),
            clipBehavior: Clip.antiAlias,
            child: ExpansionTile(
              initiallyExpanded: false,
              shape: const Border(),
              collapsedShape: const Border(),
              tilePadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              leading: const Icon(
                Icons.manage_accounts_outlined,
                color: AppColors.textMuted,
              ),
              title: const Text(
                'Options avancées du compte',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textMuted,
                ),
              ),
              subtitle: const Text(
                'Fin de parcours (ex. après le Bac) et gestion des données',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textMuted,
                ),
              ),
              children: [
                const Text(
                  'Si tu veux simplement fermer ta session pour revenir plus tard, utilise le bouton « Se déconnecter » ci-dessus.',
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.4,
                    color: AppColors.textMuted,
                  ),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerLeft,
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      final deleted = await showAccountDeletionDoubleConfirmDialog(
                        context: context,
                        onDelete: () => service.deleteAccount(),
                      );
                      if (!context.mounted) return;
                      if (deleted == true) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Compte et données supprimés.'),
                          ),
                        );
                        GoRouter.maybeOf(context)?.go('/welcome');
                      } else if (deleted == false) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Erreur lors de la suppression du compte.',
                            ),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.error,
                      side: BorderSide(
                        color: AppColors.error.withValues(alpha: 0.45),
                      ),
                    ),
                    icon: const Icon(Icons.delete_outline_rounded, size: 18),
                    label: const Text(
                      'Supprimer mon compte et mes données',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildCampusBadgeChip(String label, Color color,
      {required bool earned}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: earned
            ? color.withValues(alpha: 0.22)
            : Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: earned
              ? color.withValues(alpha: 0.75)
              : Colors.white.withValues(alpha: 0.2),
        ),
      ),
      child: Text(
        earned ? '✓ $label' : label,
        style: TextStyle(
          color: earned ? Colors.white : Colors.white60,
          fontSize: 11,
          fontWeight: earned ? FontWeight.bold : FontWeight.w500,
        ),
      ),
    );
  }
}

/// Double confirmation sécurisée pour la suppression définitive du compte élève :
/// - Étape 1/2 : rappel qu'il suffit de se déconnecter pour revenir plus tard.
/// - Étape 2/2 : case à cocher + saisie exacte de `SUPPRIMER`.
///
/// Retourne `true` si supprimé, `false` si erreur serveur, ou `null` si annulé.
Future<bool?> showAccountDeletionDoubleConfirmDialog({
  required BuildContext context,
  required Future<bool> Function() onDelete,
}) async {
  final step1Ok = await showDialog<bool>(
    context: context,
    builder: (dialogCtx) => AlertDialog(
      title: const Row(
        children: [
          Icon(Icons.warning_amber_rounded, color: AppColors.error),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'Étape 1/2 · Supprimer mon compte ?',
              style: TextStyle(
                color: AppColors.error,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
      content: const Text(
        'Cette opération est irréversible. Tes données personnelles, tes progressions, tes quiz et tes liaisons parentales seront définitivement effacés (conformément à la réglementation APDPVP et aux règles de Google Play).\n\n'
        'Si tu veux juste quitter l’application pour revenir plus tard, appuie sur « Annuler » puis utilise « Se déconnecter ».',
        style: TextStyle(fontSize: 13.5, height: 1.45),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogCtx).pop(false),
          child: const Text('Annuler'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.error,
            foregroundColor: Colors.white,
          ),
          onPressed: () => Navigator.of(dialogCtx).pop(true),
          child: const Text('Continuer (Étape 2/2)'),
        ),
      ],
    ),
  );

  if (step1Ok != true || !context.mounted) return null;

  return showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _DeleteAccountStep2Dialog(onDelete: onDelete),
  );
}

class _DeleteAccountStep2Dialog extends StatefulWidget {
  final Future<bool> Function() onDelete;

  const _DeleteAccountStep2Dialog({required this.onDelete});

  @override
  State<_DeleteAccountStep2Dialog> createState() =>
      _DeleteAccountStep2DialogState();
}

class _DeleteAccountStep2DialogState extends State<_DeleteAccountStep2Dialog> {
  final _confirmCtrl = TextEditingController();
  bool _checked = false;
  bool _deleting = false;

  @override
  void dispose() {
    _confirmCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final phraseOk = _confirmCtrl.text.trim().toUpperCase() == 'SUPPRIMER';
    final canSubmit = _checked && phraseOk && !_deleting;

    return AlertDialog(
      title: const Row(
        children: [
          Icon(Icons.shield_outlined, color: AppColors.error),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'Étape 2/2 · Double confirmation',
              style: TextStyle(
                color: AppColors.error,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Dernière vérification avant l’effacement définitif de ton compte.',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          CheckboxListTile(
            value: _checked,
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            title: const Text(
              'Je comprends que mon compte et mes progressions seront définitivement supprimés.',
              style: TextStyle(fontSize: 12.5),
            ),
            onChanged: _deleting
                ? null
                : (v) => setState(() => _checked = v == true),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _confirmCtrl,
            enabled: !_deleting,
            textCapitalization: TextCapitalization.characters,
            decoration: const InputDecoration(
              labelText: 'Tape exactement SUPPRIMER',
              border: OutlineInputBorder(),
              isDense: true,
            ),
            onChanged: (_) => setState(() {}),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: _deleting ? null : () => Navigator.of(context).pop(null),
          child: const Text('Annuler'),
        ),
        FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.error,
            foregroundColor: Colors.white,
          ),
          onPressed: canSubmit
              ? () async {
                  setState(() => _deleting = true);
                  final success = await widget.onDelete();
                  if (!mounted) return;
                  Navigator.of(this.context).pop(success);
                }
              : null,
          icon: _deleting
              ? const SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Icon(Icons.delete_forever_rounded, size: 18),
          label: Text(
            _deleting ? 'Suppression…' : 'Supprimer définitivement',
          ),
        ),
      ],
    );
  }
}
