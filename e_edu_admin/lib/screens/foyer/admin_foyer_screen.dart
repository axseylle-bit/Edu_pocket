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

  void _toggleMessageSelection(String id) {
    if (id.isEmpty || _isBusy) return;
    if (_selectedMessageIds.contains(id)) {
      setState(() => _selectedMessageIds.remove(id));
      return;
    }
    if (_selectedMessageIds.length >= kMaxAdminBulkDelete) {
      showAdminSelectionLimitSnackBar(context);
      return;
    }
    setState(() => _selectedMessageIds.add(id));
  }

  Future<void> _deleteSelectedMessages() async {
    final targets = _messages
        .where((m) => _selectedMessageIds.contains(m['id']?.toString() ?? ''))
        .toList();
    if (targets.isEmpty) return;
    if (targets.length > kMaxAdminBulkDelete) {
      showAdminSelectionLimitSnackBar(context);
      return;
    }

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
                    'Cliquez sur un ou plusieurs messages pour les mettre en surbrillance (max $kMaxAdminBulkDelete), puis utilisez le bouton Supprimer qui apparaît en haut.',
                    style: TextStyle(fontSize: 14, color: AppColors.textMuted),
                  ),
                ],
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (selectedCount > 0) ...[
                    TextButton(
                      onPressed: () =>
                          setState(() => _selectedMessageIds.clear()),
                      child: const Text('Annuler sélection'),
                    ),
                    Tooltip(
                      message:
                          'Supprimer les messages sélectionnés (double confirmation, max $kMaxAdminBulkDelete)',
                      child: FilledButton.icon(
                        onPressed: _isLoading || _isBusy
                            ? null
                            : _deleteSelectedMessages,
                        icon:
                            const Icon(Icons.delete_outline_rounded, size: 18),
                        label: Text(
                          'Supprimer ($selectedCount/$kMaxAdminBulkDelete)',
                        ),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.error,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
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
                    : ListView.separated(
                        itemCount: filtered.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final m = filtered[index];
                          final id = m['id']?.toString() ?? '';
                          final isSelected = _selectedMessageIds.contains(id);
                          final customText =
                              m['custom_text']?.toString().trim() ?? '';
                          final template = m['template_id']?.toString() ?? '-';
                          final notion = m['notion_label']?.toString() ?? '';
                          return Material(
                            color: isSelected
                                ? AppColors.error.withValues(alpha: 0.09)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12),
                              onTap: _isBusy || id.isEmpty
                                  ? null
                                  : () => _toggleMessageSelection(id),
                              child: Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: isSelected
                                        ? AppColors.error
                                            .withValues(alpha: 0.65)
                                        : AppColors.border,
                                    width: isSelected ? 1.5 : 1,
                                  ),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '${m['prenom_public'] ?? 'Élève'} · ${m['province'] ?? '-'} · ${_formatDate(m['created_at'])}',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: isSelected
                                                  ? AppColors.error
                                                  : AppColors.textDark,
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
                                    if (isSelected) ...[
                                      const SizedBox(width: 10),
                                      const Icon(
                                        Icons.check_circle_rounded,
                                        color: AppColors.error,
                                        size: 20,
                                      ),
                                    ],
                                  ],
                                ),
                              ),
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
