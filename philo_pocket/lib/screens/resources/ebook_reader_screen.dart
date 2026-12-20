import 'package:flutter/material.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/library_resource.dart';

class EbookReaderScreen extends StatefulWidget {
  final LibraryResource resource;

  const EbookReaderScreen({
    super.key,
    required this.resource,
  });

  static void show(BuildContext context, {required LibraryResource resource}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => EbookReaderScreen(resource: resource),
      ),
    );
  }

  @override
  State<EbookReaderScreen> createState() => _EbookReaderScreenState();
}

class _EbookReaderScreenState extends State<EbookReaderScreen> {
  double _fontSizeDelta = 0.0;
  String? _searchQuery;
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _getScopeBadge(String id) {
    if (id.contains('gabon') || id.contains('anpn') || id.contains('ipn')) {
      return '🇬🇦 Gabon (Officiel)';
    } else if (id.contains('afrique') || id.contains('arex') || id.contains('ciam') || id.contains('eurin') || id.contains('edicef') || id.contains('towa') || id.contains('hountondji') || id.contains('eboussi')) {
      return '🌍 Afrique (Panafricain)';
    }
    return '🌐 International (Libre)';
  }

  @override
  Widget build(BuildContext context) {
    final res = widget.resource;
    final scopeBadge = _getScopeBadge(res.id);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: EduAppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF0F172A),
        elevation: 0.5,
        fallbackRoute: '/bibliotheque',
        centerTitle: false,
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Rechercher un mot, théorème, chapitre...',
                  border: InputBorder.none,
                ),
                onChanged: (val) {
                  setState(() {
                    _searchQuery = val.trim().isEmpty ? null : val.trim().toLowerCase();
                  });
                },
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    res.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                  ),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE2E8F0),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          scopeBadge,
                          style: const TextStyle(fontSize: 9.5, fontWeight: FontWeight.bold, color: Color(0xFF334155)),
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        '100% Hors-Ligne',
                        style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.w600, color: Color(0xFF059669)),
                      ),
                    ],
                  ),
                ],
              ),
        actions: [
          IconButton(
            tooltip: _isSearching ? 'Fermer la recherche' : 'Rechercher dans l\'ouvrage',
            icon: Icon(_isSearching ? Icons.close_rounded : Icons.search_rounded),
            onPressed: () {
              setState(() {
                _isSearching = !_isSearching;
                if (!_isSearching) {
                  _searchQuery = null;
                  _searchController.clear();
                }
              });
            },
          ),
          IconButton(
            tooltip: 'Réduire le texte',
            icon: const Icon(Icons.text_decrease_rounded),
            onPressed: () {
              if (_fontSizeDelta > -3.0) {
                setState(() => _fontSizeDelta -= 1.0);
              }
            },
          ),
          IconButton(
            tooltip: 'Agrandir le texte',
            icon: const Icon(Icons.text_increase_rounded),
            onPressed: () {
              if (_fontSizeDelta < 6.0) {
                setState(() => _fontSizeDelta += 1.0);
              }
            },
          ),
        ],
      ),
      body: FutureBuilder<String>(
        future: rootBundle.loadString(res.offlineAssetPath ?? ''),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Ouverture du manuel numérique intégral...', style: TextStyle(color: Color(0xFF64748B))),
                ],
              ),
            );
          }

          if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.menu_book_rounded, size: 48, color: Color(0xFF94A3B8)),
                    const SizedBox(height: 12),
                    Text(
                      'Ouvrage en cours de synchronisation.\n${snapshot.error ?? ""}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Color(0xFF64748B), fontSize: 13),
                    ),
                  ],
                ),
              ),
            );
          }

          String content = snapshot.data!;
          if (_searchQuery != null && _searchQuery!.isNotEmpty) {
            final lines = content.split('\n');
            final matchingLines = lines.where((l) => l.toLowerCase().contains(_searchQuery!)).toList();
            if (matchingLines.isNotEmpty) {
              final count = matchingLines.length;
              final preview = matchingLines.map((l) => '> $l').join('\n\n');
              content = '### 🔍 Résultats pour "$_searchQuery" ($count correspondances)\n\n$preview\n\n---\n\n$content';
            }
          }

          return Column(
            children: [
              // Bandeau supérieur informatif
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                color: const Color(0xFFF1F5F9),
                child: Row(
                  children: [
                    const Icon(Icons.verified_rounded, size: 14, color: Color(0xFF059669)),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        '${res.scientificDomain} · ${res.editionYear}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 11, color: Color(0xFF475569), fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),

              // Lecteur Markdown
              Expanded(
                child: Markdown(
                  data: content,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  selectable: true,
                  styleSheet: MarkdownStyleSheet.fromTheme(Theme.of(context)).copyWith(
                    h1: TextStyle(
                      fontSize: 22 + _fontSizeDelta,
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary,
                      height: 1.3,
                    ),
                    h2: TextStyle(
                      fontSize: 18 + _fontSizeDelta,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF0F172A),
                      height: 1.3,
                    ),
                    h3: TextStyle(
                      fontSize: 15 + _fontSizeDelta,
                      fontWeight: FontWeight.w600,
                      color: AppColors.accent,
                      height: 1.3,
                    ),
                    p: TextStyle(
                      fontSize: 13.5 + _fontSizeDelta,
                      height: 1.6,
                      color: const Color(0xFF1E293B),
                    ),
                    listBullet: TextStyle(
                      fontSize: 13.5 + _fontSizeDelta,
                      color: AppColors.primary,
                    ),
                    code: TextStyle(
                      fontSize: 12 + _fontSizeDelta,
                      backgroundColor: const Color(0xFFF1F5F9),
                      color: const Color(0xFF0F172A),
                    ),
                    codeblockDecoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    blockquoteDecoration: const BoxDecoration(
                      border: Border(
                        left: BorderSide(color: AppColors.primary, width: 4),
                      ),
                      color: Color(0xFFF8FAFC),
                    ),
                    tableBorder: TableBorder.all(
                      color: const Color(0xFFCBD5E1),
                      width: 1,
                    ),
                    tableHead: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ),
              ),

              // Barre d'outils inférieure
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
                ),
                child: SafeArea(
                  top: false,
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          onPressed: () {
                            context.push(
                              '/chat?mode=library&notion=${Uri.encodeComponent(res.title)}&subject=${Uri.encodeComponent(res.disciplineLabel)}',
                            );
                          },
                          icon: const Icon(Icons.psychology_rounded, size: 16, color: Color(0xFF7B1FA2)),
                          label: const Text(
                            'Questionner Aleckse sur ce livre',
                            style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: Color(0xFF7B1FA2)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
