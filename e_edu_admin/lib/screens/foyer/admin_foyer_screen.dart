import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/admin_double_delete_dialog.dart';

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
  final Set<String> _selectedMessageIds = {};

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
      final messages = List<Map<String, dynamic>>.from(rows as List);
      final validIds = messages
          .map((m) => m['id']?.toString() ?? '')
          .where((id) => id.isNotEmpty)
          .toSet();
      if (!mounted) return;
      setState(() {
        _messages = messages;
        _selectedMessageIds.removeWhere((id) => !validIds.contains(id));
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

  Future<void> _deleteSelectedMessages() async {
    final targets = _messages
        .where((m) => _selectedMessageIds.contains(m['id']?.toString() ?? ''))
        .toList();
    if (targets.isEmpty) return;

    final previewItems = targets.map((msg) {
      final customText = msg['custom_text']?.toString().trim() ?? '';
      final content = customText.isNotEmpty
          ? customText
          : '[${msg['template_id'] ?? '-'}] ${msg['notion_label'] ?? ''}'.trim();
      return AdminDeletePreviewItem(
        title: '${msg['prenom_public'] ?? 'Élève'} · ${msg['province'] ?? '-'}',
        subtitle: content,
      );
    }).toList();

    final ids = targets
        .map((m) => m['id']?.toString() ?? '')
        .where((id) => id.isNotEmpty)
        .toList();

    final deleted = await showAdminDoubleDeleteDialog(
      context: context,
      singularLabel: 'ce message',
      pluralLabel: 'messages',
      warningNote:
          'Cette action est irréversible. Les messages cochés seront supprimés définitivement du Foyer d’Entraide.',
      checkboxLabel: targets.length == 1
          ? 'Je confirme vouloir supprimer ce message du Foyer.'
          : 'Je confirme vouloir supprimer ces ${targets.length} messages du Foyer.',
      items: previewItems,
      onConfirmDelete: () async {
        try {
          await _client.from('foyer_messages').delete().inFilter('id', ids);
          return const AdminDeleteResult.ok();
        } catch (e) {
          return AdminDeleteResult.error('Erreur : $e');
        }
      },
    );
    if (!deleted || !mounted) return;

    setState(() {
      _selectedMessageIds.clear();
      _isBusy = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          ids.length == 1
              ? 'Message supprimé du Foyer.'
              : '${ids.length} messages supprimés du Foyer.',
        ),
        backgroundColor: AppColors.success,
      ),
    );
    try {
      await _loadMessages();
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
    final selectedCount = _selectedMessageIds.length;
    final allVisibleSelected = filtered.isNotEmpty &&
        filtered.every(
            (m) => _selectedMessageIds.contains(m['id']?.toString() ?? ''));

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 12,
            runSpacing: 10,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Modération Foyer d’Entraide',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Cochez un ou plusieurs messages puis appuyez sur Supprimer (double confirmation).',
                    style: TextStyle(fontSize: 14, color: AppColors.textMuted),
                  ),
                ],
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (selectedCount > 0)
                    TextButton(
                      onPressed: () =>
                          setState(() => _selectedMessageIds.clear()),
                      child: const Text('Tout décocher'),
                    ),
                  Tooltip(
                    message: selectedCount == 0
                        ? 'Cochez un ou plusieurs messages à supprimer'
                        : 'Supprimer les messages sélectionnés (double confirmation)',
                    child: FilledButton.icon(
                      onPressed: _isLoading || _isBusy || selectedCount == 0
                          ? null
                          : _deleteSelectedMessages,
                      icon: const Icon(Icons.delete_outline_rounded, size: 18),
                      label: Text(
                        selectedCount > 0
                            ? 'Supprimer ($selectedCount)'
                            : 'Supprimer',
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.error,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                  FilledButton.icon(
                    onPressed: _isLoading || _isBusy ? null : _loadMessages,
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('Actualiser'),
                    style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primary),
                  ),
                ],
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
                    : Column(
                        children: [
                          Row(
                            children: [
                              Checkbox(
                                value: allVisibleSelected,
                                onChanged: (v) {
                                  setState(() {
                                    if (v == true) {
                                      for (final m in filtered) {
                                        final id = m['id']?.toString() ?? '';
                                        if (id.isNotEmpty) {
                                          _selectedMessageIds.add(id);
                                        }
                                      }
                                    } else {
                                      for (final m in filtered) {
                                        _selectedMessageIds
                                            .remove(m['id']?.toString() ?? '');
                                      }
                                    }
                                  });
                                },
                              ),
                              Text(
                                allVisibleSelected
                                    ? 'Tout décocher (${filtered.length})'
                                    : 'Tout cocher (${filtered.length})',
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                          Expanded(
                            child: ListView.separated(
                              itemCount: filtered.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: 10),
                              itemBuilder: (context, index) {
                                final m = filtered[index];
                                final id = m['id']?.toString() ?? '';
                                final isSelected =
                                    _selectedMessageIds.contains(id);
                                final customText =
                                    m['custom_text']?.toString().trim() ?? '';
                                final template =
                                    m['template_id']?.toString() ?? '-';
                                final notion =
                                    m['notion_label']?.toString() ?? '';
                                return Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? AppColors.error
                                            .withValues(alpha: 0.05)
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: isSelected
                                          ? AppColors.error
                                              .withValues(alpha: 0.45)
                                          : AppColors.border,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Checkbox(
                                        value: isSelected,
                                        onChanged: _isBusy || id.isEmpty
                                            ? null
                                            : (v) {
                                                setState(() {
                                                  if (v == true) {
                                                    _selectedMessageIds.add(id);
                                                  } else {
                                                    _selectedMessageIds
                                                        .remove(id);
                                                  }
                                                });
                                              },
                                      ),
                                      const SizedBox(width: 4),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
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
                                              style:
                                                  const TextStyle(fontSize: 14),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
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
