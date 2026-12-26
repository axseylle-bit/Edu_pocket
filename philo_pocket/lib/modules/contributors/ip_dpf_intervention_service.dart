import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/providers/student_provider.dart';
import '../../core/services/supabase_service.dart';

/// Service dédié aux interventions d'Inspecteurs Pédagogiques (IP) sur un pôle DPF
/// ou un cours publié, toujours soumises à l'approbation du DPF / DPF Adjoint.
class IpDpfInterventionService {
  final SupabaseService _supabase;

  IpDpfInterventionService({SupabaseService? supabase})
      : _supabase = supabase ?? SupabaseService();

  Future<List<Map<String, dynamic>>> fetchMyInterventions() async {
    final uid = _supabase.client.auth.currentUser?.id;
    if (uid == null) return const [];
    final rows = await _supabase.client
        .from('ip_dpf_interventions')
        .select()
        .eq('inspector_id', uid)
        .order('created_at', ascending: false)
        .limit(30);
    return (rows as List)
        .map((e) => Map<String, dynamic>.from(e as Map))
        .toList();
  }

  Future<List<Map<String, dynamic>>> fetchForDpfPole({String? poleKey}) async {
    var query = _supabase.client.from('ip_dpf_interventions').select();
    if (poleKey != null && poleKey.trim().isNotEmpty) {
      query = query.eq('pole_key', poleKey.trim().toLowerCase());
    }
    final rows = await query.order('created_at', ascending: false).limit(40);
    return (rows as List)
        .map((e) => Map<String, dynamic>.from(e as Map))
        .toList();
  }

  Future<List<Map<String, dynamic>>> fetchApprovedForCourse({
    required String disciplineCode,
    required String notionKey,
  }) async {
    if (_supabase.client.auth.currentUser == null) return const [];
    final rows = await _supabase.client
        .from('ip_dpf_interventions')
        .select()
        .eq('status', 'APPROVED')
        .eq('discipline_code', disciplineCode.trim().toLowerCase())
        .eq('notion_key', notionKey.trim())
        .order('reviewed_at', ascending: false)
        .limit(10);
    return (rows as List)
        .map((e) => Map<String, dynamic>.from(e as Map))
        .toList();
  }

  Future<void> submitIntervention({
    required String poleKey,
    required String title,
    required String content,
    String interventionType = 'avis_pedagogique',
    String disciplineCode = '',
    String notionKey = '',
  }) async {
    await _supabase.client.rpc(
      'submit_ip_dpf_intervention',
      params: {
        'p_pole_key': poleKey.trim().toLowerCase(),
        'p_title': title.trim(),
        'p_content': content.trim(),
        'p_intervention_type': interventionType,
        'p_discipline_code': disciplineCode.trim().toLowerCase(),
        'p_notion_key': notionKey.trim(),
      },
    );
  }

  Future<void> reviewIntervention({
    required String interventionId,
    required String decision,
    String? reviewNote,
  }) async {
    await _supabase.client.rpc(
      'review_ip_dpf_intervention',
      params: {
        'p_intervention_id': interventionId,
        'p_decision': decision,
        'p_review_note': reviewNote?.trim(),
      },
    );
  }
}

/// Résout le pôle DPF correspondant à un code discipline pour pré-remplir le dialogue.
String resolvePoleKeyForDiscipline(String disciplineCode) {
  final d = disciplineCode.trim().toLowerCase();
  if (d == 'philo' || d == 'philosophie') return 'philo';
  if (const {'maths', 'pc', 'svt', 'science', 'sciences'}.contains(d)) {
    return 'science';
  }
  if (const {'francais', 'anglais', 'espagnol', 'allemand', 'litterature'}
      .contains(d)) {
    return 'litterature';
  }
  if (const {'hg', 'histoire_geo', 'ses', 'economie', 'eco_shs'}.contains(d)) {
    return 'economie';
  }
  if (const {'arts_sport', 'arts_eps', 'eps'}.contains(d)) {
    return 'arts_sport';
  }
  if (const {'technique', 'sti', 'stl', 'stmg', 'cap'}.contains(d)) {
    return 'technique';
  }
  return 'philo';
}

/// Ouvre le formulaire permettant à un Inspecteur Pédagogique de proposer une
/// intervention qui sera obligatoirement soumise à l'approbation du DPF / DPF Adjoint.
Future<bool> showIpInterventionDialog(
  BuildContext context, {
  List<Map<String, dynamic>> availablePoles = const [],
  String? initialPoleKey,
  String disciplineCode = '',
  String notionKey = '',
}) async {
  final submitted = await showDialog<bool>(
    context: context,
    builder: (_) => _IpInterventionDialog(
      availablePoles: availablePoles,
      initialPoleKey: initialPoleKey,
      disciplineCode: disciplineCode,
      notionKey: notionKey,
    ),
  );
  return submitted == true;
}

class _IpInterventionDialog extends StatefulWidget {
  final List<Map<String, dynamic>> availablePoles;
  final String? initialPoleKey;
  final String disciplineCode;
  final String notionKey;

  const _IpInterventionDialog({
    required this.availablePoles,
    required this.initialPoleKey,
    required this.disciplineCode,
    required this.notionKey,
  });

  @override
  State<_IpInterventionDialog> createState() => _IpInterventionDialogState();
}

class _IpInterventionDialogState extends State<_IpInterventionDialog> {
  final _service = IpDpfInterventionService();
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();

  late String _selectedPole;
  String _selectedType = 'avis_pedagogique';
  bool _submitting = false;
  String? _error;

  static const _fallbackPoles = <Map<String, String>>[
    {'pole_key': 'philo', 'label': 'Philosophie (PhiloPocket)'},
    {'pole_key': 'science', 'label': 'Pôle Sciences'},
    {'pole_key': 'litterature', 'label': 'Littérature & Langues'},
    {'pole_key': 'economie', 'label': 'Économie & SHS'},
    {'pole_key': 'technique', 'label': 'Enseignement Technique & Pro'},
  ];

  @override
  void initState() {
    super.initState();
    final poles = _poleOptions;
    final desired = widget.initialPoleKey?.trim().toLowerCase();
    if (desired != null && poles.any((p) => p['pole_key'] == desired)) {
      _selectedPole = desired;
    } else if (poles.isNotEmpty) {
      _selectedPole = poles.first['pole_key']!;
    } else {
      _selectedPole = 'philo';
    }
    if (widget.notionKey.isNotEmpty) {
      _selectedType = 'correction_cours';
    }
  }

  List<Map<String, String>> get _poleOptions {
    if (widget.availablePoles.isEmpty) return _fallbackPoles;
    return widget.availablePoles
        .map(
          (p) => {
            'pole_key': (p['pole_key'] ?? '').toString(),
            'label': (p['label'] ?? p['pole_key'] ?? '').toString(),
          },
        )
        .where((p) => p['pole_key']!.isNotEmpty)
        .toList();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final title = _titleController.text.trim();
    final content = _contentController.text.trim();
    if (title.length < 3 || content.length < 10) {
      setState(() {
        _error =
            'Renseignez un titre (3 caractères min.) et un contenu détaillé (10 caractères min.).';
      });
      return;
    }
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      await _service.submitIntervention(
        poleKey: _selectedPole,
        title: title,
        content: content,
        interventionType: _selectedType,
        disciplineCode: widget.disciplineCode,
        notionKey: widget.notionKey,
      );
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Impossible d’envoyer la proposition : $e';
        _submitting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final poles = _poleOptions;
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      title: const Text('Partager une recommandation d’Inspecteur'),
      content: SingleChildScrollView(
        child: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F3D2E).withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Votre note d’expertise est transmise à la Direction du pôle (DPF / DPF Adjoint) qui décide de son intégration au cours ou de son classement en suivi interne.',
                  style: TextStyle(fontSize: 12, height: 1.35),
                ),
              ),
              if (widget.notionKey.isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(
                  'Cours ciblé : ${widget.notionKey}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                    color: AppColors.primary,
                  ),
                ),
              ],
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _selectedPole,
                decoration: const InputDecoration(
                  labelText: 'Pôle DPF destinataire',
                  border: OutlineInputBorder(),
                ),
                items: poles
                    .map(
                      (p) => DropdownMenuItem(
                        value: p['pole_key'],
                        child: Text(p['label']!),
                      ),
                    )
                    .toList(),
                onChanged: _submitting
                    ? null
                    : (v) {
                        if (v != null) setState(() => _selectedPole = v);
                      },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _selectedType,
                decoration: const InputDecoration(
                  labelText: 'Nature de l’intervention',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'avis_pedagogique',
                    child: Text('Note d’expertise pour le pôle DPF'),
                  ),
                  DropdownMenuItem(
                    value: 'correction_cours',
                    child: Text('Précision / éclairage sur ce cours'),
                  ),
                  DropdownMenuItem(
                    value: 'complement_methode',
                    child: Text('Repère méthodologique IP'),
                  ),
                ],
                onChanged: _submitting
                    ? null
                    : (v) {
                        if (v != null) setState(() => _selectedType = v);
                      },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _titleController,
                enabled: !_submitting,
                decoration: const InputDecoration(
                  labelText: 'Titre de votre proposition',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _contentController,
                enabled: !_submitting,
                minLines: 4,
                maxLines: 8,
                decoration: const InputDecoration(
                  labelText: 'Détail de l’intervention / éclairage',
                  border: OutlineInputBorder(),
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: 10),
                Text(
                  _error!,
                  style: const TextStyle(color: Colors.red, fontSize: 12.5),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _submitting ? null : () => Navigator.of(context).pop(false),
          child: const Text('Annuler'),
        ),
        FilledButton.icon(
          onPressed: _submitting ? null : _submit,
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
          ),
          icon: _submitting
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Icon(Icons.send_rounded, size: 17),
          label: const Text('Transmettre au DPF'),
        ),
      ],
    );
  }
}

/// Section affichée dans un cours publié (hors introductions de segment) :
/// - affiche les éclairages d'Inspecteurs Pédagogiques APPROUVÉS par le DPF ;
/// - propose à l'Inspecteur Pédagogique connecté un bouton discret pour
///   soumettre une nouvelle proposition au DPF du pôle concerné.
class CourseIpInterventionsSection extends ConsumerStatefulWidget {
  final String disciplineCode;
  final String notionKey;

  const CourseIpInterventionsSection({
    super.key,
    required this.disciplineCode,
    required this.notionKey,
  });

  @override
  ConsumerState<CourseIpInterventionsSection> createState() =>
      _CourseIpInterventionsSectionState();
}

class _CourseIpInterventionsSectionState
    extends ConsumerState<CourseIpInterventionsSection> {
  final _service = IpDpfInterventionService();
  List<Map<String, dynamic>> _approved = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final rows = await _service.fetchApprovedForCourse(
        disciplineCode: widget.disciplineCode,
        notionKey: widget.notionKey,
      );
      if (!mounted) return;
      setState(() => _approved = rows);
    } catch (_) {
      // Table non encore déployée : on reste silencieux pour ne pas bloquer la lecture.
    }
  }

  @override
  Widget build(BuildContext context) {
    final student = ref.watch(studentProvider);
    final isInspector = student.isIpInspector;
    if (_approved.isEmpty && !isInspector) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(top: 14, bottom: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ..._approved.map(
            (item) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF0D223A).withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: const Color(0xFFD4AF37).withValues(alpha: 0.55),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.verified_rounded,
                        size: 18,
                        color: Color(0xFF0F3D2E),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Note d’expertise d’Inspecteur · Intégrée par le DPF',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            color: Theme.of(context).brightness == Brightness.dark
                                ? const Color(0xFFFDE68A)
                                : const Color(0xFF0F3D2E),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item['title']?.toString() ?? '',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14.5,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item['content']?.toString() ?? '',
                    style: const TextStyle(fontSize: 13.5, height: 1.45),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Par ${item['inspector_name'] ?? 'Inspecteur Pédagogique'} (Formation Continue IP) · Intégrée par ${item['reviewed_by_name'] ?? 'la Direction du pôle'}',
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontStyle: FontStyle.italic,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (isInspector)
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                key: const Key('course_ip_propose_intervention_btn'),
                onPressed: () async {
                  final ok = await showIpInterventionDialog(
                    context,
                    initialPoleKey:
                        resolvePoleKeyForDiscipline(widget.disciplineCode),
                    disciplineCode: widget.disciplineCode,
                    notionKey: widget.notionKey,
                  );
                  if (ok && context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Recommandation transmise à la Direction du pôle (DPF).',
                        ),
                      ),
                    );
                  }
                },
                icon: const Icon(Icons.rate_review_outlined, size: 18),
                label: const Text(
                  'Partager une recommandation d’Inspecteur',
                ),
              ),
            ),
        ],
      ),
    );
  }
}
