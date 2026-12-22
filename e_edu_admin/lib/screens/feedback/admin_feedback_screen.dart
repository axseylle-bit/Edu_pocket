import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/constants/app_colors.dart';
import '../../core/services/external_link.dart';
import '../../core/services/feedback_storage.dart';
import '../../core/utils/csv_parser.dart';

const String _kDefaultPrivateTestFormUrl = 'https://forms.gle/GBAQdEcK4UjLGizX8';
const String _kDefaultFormResponsesUrl = String.fromEnvironment(
  'FEEDBACK_FORM_RESPONSES_URL',
  defaultValue:
      'https://docs.google.com/spreadsheets/d/1cM4rD18h1VN13r-U70amP7rLa4Kvcsef1SsJ_FY0gCs/edit?usp=sharing',
);
const String _kDefaultCsvUrl = String.fromEnvironment(
  'FEEDBACK_SHEET_CSV_URL',
  defaultValue: '',
);

const String _kCsvStorageKey = 'edupocket_admin_feedback_csv_url';
const String _kFormResponsesStorageKey = 'edupocket_admin_feedback_form_url';

class AdminFeedbackScreen extends StatefulWidget {
  const AdminFeedbackScreen({super.key});

  @override
  State<AdminFeedbackScreen> createState() => _AdminFeedbackScreenState();
}

class _AdminFeedbackScreenState extends State<AdminFeedbackScreen> {
  final _csvUrlController = TextEditingController();
  final _formResponsesUrlController = TextEditingController();
  final _searchController = TextEditingController();

  bool _isLoading = false;
  bool _showConfig = false;
  String? _errorMessage;
  String _searchQuery = '';
  ParsedCsvTable _table = const ParsedCsvTable(headers: [], rows: []);
  DateTime? _lastRefreshAt;

  String get _effectiveCsvUrl {
    final stored = readFeedbackSetting(_kCsvStorageKey);
    if (stored != null && stored.isNotEmpty) return stored;
    return _kDefaultCsvUrl;
  }

  String get _effectiveFormResponsesUrl {
    final stored = readFeedbackSetting(_kFormResponsesStorageKey);
    if (stored != null && stored.isNotEmpty) return stored;
    if (_kDefaultFormResponsesUrl.isNotEmpty) return _kDefaultFormResponsesUrl;
    return 'https://docs.google.com/forms/';
  }

  @override
  void initState() {
    super.initState();
    _csvUrlController.text = _effectiveCsvUrl;
    _formResponsesUrlController.text =
        readFeedbackSetting(_kFormResponsesStorageKey) ??
            _kDefaultFormResponsesUrl;
    _showConfig = _effectiveCsvUrl.isEmpty;
    if (_effectiveCsvUrl.isNotEmpty) {
      _loadResponses();
    }
  }

  @override
  void dispose() {
    _csvUrlController.dispose();
    _formResponsesUrlController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _saveAndLoad() async {
    final csvUrl = _csvUrlController.text.trim();
    final formUrl = _formResponsesUrlController.text.trim();

    if (formUrl.isNotEmpty && !_isValidHttpsUrl(formUrl)) {
      setState(() {
        _errorMessage =
            'Le lien de l’onglet Réponses Google Forms doit commencer par https://';
      });
      return;
    }

    if (csvUrl.isNotEmpty && !_isValidHttpsUrl(csvUrl)) {
      setState(() {
        _errorMessage =
            'Le lien CSV Google Sheets doit commencer par https://';
      });
      return;
    }

    if (csvUrl.contains('/spreadsheets/d/') &&
        !csvUrl.contains('output=csv') &&
        !csvUrl.contains('format=csv')) {
      setState(() {
        _errorMessage =
            'Ce lien semble être le lien d’édition Google Sheets, pas le lien CSV publié. '
            'Dans Google Sheets : Fichier > Partager > Publier sur le Web > format « Valeurs séparées par des virgules (.csv) ».';
      });
      return;
    }

    writeFeedbackSetting(_kFormResponsesStorageKey, formUrl);
    writeFeedbackSetting(_kCsvStorageKey, csvUrl);

    if (csvUrl.isEmpty) {
      setState(() {
        _errorMessage = null;
        _table = const ParsedCsvTable(headers: [], rows: []);
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            duration: Duration(seconds: 5),
            content: Text(
              'Lien enregistré sur ce navigateur. Pour afficher les réponses ici, '
              'colle aussi le lien CSV publié Google Sheets dans le 1er champ.',
            ),
          ),
        );
      }
      return;
    }

    await _loadResponses();
  }

  bool _isValidHttpsUrl(String url) {
    final uri = Uri.tryParse(url);
    return uri != null &&
        (uri.scheme == 'https' || uri.scheme == 'http') &&
        uri.host.isNotEmpty;
  }

  Future<void> _loadResponses() async {
    final url = _effectiveCsvUrl;
    if (url.isEmpty) {
      setState(() => _showConfig = true);
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final rawCsv = await fetchFeedbackCsvText(url);
      final parsed = parseCsvTable(rawCsv);
      if (!mounted) return;
      if (parsed.headers.isEmpty) {
        setState(() {
          _isLoading = false;
          _errorMessage =
              'Le lien a répondu, mais aucune colonne CSV valide n’a été trouvée. '
              'Vérifie que le format publié est bien « .csv ».';
        });
        return;
      }
      setState(() {
        _table = parsed;
        _lastRefreshAt = DateTime.now();
        _showConfig = false;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage =
            'Impossible de lire le CSV directement ($e). Vérifie que la feuille est bien publiée sur le Web au format CSV, '
            'ou ouvre directement l’onglet Réponses Google Forms ci-dessous.';
      });
    }
  }

  List<MapEntry<int, List<String>>> get _filteredRows {
    final q = _searchQuery.trim().toLowerCase();
    final entries = <MapEntry<int, List<String>>>[];
    for (var i = _table.rows.length - 1; i >= 0; i--) {
      final row = _table.rows[i];
      if (q.isEmpty || row.any((cell) => cell.toLowerCase().contains(q))) {
        entries.add(MapEntry(i + 1, row));
      }
    }
    return entries;
  }

  String _formatTime(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredRows;
    final latestTimestamp =
        _table.rows.isNotEmpty && _table.rows.last.isNotEmpty
            ? _table.rows.last.first
            : 'Aucune';

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 12,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Retours Test Privé (Google Forms)',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Lis directement les réponses du questionnaire dans e-eduAdmin ou ouvre Google Forms.',
                  style: TextStyle(color: AppColors.textMuted, fontSize: 14),
                ),
              ],
            ),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                OutlinedButton.icon(
                  onPressed: () => setState(() => _showConfig = !_showConfig),
                  icon: Icon(
                    _showConfig ? Icons.expand_less_rounded : Icons.tune_rounded,
                    size: 18,
                  ),
                  label: Text(_showConfig ? 'Masquer liens' : 'Configurer liens'),
                ),
                FilledButton.icon(
                  onPressed: _isLoading || _effectiveCsvUrl.isEmpty
                      ? null
                      : _loadResponses,
                  icon: const Icon(Icons.refresh_rounded, size: 18),
                  label: const Text('Actualiser'),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 18),

        // Raccourcis directs (toujours disponibles même sans CSV)
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              onPressed: () => openExternalUrl(_effectiveFormResponsesUrl),
              icon: const Icon(Icons.bar_chart_rounded, size: 18),
              label: const Text('Ouvrir les réponses (Google Sheets)'),
              style: FilledButton.styleFrom(
                backgroundColor: Colors.indigo.shade700,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
              ),
            ),
            OutlinedButton.icon(
              onPressed: () => openExternalUrl(_kDefaultPrivateTestFormUrl),
              icon: const Icon(Icons.open_in_new_rounded, size: 18),
              label: const Text('Ouvrir le lien élèves'),
            ),
            OutlinedButton.icon(
              onPressed: () async {
                await Clipboard.setData(
                  const ClipboardData(text: _kDefaultPrivateTestFormUrl),
                );
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Lien élèves copié : $_kDefaultPrivateTestFormUrl',
                    ),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              icon: const Icon(Icons.copy_rounded, size: 18),
              label: const Text('Copier le lien élèves'),
            ),
          ],
        ),
        const SizedBox(height: 20),

        if (_errorMessage != null)
          Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.red.shade200),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.error_outline_rounded, color: Colors.red.shade700),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    _errorMessage!,
                    style: TextStyle(color: Colors.red.shade900, fontSize: 13.5),
                  ),
                ),
              ],
            ),
          ),

        if (_showConfig) _buildConfigCard(),

        if (_isLoading)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 48),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (_table.rows.isNotEmpty) ...[
          const SizedBox(height: 8),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _buildStatBadge(
                'Réponses reçues',
                '${_table.rows.length}',
                Icons.forum_rounded,
                Colors.indigo.shade700,
              ),
              _buildStatBadge(
                'Dernière réponse',
                latestTimestamp,
                Icons.schedule_rounded,
                AppColors.primary,
              ),
              if (_lastRefreshAt != null)
                _buildStatBadge(
                  'Mis à jour à',
                  _formatTime(_lastRefreshAt!),
                  Icons.check_circle_outline_rounded,
                  Colors.teal.shade700,
                ),
            ],
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _searchController,
            onChanged: (val) => setState(() => _searchQuery = val),
            decoration: InputDecoration(
              hintText: 'Rechercher un mot, une classe, un avis…',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _searchQuery.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.clear_rounded),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      },
                    ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (filtered.isEmpty)
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border),
              ),
              child: const Text(
                'Aucune réponse ne correspond à cette recherche.',
                style: TextStyle(color: AppColors.textMuted),
              ),
            )
          else
            ...filtered.map(
              (entry) => _buildResponseCard(entry.key, entry.value),
            ),
        ] else if (_effectiveCsvUrl.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(top: 12),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
            ),
            child: const Text(
              'Le fichier CSV est chargé mais ne contient encore aucune réponse.',
              style: TextStyle(color: AppColors.textMuted),
            ),
          ),
      ],
    );
  }

  Widget _buildConfigCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.indigo.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.link_rounded, color: Colors.indigo.shade700),
              const SizedBox(width: 8),
              const Text(
                'Connecter ton Google Form / Google Sheets',
                style: TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.indigo.shade50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Text(
              'Pour afficher les réponses directement ici :\n'
              '1. Dans ton Google Form > onglet Réponses > « Lier à Google Sheets ».\n'
              '2. Dans Google Sheets > Fichier > Partager > Publier sur le Web > format « Valeurs séparées par des virgules (.csv) ».\n'
              '3. Colle le lien CSV ci-dessous puis clique sur « Enregistrer et charger ».',
              style: TextStyle(
                fontSize: 12.5,
                color: AppColors.textDark,
                height: 1.45,
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Note sécurité : les liens saisis sont conservés uniquement dans le navigateur de cet appareil (jamais exposés aux élèves). '
            'N’utilise pas de CSV publié public s’il contient des données privées sensibles.',
            style: TextStyle(fontSize: 12, color: AppColors.textMuted),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _csvUrlController,
            decoration: InputDecoration(
              labelText: 'Lien CSV publié Google Sheets (pour lire ici)',
              hintText:
                  'https://docs.google.com/spreadsheets/d/e/.../pub?output=csv',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _formResponsesUrlController,
            decoration: InputDecoration(
              labelText:
                  'Lien direct onglet Réponses Google Forms (optionnel)',
              hintText:
                  'https://docs.google.com/forms/d/.../edit#responses',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _isLoading ? null : _saveAndLoad,
            icon: const Icon(Icons.cloud_download_rounded, size: 18),
            label: const Text('Enregistrer et charger les réponses'),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.indigo.shade700,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatBadge(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      constraints: const BoxConstraints(minWidth: 190),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textMuted,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildResponseCard(int number, List<String> row) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.indigo.shade50,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Réponse #$number',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: Colors.indigo.shade800,
                  ),
                ),
              ),
              if (row.isNotEmpty && row.first.isNotEmpty) ...[
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    row.first,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: AppColors.textMuted,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < _table.headers.length; i++)
            if (i != 0 || _table.headers.length == 1)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _table.headers[i],
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 2),
                    SelectableText(
                      (i < row.length && row[i].isNotEmpty) ? row[i] : '—',
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.textDark,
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
}
