import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import 'ip_training_models.dart';
import 'ip_training_service.dart';

/// Lecteur dédié d'une ressource de Formation Continue (IP).
/// Le texte intégral est chargé via la politique RLS serveur.
class IpTrainingContentViewerScreen extends StatefulWidget {
  final IpTrainingContent contentSummary;
  final String disciplineLabel;

  const IpTrainingContentViewerScreen({
    super.key,
    required this.contentSummary,
    required this.disciplineLabel,
  });

  @override
  State<IpTrainingContentViewerScreen> createState() =>
      _IpTrainingContentViewerScreenState();
}

class _IpTrainingContentViewerScreenState
    extends State<IpTrainingContentViewerScreen> {
  final _service = IpTrainingService();
  bool _isLoading = true;
  String? _error;
  IpTrainingContent? _detail;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final fetched = await _service.fetchContentDetail(widget.contentSummary.id);
      if (!mounted) return;
      setState(() {
        _detail = fetched;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Impossible de charger le contenu intégral : $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _openAttachment(String storagePath) async {
    try {
      final url = await _service.createAssetSignedUrl(storagePath);
      final ok = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
      if (!ok && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Impossible d’ouvrir le document sur cet appareil.'),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Accès au PDF réservé aux abonnés Confort IP, Inspecteurs ou Admin ($e).',
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final item = _detail ?? widget.contentSummary;

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF0E1320) : AppColors.backgroundLight,
      appBar: EduAppBar(
        title: Text(item.contentType.label),
        backgroundColor: AppColors.techBlueprintDark,
        foregroundColor: Colors.white,
        fallbackRoute: '/formation-ip',
      ),
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _error != null
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        _error!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  )
                : SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFD97706).withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            '${widget.disciplineLabel} · ${item.contentType.label}',
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFFD97706),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          item.title,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            height: 1.25,
                          ),
                        ),
                        if (item.authorName.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text(
                            'Inspecteur Pédagogique : ${item.authorName}',
                            style: TextStyle(
                              fontSize: 13,
                              color: isDark ? Colors.white70 : AppColors.textMuted,
                            ),
                          ),
                        ],
                        const Divider(height: 28),
                        if (item.summary.isNotEmpty) ...[
                          Text(
                            item.summary,
                            style: TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w600,
                              height: 1.45,
                              color: isDark ? Colors.white : AppColors.textDark,
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],
                        SelectableText(
                          item.bodyMarkdown.trim().isNotEmpty
                              ? item.bodyMarkdown
                              : 'Contenu complet réservé aux abonnés actifs ou en cours de finalisation par l’Inspecteur Pédagogique.',
                          style: TextStyle(
                            fontSize: 14.5,
                            height: 1.6,
                            color: isDark ? Colors.white70 : Colors.black87,
                          ),
                        ),
                        if (item.attachmentPath.trim().isNotEmpty) ...[
                          const SizedBox(height: 20),
                          Card(
                            color: isDark
                                ? const Color(0xFF171E2E)
                                : Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                              side: BorderSide(
                                color: isDark
                                    ? Colors.white12
                                    : AppColors.border,
                              ),
                            ),
                            child: ListTile(
                              leading: const CircleAvatar(
                                backgroundColor: AppColors.techBlueprintDark,
                                child: Icon(
                                  Icons.picture_as_pdf_rounded,
                                  color: Color(0xFFFDE68A),
                                ),
                              ),
                              title: const Text(
                                'Support pédagogique joint',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              subtitle: const Text(
                                'Lien sécurisé temporaire (15 min)',
                              ),
                              trailing: FilledButton.icon(
                                onPressed: () =>
                                    _openAttachment(item.attachmentPath),
                                icon: const Icon(
                                  Icons.open_in_new_rounded,
                                  size: 16,
                                ),
                                label: const Text('Ouvrir'),
                                style: FilledButton.styleFrom(
                                  backgroundColor: AppColors.techBlueprintDark,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
      ),
    );
  }
}
