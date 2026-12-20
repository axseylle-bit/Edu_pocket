import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';

class AdminFoyerScreen extends StatefulWidget {
  const AdminFoyerScreen({super.key});

  @override
  State<AdminFoyerScreen> createState() => _AdminFoyerScreenState();
}

class _AdminFoyerScreenState extends State<AdminFoyerScreen> {
  final _client = Supabase.instance.client;
  bool _isLoading = true;
  bool _isBusy = false;
  String? _error;
  String _filter = 'all'; // 'all', 'custom'
  String _searchQuery = '';
  List<Map<String, dynamic>> _messages = [];

  @override
  void initState() {
    super.initState();
    _loadMessages();
  }

  Future<void> _loadMessages() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final rows = await _client
          .from('foyer_messages')
          .select()
          .order('created_at', ascending: false)
          .limit(200);
      if (!mounted) return;
      setState(() {
        _messages = List<Map<String, dynamic>>.from(rows as List);
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error =
            'Impossible de charger les messages du Foyer ($e).\nAssurez-vous d’avoir exécuté la migration SQL 20261225_admin_foyer_moderation_rls.sql dans Supabase.';
        _isLoading = false;
      });
    }
  }

  List<Map<String, dynamic>> get _filteredMessages {
    final q = _searchQuery.trim().toLowerCase();
    return _messages.where((m) {
      if (_filter == 'custom' &&
          (m['custom_text']?.toString().trim().isEmpty ?? true)) {
        return false;
      }
      if (q.isEmpty) return true;
      final haystack = [
        m['prenom_public'],
        m['province'],
        m['template_id'],
        m['notion_label'],
        m['custom_text'],
      ].where((v) => v != null).join(' ').toLowerCase();
      return haystack.contains(q);
    }).toList();
  }

  Future<void> _deleteMessage(Map<String, dynamic> msg) async {
    final id = msg['id']?.toString();
    if (id == null) return;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Supprimer ce message du Foyer ?'),
        content: Text(
          'Auteur : ${msg['prenom_public'] ?? '-'} (${msg['province'] ?? '-'})\n'
          'Contenu : ${msg['custom_text'] ?? msg['notion_label'] ?? msg['template_id'] ?? '-'}',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Annuler')),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
    if (ok != true) return;

    setState(() => _isBusy = true);
    try {
      await _client.from('foyer_messages').delete().eq('id', id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Message supprimé du Foyer.'),
          backgroundColor: AppColors.success,
        ),
      );
      await _loadMessages();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur : $e'), backgroundColor: AppColors.error),
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  String _formatDate(dynamic value) {
    if (value == null) return '-';
    try {
      final d = DateTime.parse(value.toString()).toLocal();
      return '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year} '
          '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
    } catch (_) {
      return value.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredMessages;

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Modération Foyer d’Entraide',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Surveillez les messages récents du Foyer et supprimez immédiatement tout contenu hors-charte.',
                      style: TextStyle(fontSize: 14, color: AppColors.textMuted),
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                onPressed: _isLoading || _isBusy ? null : _loadMessages,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Actualiser'),
                style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ChoiceChip(
                label: Text('Tous (${_messages.length})'),
                selected: _filter == 'all',
                selectedColor: AppColors.primary,
                labelStyle: TextStyle(
                  color: _filter == 'all' ? Colors.white : AppColors.textDark,
                  fontWeight: FontWeight.w600,
                ),
                onSelected: (_) => setState(() => _filter = 'all'),
              ),
              ChoiceChip(
                label: const Text('Messages libres (texte court)'),
                selected: _filter == 'custom',
                selectedColor: AppColors.primary,
                labelStyle: TextStyle(
                  color: _filter == 'custom' ? Colors.white : AppColors.textDark,
                  fontWeight: FontWeight.w600,
                ),
                onSelected: (_) => setState(() => _filter = 'custom'),
              ),
              SizedBox(
                width: 280,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Filtrer par prénom, province, texte…',
                    prefixIcon: const Icon(Icons.search, size: 18),
                    isDense: true,
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onChanged: (v) => setState(() => _searchQuery = v),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (_error != null)
            Container(
              padding: const EdgeInsets.all(14),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(_error!, style: const TextStyle(color: AppColors.error)),
            ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : filtered.isEmpty
                    ? const Center(
                        child: Text(
                          'Aucun message actif dans le Foyer.',
                          style: TextStyle(color: AppColors.textMuted),
                        ),
                      )
                    : ListView.separated(
                        itemCount: filtered.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final m = filtered[index];
                          final customText = m['custom_text']?.toString().trim() ?? '';
                          final template = m['template_id']?.toString() ?? '-';
                          final notion = m['notion_label']?.toString() ?? '';
                          return Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${m['prenom_public'] ?? 'Élève'} · ${m['province'] ?? '-'} · ${_formatDate(m['created_at'])}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.textDark,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        customText.isNotEmpty
                                            ? customText
                                            : '[$template] ${notion.isNotEmpty ? notion : ''}',
                                        style: const TextStyle(fontSize: 14),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Supprimer ce message',
                                  icon: const Icon(Icons.delete_outline_rounded, color: AppColors.error),
                                  onPressed: _isBusy ? null : () => _deleteMessage(m),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}
