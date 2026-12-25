import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/widgets/admin_double_delete_dialog.dart';

class AdminUsersScreen extends StatefulWidget {
  const AdminUsersScreen({super.key});

  @override
  State<AdminUsersScreen> createState() => _AdminUsersScreenState();
}

class _AdminUsersScreenState extends State<AdminUsersScreen> {
  final _client = Supabase.instance.client;
  bool _isLoading = true;
  String? _error;
  String? _linksError;
  bool _linksLoadedViaRpc = false;
  int _totalLinksCount = 0;
  String _roleFilter = 'all';
  String _searchQuery = '';
  List<Map<String, dynamic>> _users = [];
  Map<String, Map<String, dynamic>> _activeSubByUser = {};
  Map<String, List<String>> _childrenByParent = {};
  Map<String, List<String>> _parentsByChild = {};
  List<Map<String, dynamic>> _familyLinks = [];
  final Set<String> _selectedUserIds = {};

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  String _shortId(String id) => id.length > 6 ? id.substring(0, 6) : id;

  String _formatUserName(Map<String, dynamic> u) {
    final full = '${u['prenom'] ?? ''} ${u['nom'] ?? ''}'.trim();
    if (full.isNotEmpty) return full;
    final email = u['email']?.toString().trim() ?? '';
    if (email.isNotEmpty) return email;
    return 'Utilisateur';
  }

  String _formatChildLabel(Map<String, dynamic> link, Map<String, String> nameById) {
    final eid = link['eleve_id']?.toString() ?? '';
    final rawName = link['eleve_name']?.toString().trim() ?? '';
    final baseName = rawName.isNotEmpty
        ? rawName
        : (nameById[eid] ?? _shortId(eid));
    final niveau = link['eleve_niveau']?.toString().trim() ?? '';
    final serie = link['eleve_serie']?.toString().trim() ?? '';
    final classe = [niveau, serie].where((s) => s.isNotEmpty).join(' ');
    return classe.isNotEmpty ? '$baseName ($classe)' : baseName;
  }

  Future<void> _loadUsers() async {
    setState(() {
      _isLoading = true;
      _error = null;
      _linksError = null;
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
        if (uid.isNotEmpty) {
          nameById[uid] = _formatUserName(u);
        }
      }

      final childrenByParent = <String, List<String>>{};
      final parentsByChild = <String, List<String>>{};
      final familyLinks = <Map<String, dynamic>>[];
      var linksLoadedViaRpc = false;
      var totalLinksCount = 0;
      String? linksError;

      // 1) Voie prioritaire : RPC admin SECURITY DEFINER (contourne tout blocage RLS)
      try {
        final rpcRes = await _client.rpc('admin_get_family_links');
        if (rpcRes is Map && rpcRes['success'] == true) {
          linksLoadedViaRpc = true;
          final rawLinks = rpcRes['links'];
          final linksList = rawLinks is List ? rawLinks : const [];
          totalLinksCount = (rpcRes['links_count'] is num)
              ? (rpcRes['links_count'] as num).toInt()
              : linksList.length;

          for (final raw in linksList) {
            final l = Map<String, dynamic>.from(raw as Map);
            final pid = l['parent_id']?.toString() ?? '';
            final eid = l['eleve_id']?.toString() ?? '';
            if (pid.isEmpty || eid.isEmpty) continue;

            final parentName = (l['parent_name']?.toString().trim().isNotEmpty == true)
                ? l['parent_name'].toString().trim()
                : (nameById[pid] ?? _shortId(pid));
            final childLabel = _formatChildLabel(l, nameById);

            familyLinks.add({
              ...l,
              'parent_name': parentName,
              'eleve_label': childLabel,
            });
            childrenByParent.putIfAbsent(pid, () => []).add(childLabel);
            parentsByChild.putIfAbsent(eid, () => []).add(parentName);
          }
        }
      } catch (_) {
        // Repli vers la lecture directe de la table liaisons_parents
      }

      // 2) Repli : lecture directe de public.liaisons_parents si la RPC n'est pas encore déployée
      if (!linksLoadedViaRpc) {
        try {
          final links = await _client
              .from('liaisons_parents')
              .select('parent_id, eleve_id');
          final linksList = List<Map<String, dynamic>>.from(links as List);
          totalLinksCount = linksList.length;

          for (final l in linksList) {
            final pid = l['parent_id']?.toString() ?? '';
            final eid = l['eleve_id']?.toString() ?? '';
            if (pid.isEmpty || eid.isEmpty) continue;

            final parentName = nameById[pid] ?? _shortId(pid);
            final childName = nameById[eid] ?? _shortId(eid);

            familyLinks.add({
              'parent_id': pid,
              'parent_name': parentName,
              'eleve_id': eid,
              'eleve_name': childName,
              'eleve_label': childName,
              'statut': 'actif',
            });
            childrenByParent.putIfAbsent(pid, () => []).add(childName);
            parentsByChild.putIfAbsent(eid, () => []).add(parentName);
          }
        } catch (e) {
          linksError =
              'Impossible de lire les liens familiaux ($e). Exécutez la migration SQL 20261222_admin_family_links_rpc.sql dans Supabase.';
        }
      }

      final validIds = users
          .where((u) => !_isAdminUser(u))
          .map((u) => u['id']?.toString() ?? '')
          .where((id) => id.isNotEmpty)
          .toSet();
      if (!mounted) return;
      setState(() {
        _users = users;
        _selectedUserIds.removeWhere((id) => !validIds.contains(id));
        _activeSubByUser = subsMap;
        _childrenByParent = childrenByParent;
        _parentsByChild = parentsByChild;
        _familyLinks = familyLinks;
        _linksLoadedViaRpc = linksLoadedViaRpc;
        _totalLinksCount = totalLinksCount;
        _linksError = linksError;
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

  bool _isParentUser(Map<String, dynamic> u) =>
      (u['role']?.toString() ?? '').toLowerCase() == 'parent';

  bool _isAdminUser(Map<String, dynamic> u) {
    final role = (u['role']?.toString() ?? '').toLowerCase();
    return u['is_admin'] == true ||
        const {'admin', 'superadmin', 'coordinator', 'concepteur'}.contains(role);
  }

  bool _isSimpleTeacherUser(Map<String, dynamic> u) {
    final role = (u['role']?.toString() ?? '').toLowerCase();
    return role == 'ip_learner';
  }

  bool _isTeamUser(Map<String, dynamic> u) {
    final role = (u['role']?.toString() ?? '').toLowerCase();
    return u['is_validated_teacher'] == true ||
        role == 'contributor' ||
        role == 'dpf_director' ||
        role == 'dpf_deputy' ||
        role == 'ip_inspector' ||
        role == 'role_applicant';
  }

  String _prettyRoleLabel(String rawRole) {
    switch (rawRole.trim().toLowerCase()) {
      case 'eleve':
      case 'curieux':
        return 'Élève';
      case 'parent':
        return 'Parent';
      case 'ip_learner':
        return 'Enseignant';
      case 'contributor':
        return 'Contributeur';
      case 'dpf_director':
        return 'DPF';
      case 'dpf_deputy':
        return 'DPF Adjoint';
      case 'ip_inspector':
        return 'Inspecteur Pédagogique';
      case 'role_applicant':
        return 'Demande en attente';
      case 'admin':
      case 'superadmin':
      case 'coordinator':
      case 'concepteur':
        return 'Admin';
      default:
        return rawRole;
    }
  }

  Color _roleBadgeColor(String rawRole) {
    switch (rawRole.trim().toLowerCase()) {
      case 'ip_learner':
        return Colors.teal.shade700;
      case 'contributor':
        return AppColors.success;
      case 'dpf_director':
        return Colors.indigo.shade700;
      case 'dpf_deputy':
        return Colors.indigo.shade400;
      case 'ip_inspector':
        return Colors.amber.shade900;
      case 'role_applicant':
        return Colors.deepOrange.shade700;
      case 'parent':
        return Colors.blueGrey.shade700;
      default:
        return AppColors.primary;
    }
  }

  bool _hasFamilyLink(Map<String, dynamic> u) {
    final uid = u['id']?.toString() ?? '';
    return (_childrenByParent[uid]?.isNotEmpty == true) ||
        (_parentsByChild[uid]?.isNotEmpty == true);
  }

  List<Map<String, dynamic>> get _parentUsers =>
      _users.where(_isParentUser).toList();

  List<Map<String, dynamic>> get _unlinkedParents => _parentUsers
      .where((u) => !(_childrenByParent[u['id']?.toString() ?? '']?.isNotEmpty == true))
      .toList();

  List<Map<String, dynamic>> get _filteredUsers {
    final q = _searchQuery.trim().toLowerCase();
    return _users.where((u) {
      final role = (u['role']?.toString() ?? 'eleve').toLowerCase();
      switch (_roleFilter) {
        case 'eleve':
          if (role != 'eleve' && role != 'curieux') return false;
          break;
        case 'teacher':
          if (!_isSimpleTeacherUser(u)) return false;
          break;
        case 'team':
          if (!_isTeamUser(u)) return false;
          break;
        case 'parent':
          if (!_isParentUser(u)) return false;
          break;
        case 'familles':
          if (!_hasFamilyLink(u)) return false;
          break;
        case 'admin':
          if (!_isAdminUser(u)) return false;
          break;
      }

      if (q.isEmpty) return true;
      final uid = u['id']?.toString() ?? '';
      final sub = _activeSubByUser[uid];
      final haystack = [
        u['nom'],
        u['prenom'],
        u['email'],
        u['telephone'],
        u['role'],
        u['partner_card_code'],
        sub?['palier'],
        ...?_childrenByParent[uid],
        ...?_parentsByChild[uid],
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

  void _toggleUserSelection(String uid) {
    if (uid.isEmpty) return;
    if (_selectedUserIds.contains(uid)) {
      setState(() => _selectedUserIds.remove(uid));
      return;
    }
    if (_selectedUserIds.length >= kMaxAdminBulkDelete) {
      showAdminSelectionLimitSnackBar(context);
      return;
    }
    setState(() => _selectedUserIds.add(uid));
  }

  Future<void> _confirmAndDeleteSelectedUsers() async {
    final targets = _users
        .where((u) =>
            !_isAdminUser(u) &&
            _selectedUserIds.contains(u['id']?.toString() ?? ''))
        .toList();
    if (targets.isEmpty) return;
    if (targets.length > kMaxAdminBulkDelete) {
      showAdminSelectionLimitSnackBar(context);
      return;
    }

    final previewItems = targets.map((u) {
      final uid = u['id']?.toString() ?? '';
      final fullName = _formatUserName(u);
      final email = u['email']?.toString().trim() ?? '';
      final phone = u['telephone']?.toString().trim() ?? '';
      final role = u['role']?.toString() ?? 'eleve';
      final sub = _activeSubByUser[uid];
      final details = [
        if (email.isNotEmpty) 'E-mail : $email',
        if (phone.isNotEmpty) 'Tél. : $phone',
        'Rôle : $role',
      ].join(' · ');
      return AdminDeletePreviewItem(
        title: fullName,
        subtitle: details,
        warning: sub != null
            ? 'Attention : abonnement actif (${sub['palier'] ?? 'Actif'} jusqu’au ${_formatDate(sub['date_fin'])}).'
            : null,
      );
    }).toList();

    var deletedCount = 0;
    final failedNames = <String>[];

    final completed = await showAdminDoubleDeleteDialog(
      context: context,
      singularLabel: 'ce compte',
      pluralLabel: 'comptes',
      warningNote:
          'Cette action est irréversible. Les comptes sélectionnés seront supprimés définitivement et leurs numéros / e-mails seront immédiatement libérés pour une nouvelle inscription.',
      checkboxLabel: targets.length == 1
          ? 'Je confirme vouloir supprimer ce compte et libérer son numéro / e-mail.'
          : 'Je confirme vouloir supprimer ces ${targets.length} comptes et libérer leurs numéros / e-mails.',
      items: previewItems,
      onConfirmDelete: () async {
        deletedCount = 0;
        failedNames.clear();
        for (final u in targets) {
          final uid = u['id']?.toString() ?? '';
          final name = _formatUserName(u);
          try {
            final res = await _client.rpc(
              'admin_delete_user_account',
              params: {
                'p_target_user_id': uid,
                'p_confirm_phrase': 'SUPPRIMER',
              },
            );
            if (res is Map && res['success'] == true) {
              deletedCount++;
            } else {
              final reason = (res is Map ? res['message']?.toString() : null) ??
                  'refusé';
              failedNames.add('$name ($reason)');
            }
          } catch (e) {
            failedNames.add('$name ($e)');
          }
        }
        if (deletedCount == 0) {
          return AdminDeleteResult.error(
            'Aucun compte supprimé : ${failedNames.join(', ')}. '
            'Vérifiez que la migration SQL 20261222_admin_delete_user_rpc.sql a bien été exécutée dans Supabase.',
          );
        }
        return const AdminDeleteResult.ok();
      },
    );

    if (completed && mounted) {
      setState(() => _selectedUserIds.clear());
      final msg = failedNames.isEmpty
          ? (deletedCount == 1
              ? '1 compte supprimé. Le numéro et l’e-mail sont libérés.'
              : '$deletedCount comptes supprimés. Les numéros et e-mails sont libérés.')
          : '$deletedCount compte(s) supprimé(s). Échec pour : ${failedNames.join(', ')}.';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(msg),
          backgroundColor:
              failedNames.isEmpty ? AppColors.success : AppColors.error,
        ),
      );
      await _loadUsers();
    }
  }

  Widget _buildFamilyLinksCell(Map<String, dynamic> u) {
    final uid = u['id']?.toString() ?? '';
    final childrenNames = _childrenByParent[uid] ?? const [];
    final parentsNames = _parentsByChild[uid] ?? const [];
    final isParent = _isParentUser(u);

    if (childrenNames.isEmpty && parentsNames.isEmpty) {
      if (isParent) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: AppColors.warning.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Text(
            'Aucun enfant lié',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFF8A6100),
            ),
          ),
        );
      }
      return const Text(
        '—',
        style: TextStyle(color: AppColors.textMuted),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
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
              fontWeight: FontWeight.w500,
              color: AppColors.textMuted,
            ),
          ),
      ],
    );
  }

  Widget _buildFamilySummaryPanel() {
    final parents = _parentUsers;
    final unlinked = _unlinkedParents;

    // Group links by parent so multi-child parents read cleanly on one line.
    final grouped = <String, Map<String, dynamic>>{};
    for (final link in _familyLinks) {
      final pid = link['parent_id']?.toString() ?? '';
      if (pid.isEmpty) continue;
      final entry = grouped.putIfAbsent(
        pid,
        () => {
          'parent_name': link['parent_name']?.toString() ?? _shortId(pid),
          'children': <String>[],
        },
      );
      (entry['children'] as List<String>)
          .add(link['eleve_label']?.toString() ?? 'Élève');
    }

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 12,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Icon(Icons.family_restroom_rounded, color: AppColors.primary, size: 20),
              const Text(
                'Liens de parenté (Parent ↔ Élève)',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              _chip('${parents.length} parent(s)', AppColors.primary),
              _chip('$_totalLinksCount liaison(s) active(s)', AppColors.success),
              if (unlinked.isNotEmpty)
                _chip('${unlinked.length} sans enfant lié', const Color(0xFF9A6B00)),
            ],
          ),
          const SizedBox(height: 10),
          if (!_linksLoadedViaRpc && _linksError == null)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.warning.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                'Lecture directe active (RPC admin non détectée). Si des liaisons existent déjà mais n’apparaissent pas, exécutez la migration SQL 20261222_admin_family_links_rpc.sql dans Supabase.',
                style: TextStyle(fontSize: 12.5, color: Color(0xFF7A5600)),
              ),
            ),
          if (grouped.isNotEmpty) ...[
            for (final entry in grouped.values)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '${entry['parent_name']}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.textDark,
                        ),
                      ),
                      const TextSpan(
                        text: '  →  parent de  ',
                        style: TextStyle(color: AppColors.textMuted),
                      ),
                      TextSpan(
                        text: (entry['children'] as List<String>).join(', '),
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  style: const TextStyle(fontSize: 13),
                ),
              ),
          ] else
            const Text(
              'Aucune liaison Parent ↔ Élève enregistrée pour le moment.',
              style: TextStyle(fontSize: 13, color: AppColors.textMuted),
            ),
          if (unlinked.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              'Parents sans enfant lié : ${unlinked.map(_formatUserName).join(', ')} '
              '(aucun code d’invitation élève saisi pour ce compte).',
              style: const TextStyle(fontSize: 12.5, color: Color(0xFF8A6100)),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredUsers;
    final studentCount = _users.where((u) {
      final r = (u['role']?.toString() ?? 'eleve').toLowerCase();
      return r == 'eleve' || r == 'curieux';
    }).length;
    final simpleTeacherCount = _users.where(_isSimpleTeacherUser).length;
    final teamCount = _users.where(_isTeamUser).length;
    final parentCount = _parentUsers.length;
    final linkedUsersCount = _users.where(_hasFamilyLink).length;
    final adminCount = _users.where(_isAdminUser).length;
    final showFamilyPanel =
        !_isLoading && (_roleFilter == 'parent' || _roleFilter == 'familles');
    final isMobile = MediaQuery.sizeOf(context).width < 680;
    final selectedCount = _selectedUserIds.length;

    return ListView(
      padding: EdgeInsets.all(isMobile ? 14.0 : 24.0),
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 10,
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: isMobile ? double.infinity : 540,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Utilisateurs & Formules',
                    style: TextStyle(
                      fontSize: isMobile ? 21 : 26,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Cliquez sur un ou plusieurs noms pour les mettre en surbrillance (max $kMaxAdminBulkDelete), puis utilisez le bouton Supprimer qui apparaît en haut.',
                    style: TextStyle(
                      fontSize: isMobile ? 12.5 : 14,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                if (selectedCount > 0) ...[
                  TextButton(
                    onPressed: () => setState(() => _selectedUserIds.clear()),
                    child: const Text('Annuler sélection'),
                  ),
                  Tooltip(
                    message:
                        'Supprimer les comptes sélectionnés (double confirmation, max $kMaxAdminBulkDelete)',
                    child: FilledButton.icon(
                      onPressed:
                          _isLoading ? null : _confirmAndDeleteSelectedUsers,
                      icon: const Icon(Icons.delete_outline_rounded, size: 18),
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
                  onPressed: _isLoading ? null : _loadUsers,
                  icon: const Icon(Icons.refresh_rounded, size: 18),
                  label: Text(isMobile ? 'Maj' : 'Actualiser'),
                  style:
                      FilledButton.styleFrom(backgroundColor: AppColors.primary),
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: isMobile ? 12 : 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            _buildFilterChip('Tous (${_users.length})', 'all'),
            _buildFilterChip('Élèves ($studentCount)', 'eleve'),
            _buildFilterChip('Enseignants ($simpleTeacherCount)', 'teacher'),
            _buildFilterChip('Équipe DPF / Contrib. / IP ($teamCount)', 'team'),
            _buildFilterChip('Parents ($parentCount)', 'parent'),
            _buildFilterChip(
              'Familles liées ($_totalLinksCount${linkedUsersCount > 0 ? ' · $linkedUsersCount profils' : ''})',
              'familles',
            ),
            _buildFilterChip('Admins ($adminCount)', 'admin'),
            SizedBox(
              width: isMobile ? double.infinity : 280,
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
        SizedBox(height: isMobile ? 12 : 16),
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
        if (_linksError != null)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: AppColors.warning.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.warning),
            ),
            child: Text(
              _linksError!,
              style: const TextStyle(color: Color(0xFF7A5600), fontWeight: FontWeight.w500),
            ),
          ),
        if (showFamilyPanel) _buildFamilySummaryPanel(),
        Container(
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 280),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: _isLoading
              ? const Padding(
                  padding: EdgeInsets.all(48),
                  child: Center(child: CircularProgressIndicator()),
                )
              : filtered.isEmpty
                  ? const Padding(
                      padding: EdgeInsets.all(48),
                      child: Center(
                        child: Text(
                          'Aucun utilisateur trouvé.',
                          style: TextStyle(color: AppColors.textMuted),
                        ),
                      ),
                    )
                  : SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                              showCheckboxColumn: false,
                              dataRowMinHeight: 56,
                              dataRowMaxHeight: double.infinity,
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
                                final fullName = _formatUserName(u);
                                final role = u['role']?.toString() ?? 'eleve';
                                final isAdmin = u['is_admin'] == true;
                                final isProtected = _isAdminUser(u);
                                final isSelected =
                                    !isProtected && _selectedUserIds.contains(uid);
                                final isValidatedTeacher =
                                    u['is_validated_teacher'] == true;
                                final cardCode =
                                    u['partner_card_code']?.toString();
                                final hasInlineLink =
                                    _isParentUser(u) || _hasFamilyLink(u);

                                return DataRow(
                                  selected: isSelected,
                                  color: WidgetStateProperty.resolveWith((states) {
                                    if (states.contains(WidgetState.selected)) {
                                      return AppColors.error
                                          .withValues(alpha: 0.11);
                                    }
                                    if (!isProtected &&
                                        states.contains(WidgetState.hovered)) {
                                      return AppColors.primary
                                          .withValues(alpha: 0.04);
                                    }
                                    return null;
                                  }),
                                  onSelectChanged: isProtected || uid.isEmpty
                                      ? null
                                      : (_) => _toggleUserSelection(uid),
                                  cells: [
                                    DataCell(
                                      Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 8),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                if (isSelected) ...[
                                                  const Icon(
                                                    Icons.check_circle_rounded,
                                                    size: 16,
                                                    color: AppColors.error,
                                                  ),
                                                  const SizedBox(width: 6),
                                                ] else if (isProtected) ...[
                                                  const Icon(
                                                    Icons.lock_outline_rounded,
                                                    size: 15,
                                                    color: AppColors.textMuted,
                                                  ),
                                                  const SizedBox(width: 6),
                                                ],
                                                Flexible(
                                                  child: Text(
                                                    fullName == 'Utilisateur'
                                                        ? 'Sans nom'
                                                        : fullName,
                                                    style: TextStyle(
                                                      fontWeight: isSelected
                                                          ? FontWeight.w700
                                                          : FontWeight.w600,
                                                      color: isSelected
                                                          ? AppColors.error
                                                          : AppColors.textDark,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            if (hasInlineLink) ...[
                                              const SizedBox(height: 3),
                                              _buildFamilyLinksCell(u),
                                            ],
                                          ],
                                        ),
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
                                          _chip(
                                            _prettyRoleLabel(role),
                                            _roleBadgeColor(role),
                                          ),
                                          if (isAdmin) _chip('Super Admin', Colors.amber.shade900),
                                          if (isProtected) _chip('Protégé', Colors.amber.shade900),
                                          if (isValidatedTeacher &&
                                              cardCode != null &&
                                              cardCode.isNotEmpty)
                                            _chip(
                                              cardCode,
                                              AppColors.success,
                                            ),
                                        ],
                                      ),
                                    ),
                                    DataCell(
                                      Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 8),
                                        child: _buildFamilyLinksCell(u),
                                      ),
                                    ),
                                    DataCell(
                                      sub == null
                                          ? Text(
                                              (role.toLowerCase() == 'eleve' ||
                                                      role.toLowerCase() == 'curieux')
                                                  ? 'Socrate (Gratuit)'
                                                  : '—',
                                              style: const TextStyle(
                                                color: AppColors.textMuted,
                                              ),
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
        const SizedBox(height: 24),
      ],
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
