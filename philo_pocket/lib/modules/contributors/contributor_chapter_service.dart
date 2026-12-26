import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/models/programmes_officiels.dart';
import '../../core/services/supabase_service.dart';
import '../../core/widgets/edu_navigation_chrome.dart';

/// Service de gestion des affectations chapitre par chapitre pour les
/// Enseignants Contributeurs et de la charte anti-copie / propriété intellectuelle.
class ContributorChapterService {
  final SupabaseService _supabase;

  ContributorChapterService({SupabaseService? supabase})
      : _supabase = supabase ?? SupabaseService();

  Future<void> acceptCharter() async {
    await _supabase.client.rpc('accept_contributor_charter');
  }

  Future<List<Map<String, dynamic>>> fetchMyAssignments() async {
    final uid = _supabase.client.auth.currentUser?.id;
    if (uid == null) return const [];
    final rows = await _supabase.client
        .from('contrib_chapter_assignments')
        .select()
        .eq('contributor_id', uid)
        .order('updated_at', ascending: false);
    return (rows as List)
        .map((e) => Map<String, dynamic>.from(e as Map))
        .toList();
  }

  Future<bool> isChapterUnlockedForMe({
    required String notionKey,
  }) async {
    final uid = _supabase.client.auth.currentUser?.id;
    if (uid == null) return false;
    final rows = await _supabase.client
        .from('contrib_chapter_assignments')
        .select('id, notion_key, status')
        .eq('contributor_id', uid)
        .inFilter('status', ['APPROVED', 'COMPLETED']);
    final target = notionKey.trim().toLowerCase();
    for (final raw in (rows as List)) {
      final map = Map<String, dynamic>.from(raw as Map);
      final key = (map['notion_key'] ?? '').toString().trim().toLowerCase();
      if (key == target) return true;
    }
    return false;
  }

  Future<void> requestChapter({
    required String poleKey,
    required String disciplineCode,
    required String niveau,
    required String notionKey,
  }) async {
    await _supabase.client.rpc(
      'request_contributor_chapter',
      params: {
        'p_pole_key': poleKey.trim().toLowerCase(),
        'p_discipline_code': disciplineCode.trim().toLowerCase(),
        'p_niveau': niveau.trim(),
        'p_notion_key': notionKey.trim(),
      },
    );
  }

  Future<List<Map<String, dynamic>>> fetchPoleAssignmentsForDpf({
    String? poleKey,
  }) async {
    final res = await _supabase.client.rpc(
      'dpf_list_pole_chapter_assignments',
      params: {'p_pole_key': poleKey},
    );
    if (res is List) {
      return res.map((e) => Map<String, dynamic>.from(e as Map)).toList();
    }
    return const [];
  }

  Future<void> decideAssignment({
    required String assignmentId,
    required String decision,
    String? note,
    int deadlineDays = 14,
  }) async {
    await _supabase.client.rpc(
      'dpf_decide_chapter_assignment',
      params: {
        'p_assignment_id': assignmentId,
        'p_decision': decision,
        'p_note': note?.trim(),
        'p_deadline_days': deadlineDays,
      },
    );
  }

  Future<void> extendDeadline({
    required String assignmentId,
    int extraDays = 7,
  }) async {
    await _supabase.client.rpc(
      'dpf_extend_chapter_deadline',
      params: {
        'p_assignment_id': assignmentId,
        'p_extra_days': extraDays,
      },
    );
  }
}

String formatDeadlineFr(dynamic rawIso) {
  if (rawIso == null) return '';
  final dt = DateTime.tryParse(rawIso.toString())?.toLocal();
  if (dt == null) return '';
  final d = dt.day.toString().padLeft(2, '0');
  final m = dt.month.toString().padLeft(2, '0');
  return '$d/$m/${dt.year}';
}

bool isDeadlineOverdue(dynamic rawIso) {
  if (rawIso == null) return false;
  final dt = DateTime.tryParse(rawIso.toString())?.toLocal();
  if (dt == null) return false;
  return DateTime.now().isAfter(dt);
}

/// Carte d'engagement obligatoire (confidentialité & propriété intellectuelle)
/// présentée au Contributeur avant l'ouverture de son Atelier Progression.
class ContributorCharterGateCard extends StatefulWidget {
  final String cardCode;
  final VoidCallback onAccepted;

  const ContributorCharterGateCard({
    super.key,
    required this.cardCode,
    required this.onAccepted,
  });

  @override
  State<ContributorCharterGateCard> createState() =>
      _ContributorCharterGateCardState();
}

class _ContributorCharterGateCardState
    extends State<ContributorCharterGateCard> {
  final _service = ContributorChapterService();
  bool _checked = false;
  bool _busy = false;
  String? _error;

  Future<void> _confirm() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await _service.acceptCharter();
      if (!mounted) return;
      widget.onAccepted();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Impossible d’enregistrer votre engagement : $e';
        _busy = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0xFFD4AF37), width: 1.4),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.gavel_rounded, color: Color(0xFF0F3D2E), size: 22),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Engagement de confidentialité & Propriété intellectuelle',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15.5,
                      color: Color(0xFF0F3D2E),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              'Avant d’accéder à votre progression IPN et de demander l’ouverture d’un chapitre, vous vous engagez solennellement à :\n'
              '• Respecter les droits d’auteur d’EduPocket Gabon (Ordonnance n° 0011/PR/2024 & Accords OAPI) ;\n'
              '• Ne jamais copier, capturer, diffuser ou réutiliser hors EduPocket les cours socles et supports mis à votre disposition ;\n'
              '• Produire uniquement des contributions originales (zéro plagiat, zéro usage défectueux de l’IA) sur les seuls chapitres attribués par votre DPF ;\n'
              '• Accepter que tout accès aux chapitres ouverts porte un filigrane nominatif traçable et qu’un compte inactif puisse être suspendu par le DPF.',
              style: TextStyle(fontSize: 12.8, height: 1.45),
            ),
            if (widget.cardCode.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                'Carte Contributeur liée : ${widget.cardCode}',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textMuted,
                ),
              ),
            ],
            const SizedBox(height: 10),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: _checked,
              onChanged: _busy
                  ? null
                  : (v) => setState(() => _checked = v == true),
              title: const Text(
                'Lu et approuvé — J’accepte la charte anti-copie et le fonctionnement chapitre par chapitre.',
                style: TextStyle(fontSize: 12.8, fontWeight: FontWeight.w700),
              ),
              controlAffinity: ListTileControlAffinity.leading,
            ),
            if (_error != null) ...[
              const SizedBox(height: 6),
              Text(_error!, style: const TextStyle(color: Colors.red, fontSize: 12.5)),
            ],
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: (_checked && !_busy) ? _confirm : null,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF0F3D2E),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                ),
                icon: _busy
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.verified_rounded, size: 18),
                label: const Text('Signer et accéder à ma progression'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Atelier dédié à l'Enseignant Contributeur :
/// - Zéro offre élève (Socrate / Platon / Aristote masquées).
/// - Progression officielle IPN sous les yeux pour choisir le niveau et le chapitre.
/// - Ouverture strictement limitée aux chapitres validés par le DPF / Super Admin.
class ContributorWorkspaceScreen extends StatefulWidget {
  final String poleKey;
  final String disciplineCode;

  const ContributorWorkspaceScreen({
    super.key,
    required this.poleKey,
    required this.disciplineCode,
  });

  @override
  State<ContributorWorkspaceScreen> createState() =>
      _ContributorWorkspaceScreenState();
}

class _ContributorWorkspaceScreenState extends State<ContributorWorkspaceScreen> {
  final _service = ContributorChapterService();
  bool _loading = true;
  bool _busy = false;
  String? _error;
  List<Map<String, dynamic>> _assignments = const [];
  String _selectedNiveau = 'Tle';
  String _selectedSerie = 'A1';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final rows = await _service.fetchMyAssignments();
      if (!mounted) return;
      setState(() {
        _assignments = rows;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Impossible de charger vos chapitres : $e';
        _loading = false;
      });
    }
  }

  List<String> _chaptersForSelection() {
    final disc = widget.disciplineCode.trim().toLowerCase();
    if (disc == 'philo' || widget.poleKey == 'philo') {
      final seen = <String>{};
      final out = <String>[];
      for (final t in const [1, 2, 3]) {
        final map = ProgrammeOfficiel.getPhilosophieNotions(
          t,
          niveau: _selectedNiveau,
          serie: _selectedSerie,
        );
        for (final list in map.values) {
          for (final n in list) {
            final clean = n.trim();
            if (clean.isEmpty ||
                clean.toLowerCase().startsWith('introduction')) {
              continue;
            }
            if (seen.add(clean.toLowerCase())) {
              out.add(clean);
            }
          }
        }
      }
      return out;
    }
    return const [
      'Chapitre 1 — Fondamentaux & Méthode',
      'Chapitre 2 — Applications & Exercices',
      'Chapitre 3 — Synthèse & Préparation Examen',
    ];
  }

  Future<void> _requestChapter(String notion) async {
    setState(() => _busy = true);
    try {
      await _service.requestChapter(
        poleKey: widget.poleKey,
        disciplineCode: widget.disciplineCode,
        niveau: _selectedNiveau,
        notionKey: notion,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Demande envoyée au DPF pour « $notion » ($_selectedNiveau).',
          ),
          backgroundColor: AppColors.primary,
        ),
      );
      await _load();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$e'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final unlocked = _assignments
        .where((a) =>
            a['status']?.toString() == 'APPROVED' ||
            a['status']?.toString() == 'COMPLETED')
        .toList();
    final activeCount = _assignments
        .where((a) =>
            a['status']?.toString() == 'REQUESTED' ||
            a['status']?.toString() == 'APPROVED')
        .length;
    final chapters = _chaptersForSelection();

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: const EduAppBar(
        title: Text('Mon Atelier Progression'),
        centerTitle: true,
        backgroundColor: Color(0xFF0F3D2E),
        foregroundColor: Colors.white,
        fallbackRoute: '/contributeurs',
        breadcrumbDark: true,
        breadcrumbs: [
          EduBreadcrumbItem('Accueil', route: '/welcome'),
          EduBreadcrumbItem('Espace Contributeur', route: '/contributeurs'),
          EduBreadcrumbItem('Mon Atelier Progression'),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.all(18),
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F3D2E).withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: const Color(0xFF0F3D2E).withValues(alpha: 0.25),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Accès progressif chapitre par chapitre',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                            color: Color(0xFF0F3D2E),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Sélectionnez 2 à 3 chapitres dans la progression IPN ci-dessous pour en demander l’ouverture à votre DPF ($activeCount / 3 chapitres en cours). Chaque chapitre ouvert comporte une échéance (majorable 1 seule fois), et votre accès s’élargit après validation de vos contributions.',
                          style: const TextStyle(fontSize: 12.6, height: 1.4),
                        ),
                      ],
                    ),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 12),
                    Text(_error!, style: const TextStyle(color: Colors.red)),
                  ],
                  const SizedBox(height: 18),
                  Text(
                    '1. Mes chapitres ouverts par le DPF (${unlocked.length})',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (unlocked.isEmpty)
                    const Card(
                      child: Padding(
                        padding: EdgeInsets.all(14),
                        child: Text(
                          'Aucun chapitre encore ouvert. Choisissez un chapitre ci-dessous pour demander son ouverture à votre DPF.',
                          style: TextStyle(color: AppColors.textMuted),
                        ),
                      ),
                    )
                  else
                    ...unlocked.map((a) {
                      final notion = a['notion_key']?.toString() ?? '';
                      final niv = a['niveau']?.toString() ?? 'Tle';
                      final disc = a['discipline_code']?.toString() ??
                          widget.disciplineCode;
                      final isDone = a['status']?.toString() == 'COMPLETED';
                      final dueStr = formatDeadlineFr(a['due_at']);
                      final overdue = !isDone && isDeadlineOverdue(a['due_at']);
                      final extCount =
                          (a['deadline_extended_count'] as num?)?.toInt() ?? 0;
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                          side: BorderSide(
                            color: overdue
                                ? const Color(0xFFC1121F)
                                : AppColors.border,
                          ),
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: isDone
                                ? const Color(0xFF0F3D2E)
                                : (overdue
                                    ? const Color(0xFFC1121F)
                                    : const Color(0xFFD97706)),
                            child: Icon(
                              isDone
                                  ? Icons.verified_rounded
                                  : Icons.lock_open_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                          title: Text(
                            notion,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            '$niv · ${isDone ? 'Contribution validée' : 'Ouvert pour rédaction'}'
                            '${dueStr.isNotEmpty && !isDone ? '\nÉchéance : $dueStr${extCount > 0 ? ' (majorée 1/1)' : ''}${overdue ? ' · ⚠ Dépassée' : ''}' : ''}',
                          ),
                          trailing: FilledButton(
                            onPressed: () {
                              context.push(
                                Uri(
                                  path: '/course-detail',
                                  queryParameters: {
                                    'notion': notion,
                                    'niveau': niv,
                                    'discipline': disc,
                                  },
                                ).toString(),
                              );
                            },
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFF0F3D2E),
                              foregroundColor: Colors.white,
                            ),
                            child: const Text('Ouvrir'),
                          ),
                        ),
                      );
                    }),
                  const SizedBox(height: 20),
                  const Text(
                    '2. Progression officielle IPN — Demander un chapitre',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15.5,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ChoiceChip(
                        label: const Text('Première'),
                        selected: _selectedNiveau == '1ere',
                        onSelected: (_) =>
                            setState(() => _selectedNiveau = '1ere'),
                      ),
                      ChoiceChip(
                        label: const Text('Terminale'),
                        selected: _selectedNiveau == 'Tle',
                        onSelected: (_) =>
                            setState(() => _selectedNiveau = 'Tle'),
                      ),
                      if (widget.poleKey == 'philo') ...[
                        const SizedBox(width: 8),
                        for (final s in const ['A1', 'A2', 'B', 'C', 'D'])
                          ChoiceChip(
                            label: Text('Série $s'),
                            selected: _selectedSerie == s,
                            onSelected: (_) =>
                                setState(() => _selectedSerie = s),
                          ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...chapters.map((notion) {
                    final existing = _assignments.where(
                      (a) =>
                          (a['notion_key'] ?? '').toString().toLowerCase() ==
                              notion.toLowerCase() &&
                          (a['niveau'] ?? '').toString().toLowerCase() ==
                              _selectedNiveau.toLowerCase(),
                    );
                    final status = existing.isNotEmpty
                        ? existing.first['status']?.toString()
                        : null;
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: const BorderSide(color: AppColors.border),
                      ),
                      child: ListTile(
                        leading: Icon(
                          status == 'APPROVED' || status == 'COMPLETED'
                              ? Icons.lock_open_rounded
                              : Icons.lock_outline_rounded,
                          color: status == 'APPROVED' || status == 'COMPLETED'
                              ? const Color(0xFF0F3D2E)
                              : AppColors.textMuted,
                        ),
                        title: Text(
                          notion,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: status != null
                            ? Text(
                                status == 'REQUESTED'
                                    ? 'En attente d’ouverture par votre DPF'
                                    : (status == 'APPROVED'
                                        ? 'Ouvert par le DPF'
                                        : (status == 'COMPLETED'
                                            ? 'Validé'
                                            : 'Non retenu')),
                              )
                            : null,
                        trailing: status == null || status == 'REJECTED'
                            ? OutlinedButton(
                                onPressed: (_busy || activeCount >= 3)
                                    ? null
                                    : () => _requestChapter(notion),
                                child: const Text('Demander'),
                              )
                            : null,
                      ),
                    );
                  }),
                ],
              ),
            ),
    );
  }
}
