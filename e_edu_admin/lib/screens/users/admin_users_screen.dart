import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';

class AdminUsersScreen extends StatefulWidget {
  const AdminUsersScreen({super.key});

  @override
  State<AdminUsersScreen> createState() => _AdminUsersScreenState();
}

class _AdminUsersScreenState extends State<AdminUsersScreen> {
  final _client = Supabase.instance.client;
  bool _isLoading = true;
  String? _error;
  String _roleFilter = 'all';
  String _searchQuery = '';
  List<Map<String, dynamic>> _users = [];
  Map<String, Map<String, dynamic>> _activeSubByUser = {};
  Map<String, List<String>> _childrenByParent = {};
  Map<String, List<String>> _parentsByChild = {};

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  Future<void> _loadUsers() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final rows = await _client
          .from('utilisateurs')
          .select()
          .order('date_creation', ascending: false)
          .limit(400);
      final users = List<Map<String, dynamic>>.from(rows as List);

      final subsMap = <String, Map<String, dynamic>>{};
      try {
        final subs = await _client
            .from('abonnements')
            .select()
            .eq('statut', 'actif')
            .order('date_fin', ascending: false);
        for (final raw in (subs as List)) {
          final s = Map<String, dynamic>.from(raw);
          final uid = s['utilisateur_id']?.toString();
          if (uid != null && !subsMap.containsKey(uid)) {
            subsMap[uid] = s;
          }
        }
      } catch (_) {
        // Si la politique SELECT admin sur abonnements n'est pas encore appliquée,
        // on continue d'afficher la liste des utilisateurs.
      }

      final nameById = <String, String>{};
      for (final u in users) {
        final uid = u['id']?.toString() ?? '';
        final full = '${u['prenom'] ?? ''} ${u['nom'] ?? ''}'.trim();
        if (uid.isNotEmpty) {
          nameById[uid] = full.isNotEmpty ? full : (u['email']?.toString() ?? 'Utilisateur');
        }
      }

      final childrenByParent = <String, List<String>>{};
      final parentsByChild = <String, List<String>>{};
      try {
        final links = await _client
            .from('liaisons_parents')
            .select('parent_id, eleve_id');
        for (final raw in (links as List)) {
          final l = Map<String, dynamic>.from(raw);
          final pid = l['parent_id']?.toString() ?? '';
          final eid = l['eleve_id']?.toString() ?? '';
          if (pid.isEmpty || eid.isEmpty) continue;
          childrenByParent
              .putIfAbsent(pid, () => [])
              .add(nameById[eid] ?? eid.substring(0, 6));
          parentsByChild
              .putIfAbsent(eid, () => [])
              .add(nameById[pid] ?? pid.substring(0, 6));
        }
      } catch (_) {
        // Politique admin SELECT sur liaisons_parents ajoutée par 20261221_parent_annexe_activity_events.sql.
      }

      if (!mounted) return;
      setState(() {
        _users = users;
        _activeSubByUser = subsMap;
        _childrenByParent = childrenByParent;
        _parentsByChild = parentsByChild;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error =
            'Impossible de lire tous les utilisateurs ($e).\nAssurez-vous d’avoir exécuté la migration SQL 20261224_admin_portal_rls_alignment.sql dans Supabase.';
        _isLoading = false;
      });
    }
  }

  List<Map<String, dynamic>> get _filteredUsers {
    final q = _searchQuery.trim().toLowerCase();
    return _users.where((u) {
      final role = (u['role']?.toString() ?? 'eleve').toLowerCase();
      final isAdmin = u['is_admin'] == true ||
          const {'admin', 'superadmin', 'coordinator', 'concepteur'}.contains(role);
      final isTeacher = u['is_validated_teacher'] == true ||
          role.contains('teacher') ||
          role == 'enseignant' ||
          role == 'professeur';

      switch (_roleFilter) {
        case 'eleve':
          if (role != 'eleve' && role != 'curieux') return false;
          break;
        case 'teacher':
          if (!isTeacher) return false;
          break;
        case 'parent':
          if (role != 'parent') return false;
          break;
        case 'familles':
          final uid = u['id']?.toString() ?? '';
          if (!(_childrenByParent[uid]?.isNotEmpty == true) &&
              !(_parentsByChild[uid]?.isNotEmpty == true)) {
            return false;
          }
          break;
        case 'admin':
          if (!isAdmin) return false;
          break;
      }

      if (q.isEmpty) return true;
      final sub = _activeSubByUser[u['id']?.toString() ?? ''];
      final haystack = [
        u['nom'],
        u['prenom'],
        u['email'],
        u['telephone'],
        u['role'],
        u['partner_card_code'],
        sub?['palier'],
      ].where((v) => v != null).join(' ').toLowerCase();
      return haystack.contains(q);
    }).toList();
  }

  String _formatDate(dynamic value) {
    if (value == null) return '-';
    try {
      final d = DateTime.parse(value.toString()).toLocal();
      return '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
    } catch (_) {
      return value.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredUsers;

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
                      'Utilisateurs & Formules',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Suivi en temps réel des élèves, parents, enseignants partenaires et abonnements actifs.',
                      style: TextStyle(fontSize: 14, color: AppColors.textMuted),
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                onPressed: _isLoading ? null : _loadUsers,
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
              _buildFilterChip('Tous (${_users.length})', 'all'),
              _buildFilterChip('Élèves', 'eleve'),
              _buildFilterChip('Enseignants', 'teacher'),
              _buildFilterChip('Parents', 'parent'),
              _buildFilterChip('Familles liées', 'familles'),
              _buildFilterChip('Admins', 'admin'),
              SizedBox(
                width: 280,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Nom, email, téléphone, formule…',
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
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : filtered.isEmpty
                      ? const Center(
                          child: Text(
                            'Aucun utilisateur trouvé.',
                            style: TextStyle(color: AppColors.textMuted),
                          ),
                        )
                      : SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: DataTable(
                              columns: const [
                                DataColumn(label: Text('Nom')),
                                DataColumn(label: Text('Email / Téléphone')),
                                DataColumn(label: Text('Rôle & Statut')),
                                DataColumn(label: Text('Liens familiaux')),
                                DataColumn(label: Text('Formule active')),
                                DataColumn(label: Text('Inscription')),
                              ],
                              rows: filtered.map((u) {
                                final uid = u['id']?.toString() ?? '';
                                final sub = _activeSubByUser[uid];
                                final fullName =
                                    '${u['prenom'] ?? ''} ${u['nom'] ?? ''}'.trim();
                                final role = u['role']?.toString() ?? 'eleve';
                                final isAdmin = u['is_admin'] == true;
                                final isValidatedTeacher =
                                    u['is_validated_teacher'] == true;
                                final cardCode =
                                    u['partner_card_code']?.toString();
                                final childrenNames = _childrenByParent[uid] ?? const [];
                                final parentsNames = _parentsByChild[uid] ?? const [];

                                return DataRow(
                                  cells: [
                                    DataCell(
                                      Text(
                                        fullName.isEmpty ? 'Sans nom' : fullName,
                                        style: const TextStyle(fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                    DataCell(
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          if ((u['email']?.toString() ?? '').isNotEmpty)
                                            SelectableText(u['email'].toString()),
                                          if ((u['telephone']?.toString() ?? '').isNotEmpty)
                                            Text(
                                              u['telephone'].toString(),
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color: AppColors.textMuted,
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                    DataCell(
                                      Wrap(
                                        spacing: 6,
                                        children: [
                                          _chip(role, AppColors.primary),
                                          if (isAdmin) _chip('Super Admin', Colors.amber.shade900),
                                          if (isValidatedTeacher)
                                            _chip(
                                              cardCode != null && cardCode.isNotEmpty
                                                  ? 'Certifié · $cardCode'
                                                  : 'Enseignant Certifié',
                                              AppColors.success,
                                            ),
                                        ],
                                      ),
                                    ),
                                    DataCell(
                                      childrenNames.isEmpty && parentsNames.isEmpty
                                          ? const Text(
                                              '—',
                                              style: TextStyle(color: AppColors.textMuted),
                                            )
                                          : Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                if (childrenNames.isNotEmpty)
                                                  Text(
                                                    'Parent de : ${childrenNames.join(', ')}',
                                                    style: const TextStyle(
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.w600,
                                                      color: AppColors.primary,
                                                    ),
                                                  ),
                                                if (parentsNames.isNotEmpty)
                                                  Text(
                                                    'Enfant de : ${parentsNames.join(', ')}',
                                                    style: const TextStyle(
                                                      fontSize: 12,
                                                      color: AppColors.textMuted,
                                                    ),
                                                  ),
                                              ],
                                            ),
                                    ),
                                    DataCell(
                                      sub == null
                                          ? const Text(
                                              'Socrate (Gratuit)',
                                              style: TextStyle(color: AppColors.textMuted),
                                            )
                                          : Text(
                                              '${sub['palier'] ?? 'Actif'} (jusqu’au ${_formatDate(sub['date_fin'])})',
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.success,
                                              ),
                                            ),
                                    ),
                                    DataCell(Text(_formatDate(u['date_creation']))),
                                  ],
                                );
                              }).toList(),
                            ),
                          ),
                        ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    final selected = _roleFilter == value;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      selectedColor: AppColors.primary,
      labelStyle: TextStyle(
        color: selected ? Colors.white : AppColors.textDark,
        fontWeight: FontWeight.w600,
      ),
      onSelected: (_) => setState(() => _roleFilter = value),
    );
  }

  Widget _chip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 11.5,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
