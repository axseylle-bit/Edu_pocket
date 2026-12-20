import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import 'bac_blanc_models.dart';
import 'bac_blanc_service.dart';

class BacBlancTeacherSpaceScreen extends StatefulWidget {
  final MockExamSession session;
  final BacBlancService? service;

  const BacBlancTeacherSpaceScreen({
    super.key,
    required this.session,
    this.service,
  });

  @override
  State<BacBlancTeacherSpaceScreen> createState() =>
      _BacBlancTeacherSpaceScreenState();
}

class _BacBlancTeacherSpaceScreenState extends State<BacBlancTeacherSpaceScreen>
    with SingleTickerProviderStateMixin {
  late final BacBlancService _service;
  late final TabController _tabController;

  bool _loading = true;
  MockExamTeacherRole? _role;
  List<MockExamPaper> _papers = [];
  List<AnonymizedSubmissionItem> _copies = [];

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? BacBlancService();
    _tabController = TabController(length: 3, vsync: this);
    _loadData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    setState(() => _loading = true);
    final role = await _service.fetchTeacherRole(widget.session.id);
    if (!mounted) return;
    if (role == null || !role.hasAnyAccess) {
      setState(() {
        _role = null;
        _loading = false;
      });
      return;
    }

    final papers = role.eligibleSecretariatComposition
        ? await _service.fetchPapersForCompositionSecretariat(widget.session.id)
        : <MockExamPaper>[];
    final copies =
        (role.eligibleCorrecteur || role.eligibleSecretariatCorrection)
            ? await _service.fetchAnonymizedSubmissions(widget.session.id)
            : <AnonymizedSubmissionItem>[];

    if (!mounted) return;
    setState(() {
      _role = role;
      _papers = papers;
      _copies = copies;
      _loading = false;
    });
  }

  Future<void> _validatePaper(MockExamPaper paper) async {
    await _service.validateAndLockPaper(paper);
    if (!mounted) return;
    setState(() {
      _papers = _papers
          .map((p) => p.id == paper.id ? p.copyWith(statut: 'valide') : p)
          .toList();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Sujet officiel validé et verrouillé.'),
        backgroundColor: Colors.green,
      ),
    );
  }

  Future<void> _validateAleckseInOneClick(AnonymizedSubmissionItem item) async {
    final targetNote = item.noteAleckse ?? 10.0;
    await _service.validateOrAdjustSubmissionGrade(
      submissionId: item.submissionId,
      noteFinale: targetNote,
    );
    if (!mounted) return;
    setState(() {
      _copies = _copies
          .map(
            (c) => c.submissionId == item.submissionId
                ? c.copyWith(
                    noteFinale: targetNote,
                    statut: MockSubmissionStatus.corrigee,
                  )
                : c,
          )
          .toList();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Copie ${item.codeAnonymat} validée à ${targetNote.toStringAsFixed(1)}/20.',
        ),
        backgroundColor: Colors.green,
      ),
    );
  }

  Future<void> _openAdjustGradeDialog(AnonymizedSubmissionItem item) async {
    final noteCtrl = TextEditingController(
      text: (item.effectiveGrade ?? 10.0).toStringAsFixed(1),
    );
    final appCtrl = TextEditingController(text: item.appreciation ?? '');

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Ajuster ${item.codeAnonymat}'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: noteCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Note finale (/20)',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: appCtrl,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Appréciation officielle',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Enregistrer'),
          ),
        ],
      ),
    );

    if (saved != true) return;
    final parsed = double.tryParse(noteCtrl.text.replaceAll(',', '.'));
    if (parsed == null || parsed < 0 || parsed > 20) return;

    await _service.validateOrAdjustSubmissionGrade(
      submissionId: item.submissionId,
      noteFinale: parsed,
      appreciation: appCtrl.text.trim(),
    );
    if (!mounted) return;
    setState(() {
      _copies = _copies
          .map(
            (c) => c.submissionId == item.submissionId
                ? c.copyWith(
                    noteFinale: parsed,
                    appreciation: appCtrl.text.trim(),
                    statut: MockSubmissionStatus.corrigee,
                  )
                : c,
          )
          .toList();
    });
  }

  Future<void> _deliberateSession() async {
    final count = await _service.runSessionDeliberation(widget.session.id);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Délibération verrouillée pour $count candidat(s).'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: EduAppBar(
        title: const Text('Espace Enseignant Bac Blanc'),
        fallbackRoute: '/bac-blanc',
        bottom: _role == null
            ? null
            : TabBar(
                controller: _tabController,
                tabs: const [
                  Tab(text: 'Composition'),
                  Tab(text: 'Copies anonymes'),
                  Tab(text: 'Délibération'),
                ],
              ),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _role == null
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'Accès réservé aux enseignants habilités (correcteur ou secrétariat Bac Blanc).',
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : TabBarView(
                  controller: _tabController,
                  children: [
                    _buildCompositionTab(),
                    _buildCopiesTab(),
                    _buildDeliberationTab(),
                  ],
                ),
    );
  }

  Widget _buildCompositionTab() {
    if (!(_role?.eligibleSecretariatComposition ?? false)) {
      return const Center(
        child: Text('Réservé au Secrétariat de composition.'),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _papers.length,
      itemBuilder: (_, i) {
        final paper = _papers[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Sujet ${paper.subjectId}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Chip(
                      label: Text(
                        paper.isValidated ? 'Validé & Verrouillé' : 'Brouillon',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  paper.enonceTexte,
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 10),
                if (!paper.isValidated)
                  ElevatedButton.icon(
                    onPressed: () => _validatePaper(paper),
                    icon: const Icon(Icons.lock_outline_rounded),
                    label: const Text('Valider & verrouiller le sujet'),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCopiesTab() {
    if (!(_role?.eligibleCorrecteur ?? false) &&
        !(_role?.eligibleSecretariatCorrection ?? false)) {
      return const Center(child: Text('Réservé aux correcteurs habilités.'));
    }
    if (_copies.isEmpty) {
      return const Center(
        child: Text('Aucune copie anonymisée disponible pour cette session.'),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _copies.length,
      itemBuilder: (_, i) {
        final c = _copies[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${c.codeAnonymat} · ${c.nomMatiere}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Text(
                      'Série ${c.serieCode}',
                      style: const TextStyle(color: AppColors.textMuted),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  '${c.nombreMots} mots · Sorties : ${c.nbSortiesApp} · Copier-coller : ${c.copierCollerDetecte ? "Oui" : "Non"}',
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
                const SizedBox(height: 8),
                Text(
                  c.contenuTexte.isEmpty ? '[Copie blanche]' : c.contenuTexte,
                  maxLines: 5,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 10),
                if (c.noteAleckse != null)
                  Text(
                    'Note Aleckse : ${c.noteAleckse!.toStringAsFixed(1)}/20',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                if (c.noteFinale != null)
                  Text(
                    'Note finale validée : ${c.noteFinale!.toStringAsFixed(1)}/20',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                if (c.appreciation != null && c.appreciation!.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    c.appreciation!,
                    style: const TextStyle(fontSize: 12.5),
                  ),
                ],
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () => _validateAleckseInOneClick(c),
                      icon: const Icon(Icons.check_rounded, size: 16),
                      label: const Text('Valider note Aleckse (1 clic)'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => _openAdjustGradeDialog(c),
                      icon: const Icon(Icons.edit_rounded, size: 16),
                      label: const Text('Ajuster'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDeliberationTab() {
    if (!(_role?.eligibleSecretariatCorrection ?? false)) {
      return const Center(
        child: Text('Réservé au Secrétariat de correction.'),
      );
    }
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Secrétariat de correction & PV de délibération',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
            'Calcule automatiquement la moyenne pondérée (Note × Coefficient) avec bonus des matières facultatives max(0, note - 10) × coef, puis publie Admis (≥ 10), Admissible 2e tour (8 à 9,99) ou Ajourné (< 8).',
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: _deliberateSession,
            icon: const Icon(Icons.gavel_rounded),
            label: const Text('Délibérer et verrouiller le PV de session'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ],
      ),
    );
  }
}
