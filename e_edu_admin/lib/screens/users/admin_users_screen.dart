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

      if (!mounted) return;
      setState(() {
        _users = users;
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

  bool _isTeacherUser(Map<String, dynamic> u) {
    final role = (u['role']?.toString() ?? '').toLowerCase();
    return u['is_validated_teacher'] == true ||
        role.contains('teacher') ||
        role == 'enseignant' ||
        role == 'professeur';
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
          if (!_isTeacherUser(u)) return false;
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

  Future<void> _confirmAndDeleteUser(Map<String, dynamic> u) async {
    final uid = u['id']?.toString() ?? '';
    if (uid.isEmpty || _isAdminUser(u)) return;

    final fullName = _formatUserName(u);
    final email = u['email']?.toString().trim() ?? '';
    final phone = u['telephone']?.toString().trim() ?? '';
    final role = u['role']?.toString() ?? 'eleve';
    final sub = _activeSubByUser[uid];

    // Étape 1 : Avertissement explicite et vérification de l'identité du compte
    final step1Ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: AppColors.error),
            SizedBox(width: 8),
            Expanded(child: Text('Étape 1/2 · Supprimer ce compte ?')),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Cette action est irréversible. Le compte sera supprimé définitivement et son numéro / e-mail sera immédiatement libéré pour une nouvelle inscription.',
              style: TextStyle(fontSize: 13, height: 1.4),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.backgroundLight,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    fullName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  if (email.isNotEmpty)
                    Text('E-mail : $email', style: const TextStyle(fontSize: 12.5)),
                  if (phone.isNotEmpty)
                    Text('Téléphone : $phone', style: const TextStyle(fontSize: 12.5)),
                  Text('Rôle actuel : $role', style: const TextStyle(fontSize: 12.5)),
                ],
              ),
            ),
            if (sub != null) ...[
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.warning.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'Attention : ce compte dispose d’un abonnement actif (${sub['palier'] ?? 'Actif'} jusqu’au ${_formatDate(sub['date_fin'])}).',
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF7A5600),
                  ),
                ),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Continuer (Étape 2/2)'),
          ),
        ],
      ),
    );

    if (step1Ok != true || !mounted) return;

    // Étape 2 : Double sécurité (case à cocher + saisie exacte de "SUPPRIMER")
    final confirmCtrl = TextEditingController();
    var checked = false;
    var deleting = false;
    String? dialogError;

    final deleted = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          final phraseOk = confirmCtrl.text.trim().toUpperCase() == 'SUPPRIMER';
          final canSubmit = checked && phraseOk && !deleting;
          return AlertDialog(
            title: const Row(
              children: [
                Icon(Icons.shield_outlined, color: AppColors.error),
                SizedBox(width: 8),
                Expanded(child: Text('Étape 2/2 · Double confirmation')),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Vous allez supprimer définitivement : $fullName ($role).',
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                ),
                const SizedBox(height: 12),
                CheckboxListTile(
                  value: checked,
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: const Text(
                    'Je confirme vouloir supprimer ce compte et libérer son numéro / e-mail.',
                    style: TextStyle(fontSize: 12.5),
                  ),
                  onChanged: deleting
                      ? null
                      : (v) => setModalState(() => checked = v == true),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: confirmCtrl,
                  enabled: !deleting,
                  textCapitalization: TextCapitalization.characters,
                  decoration: const InputDecoration(
                    labelText: 'Tapez exactement SUPPRIMER',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                  onChanged: (_) => setModalState(() => dialogError = null),
                ),
                if (dialogError != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    dialogError!,
                    style: const TextStyle(color: AppColors.error, fontSize: 12.5),
                  ),
                ],
              ],
            ),
            actions: [
              TextButton(
                onPressed: deleting ? null : () => Navigator.of(ctx).pop(false),
                child: const Text('Annuler'),
              ),
              FilledButton.icon(
                onPressed: canSubmit
                    ? () async {
                        setModalState(() {
                          deleting = true;
                          dialogError = null;
                        });
                        try {
                          final res = await _client.rpc(
                            'admin_delete_user_account',
                            params: {
                              'p_target_user_id': uid,
                              'p_confirm_phrase': 'SUPPRIMER',
                            },
                          );
                          if (res is Map && res['success'] == true) {
                            if (ctx.mounted) Navigator.of(ctx).pop(true);
                          } else {
                            setModalState(() {
                              deleting = false;
                              dialogError = (res is Map ? res['message']?.toString() : null) ??
                                  'La suppression a été refusée par le serveur.';
                            });
                          }
                        } catch (e) {
                          setModalState(() {
                            deleting = false;
                            dialogError =
                                'Impossible de supprimer ce compte ($e). Vérifiez que la migration SQL 20261222_admin_delete_user_rpc.sql a bien été exécutée dans Supabase.';
                          });
                        }
                      }
                    : null,
                icon: deleting
                    ? const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.delete_forever_rounded),
                label: Text(deleting ? 'Suppression…' : 'Supprimer définitivement'),
                style: FilledButton.styleFrom(backgroundColor: AppColors.error),
              ),
            ],
          );
        },
      ),
    );
    confirmCtrl.dispose();

    if (deleted == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Compte « $fullName » supprimé. Le numéro et l’e-mail sont libérés.',
          ),
          backgroundColor: AppColors.success,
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
    final teacherCount = _users.where(_isTeacherUser).length;
    final parentCount = _parentUsers.length;
    final linkedUsersCount = _users.where(_hasFamilyLink).length;
    final adminCount = _users.where(_isAdminUser).length;
    final showFamilyPanel = !_isLoading &&
        (_roleFilter == 'parent' ||
            _roleFilter == 'familles' ||
            (_totalLinksCount == 0 && parentCount > 0));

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
              _buildFilterChip('Élèves ($studentCount)', 'eleve'),
              _buildFilterChip('Enseignants ($teacherCount)', 'teacher'),
              _buildFilterChip('Parents ($parentCount)', 'parent'),
              _buildFilterChip(
                'Familles liées ($_totalLinksCount${linkedUsersCount > 0 ? ' · $linkedUsersCount profils' : ''})',
                'familles',
              ),
              _buildFilterChip('Admins ($adminCount)', 'admin'),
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
                              dataRowMinHeight: 56,
                              dataRowMaxHeight: double.infinity,
                              columns: const [
                                DataColumn(label: Text('Nom')),
                                DataColumn(label: Text('Email / Téléphone')),
                                DataColumn(label: Text('Rôle & Statut')),
                                DataColumn(label: Text('Liens familiaux')),
                                DataColumn(label: Text('Formule active')),
                                DataColumn(label: Text('Inscription')),
                                DataColumn(label: Text('Actions')),
                              ],
                              rows: filtered.map((u) {
                                final uid = u['id']?.toString() ?? '';
                                final sub = _activeSubByUser[uid];
                                final fullName = _formatUserName(u);
                                final role = u['role']?.toString() ?? 'eleve';
                                final isAdmin = u['is_admin'] == true;
                                final isValidatedTeacher =
                                    u['is_validated_teacher'] == true;
                                final cardCode =
                                    u['partner_card_code']?.toString();
                                final hasInlineLink =
                                    _isParentUser(u) || _hasFamilyLink(u);

                                return DataRow(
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
                                                Text(
                                                  fullName == 'Utilisateur' ? 'Sans nom' : fullName,
                                                  style: const TextStyle(fontWeight: FontWeight.w600),
                                                ),
                                                if (!_isAdminUser(u)) ...[
                                                  const SizedBox(width: 6),
                                                  IconButton(
                                                    tooltip: 'Supprimer ce compte (double sécurité)',
                                                    visualDensity: VisualDensity.compact,
                                                    padding: EdgeInsets.zero,
                                                    constraints: const BoxConstraints(
                                                      minWidth: 32,
                                                      minHeight: 32,
                                                    ),
                                                    icon: const Icon(
                                                      Icons.delete_outline_rounded,
                                                      size: 18,
                                                      color: AppColors.error,
                                                    ),
                                                    onPressed: () => _confirmAndDeleteUser(u),
                                                  ),
                                                ],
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
                                      Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 8),
                                        child: _buildFamilyLinksCell(u),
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
                                    DataCell(
                                      _isAdminUser(u)
                                          ? _chip('Protégé', Colors.amber.shade900)
                                          : IconButton(
                                              tooltip: 'Supprimer ce compte (double sécurité)',
                                              icon: const Icon(
                                                Icons.delete_outline_rounded,
                                                color: AppColors.error,
                                              ),
                                              onPressed: () => _confirmAndDeleteUser(u),
                                            ),
                                    ),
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
