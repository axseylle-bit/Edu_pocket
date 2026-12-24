import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../constants/app_colors.dart';

/// Champ réutilisable dans `e_edu_admin` permettant de rechercher un utilisateur
/// par **nom, e-mail ou téléphone** (avec repli sur UUID exact) au lieu de
/// copier-coller un identifiant technique brut.
class AdminUserPickerField extends StatefulWidget {
  final String label;
  final String? initialUserId;
  final String? initialUserLabel;
  final bool allowClear;
  final ValueChanged<Map<String, dynamic>?> onChanged;

  const AdminUserPickerField({
    super.key,
    required this.label,
    this.initialUserId,
    this.initialUserLabel,
    this.allowClear = false,
    required this.onChanged,
  });

  @override
  State<AdminUserPickerField> createState() => _AdminUserPickerFieldState();
}

class _AdminUserPickerFieldState extends State<AdminUserPickerField> {
  final _client = Supabase.instance.client;
  final _searchCtrl = TextEditingController();

  bool _isSearching = false;
  String? _searchError;
  List<Map<String, dynamic>> _results = const [];
  String? _selectedId;
  String? _selectedLabel;

  @override
  void initState() {
    super.initState();
    _selectedId = widget.initialUserId?.trim().isNotEmpty == true
        ? widget.initialUserId!.trim()
        : null;
    _selectedLabel = widget.initialUserLabel;
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _search(String rawQuery) async {
    final q = rawQuery.trim();
    if (q.length < 2) {
      setState(() {
        _results = const [];
        _searchError = 'Saisissez au moins 2 caractères.';
      });
      return;
    }

    setState(() {
      _isSearching = true;
      _searchError = null;
    });

    try {
      List<dynamic> rows;
      try {
        rows = await _client.rpc(
          'admin_search_users_for_assignment',
          params: {'p_query': q},
        ) as List;
      } catch (_) {
        // Repli défensif si la migration 20270102 n'a pas encore été exécutée.
        rows = await _client
            .from('utilisateurs')
            .select('id, nom, email, role')
            .or('nom.ilike.%$q%,email.ilike.%$q%')
            .limit(12);
      }

      if (!mounted) return;
      final list = rows
          .map((e) => Map<String, dynamic>.from(e as Map))
          .toList();
      setState(() {
        _results = list;
        _isSearching = false;
        if (list.isEmpty) {
          _searchError = 'Aucun compte trouvé pour « $q ».';
        }
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _searchError = 'Erreur de recherche : $e';
        _isSearching = false;
      });
    }
  }

  String _formatUser(Map<String, dynamic> u) {
    final nom = u['nom']?.toString().trim() ?? 'Utilisateur';
    final email = u['email']?.toString().trim() ?? '';
    final tel = u['telephone']?.toString().trim() ?? '';
    final contact = tel.isNotEmpty ? tel : email;
    return contact.isNotEmpty ? '$nom · $contact' : nom;
  }

  void _selectUser(Map<String, dynamic> user) {
    final id = user['id']?.toString() ?? '';
    setState(() {
      _selectedId = id;
      _selectedLabel = _formatUser(user);
      _results = const [];
      _searchError = null;
    });
    widget.onChanged(user);
  }

  void _clearSelection() {
    setState(() {
      _selectedId = null;
      _selectedLabel = null;
    });
    widget.onChanged(null);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_selectedId != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.primary.withValues(alpha: 0.35)),
            ),
            child: Row(
              children: [
                const Icon(Icons.person_rounded, size: 18, color: AppColors.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _selectedLabel ?? _selectedId!,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                      Text(
                        'ID : $_selectedId',
                        style: const TextStyle(
                          fontSize: 10.5,
                          color: AppColors.textMuted,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                if (widget.allowClear)
                  IconButton(
                    tooltip: 'Retirer la sélection',
                    icon: const Icon(Icons.close_rounded, size: 18),
                    onPressed: _clearSelection,
                  ),
              ],
            ),
          ),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _searchCtrl,
                decoration: InputDecoration(
                  labelText: widget.label,
                  hintText: 'Nom, e-mail ou numéro (ex. 077...)',
                  border: const OutlineInputBorder(),
                  isDense: true,
                ),
                onSubmitted: _search,
              ),
            ),
            const SizedBox(width: 8),
            FilledButton(
              onPressed: _isSearching ? null : () => _search(_searchCtrl.text),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
              child: _isSearching
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text('Chercher'),
            ),
          ],
        ),
        if (_searchError != null) ...[
          const SizedBox(height: 6),
          Text(
            _searchError!,
            style: const TextStyle(fontSize: 12, color: AppColors.error),
          ),
        ],
        if (_results.isNotEmpty) ...[
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 180),
            child: Material(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: const BorderSide(color: AppColors.border),
              ),
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: _results.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (_, idx) {
                  final u = _results[idx];
                  final role = u['role']?.toString() ?? 'eleve';
                  return ListTile(
                    dense: true,
                    title: Text(
                      u['nom']?.toString() ?? 'Utilisateur',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      [
                        if ((u['telephone']?.toString() ?? '').isNotEmpty)
                          u['telephone'].toString(),
                        if ((u['email']?.toString() ?? '').isNotEmpty)
                          u['email'].toString(),
                        role,
                      ].join(' · '),
                      overflow: TextOverflow.ellipsis,
                    ),
                    onTap: () => _selectUser(u),
                  );
                },
              ),
            ),
          ),
        ],
      ],
    );
  }
}
