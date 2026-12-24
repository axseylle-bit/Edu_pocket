import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';

class AdminPaymentsScreen extends StatefulWidget {
  const AdminPaymentsScreen({super.key});

  @override
  State<AdminPaymentsScreen> createState() => _AdminPaymentsScreenState();
}

class _AdminPaymentsScreenState extends State<AdminPaymentsScreen> {
  final _client = Supabase.instance.client;
  bool _isLoading = true;
  bool _isBusy = false;
  String? _error;
  String _statusFilter = 'en_attente';
  String _searchQuery = '';
  List<Map<String, dynamic>> _payments = [];
  Map<String, Map<String, dynamic>> _usersById = {};

  @override
  void initState() {
    super.initState();
    _loadPayments();
  }

  Future<void> _loadPayments() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final rows = await _client
          .from('paiements_mobile_money')
          .select()
          .order('cree_le', ascending: false)
          .limit(300);

      final payments = List<Map<String, dynamic>>.from(rows as List);
      final userIds = payments
          .map((p) => p['utilisateur_id']?.toString())
          .whereType<String>()
          .where((id) => id.isNotEmpty)
          .toSet()
          .toList();

      final usersMap = <String, Map<String, dynamic>>{};
      if (userIds.isNotEmpty) {
        try {
          final users = await _client
              .from('utilisateurs')
              .select('id, nom, prenom, email, telephone')
              .inFilter('id', userIds);
          for (final raw in (users as List)) {
            final u = Map<String, dynamic>.from(raw);
            final id = u['id']?.toString();
            if (id != null) usersMap[id] = u;
          }
        } catch (_) {
          // Si la politique SELECT admin sur utilisateurs n'est pas encore appliquée,
          // on continue d'afficher les paiements avec l'UUID utilisateur.
        }
      }

      if (!mounted) return;
      setState(() {
        _payments = payments;
        _usersById = usersMap;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Impossible de charger les paiements Mobile Money : $e';
        _isLoading = false;
      });
    }
  }

  List<Map<String, dynamic>> get _filteredPayments {
    final q = _searchQuery.trim().toLowerCase();
    return _payments.where((p) {
      if (_statusFilter != 'all' && (p['statut']?.toString() ?? '') != _statusFilter) {
        return false;
      }
      if (q.isEmpty) return true;
      final user = _usersById[p['utilisateur_id']?.toString() ?? ''];
      final haystack = [
        p['reference_transaction'],
        p['numero_telephone'],
        p['operateur'],
        p['palier_key'],
        p['montant'],
        user?['nom'],
        user?['prenom'],
        user?['email'],
      ].where((v) => v != null).join(' ').toLowerCase();
      return haystack.contains(q);
    }).toList();
  }

  Future<void> _validatePayment(Map<String, dynamic> payment) async {
    final id = payment['id']?.toString();
    if (id == null) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Valider ce paiement Mobile Money ?'),
        content: Text(
          'Référence : ${payment['reference_transaction'] ?? '-'}\n'
          'Opérateur : ${(payment['operateur'] ?? '').toString().toUpperCase()}\n'
          'Numéro : ${payment['numero_telephone'] ?? '-'}\n'
          'Montant : ${payment['montant'] ?? 0} FCFA\n'
          'Formule : ${payment['palier_key'] ?? '-'}\n\n'
          'La formule correspondante sera activée automatiquement pour cet utilisateur.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: AppColors.success),
            child: const Text('Valider et activer'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;
    setState(() => _isBusy = true);
    try {
      final result = await _client.rpc(
        'admin_validate_mobile_money_payment',
        params: {'p_payment_id': id},
      );
      if (!mounted) return;
      final message = result is Map && result['already_validated'] == true
          ? 'Ce paiement était déjà validé.'
          : 'Paiement validé et abonnement/pass activé avec succès.';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: AppColors.success),
      );
      await _loadPayments();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur de validation : $e'), backgroundColor: AppColors.error),
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _rejectPayment(Map<String, dynamic> payment) async {
    final id = payment['id']?.toString();
    if (id == null) return;
    final reasonController = TextEditingController();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Rejeter cette demande ?'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Référence : ${payment['reference_transaction'] ?? '-'}'),
            const SizedBox(height: 12),
            TextField(
              controller: reasonController,
              decoration: const InputDecoration(
                labelText: 'Motif (optionnel)',
                hintText: 'Ex. Transfert non reçu, référence introuvable',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Marquer échoué'),
          ),
        ],
      ),
    );

    final reason = reasonController.text.trim();
    reasonController.dispose();
    if (confirmed != true) return;

    setState(() => _isBusy = true);
    try {
      try {
        await _client.rpc(
          'admin_reject_mobile_money_payment',
          params: {
            'p_payment_id': id,
            'p_reason': reason.isEmpty ? null : reason,
          },
        );
      } catch (_) {
        await _client
            .from('paiements_mobile_money')
            .update({'statut': 'echoue'})
            .eq('id', id);
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Demande marquée comme échouée.')),
      );
      await _loadPayments();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors du rejet : $e'), backgroundColor: AppColors.error),
      );
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  String _userLabel(Map<String, dynamic> payment) {
    final uid = payment['utilisateur_id']?.toString() ?? '';
    final user = _usersById[uid];
    if (user == null) {
      return uid.length > 8 ? '${uid.substring(0, 8)}…' : uid;
    }
    final fullName = '${user['prenom'] ?? ''} ${user['nom'] ?? ''}'.trim();
    final email = user['email']?.toString() ?? '';
    if (fullName.isNotEmpty && email.isNotEmpty) return '$fullName\n$email';
    return fullName.isNotEmpty ? fullName : (email.isNotEmpty ? email : uid);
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
    final pendingCount =
        _payments.where((p) => p['statut']?.toString() == 'en_attente').length;
    final filtered = _filteredPayments;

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
                      'Paiements Mobile Money',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Validez en un clic les transferts Airtel Money & Moov Money pour activer Platon, Aristote, Socrate (inscription), le Pass Bac Blanc ou la Formation Continue (IP).',
                      style: TextStyle(fontSize: 14, color: AppColors.textMuted),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              FilledButton.icon(
                onPressed: _isLoading || _isBusy ? null : _loadPayments,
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
              _buildFilterChip('En attente ($pendingCount)', 'en_attente'),
              _buildFilterChip('Validés', 'valide'),
              _buildFilterChip('Échoués', 'echoue'),
              _buildFilterChip('Tous (${_payments.length})', 'all'),
              SizedBox(
                width: 280,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Rechercher réf., numéro, email…',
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
                            'Aucun paiement dans cette catégorie.',
                            style: TextStyle(color: AppColors.textMuted),
                          ),
                        )
                      : SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: DataTable(
                              dataRowMinHeight: 56,
                              dataRowMaxHeight: 72,
                              columns: const [
                                DataColumn(label: Text('Date')),
                                DataColumn(label: Text('Utilisateur')),
                                DataColumn(label: Text('Opérateur & Numéro')),
                                DataColumn(label: Text('Formule')),
                                DataColumn(label: Text('Montant')),
                                DataColumn(label: Text('Référence')),
                                DataColumn(label: Text('Statut')),
                                DataColumn(label: Text('Actions')),
                              ],
                              rows: filtered.map((p) {
                                final statut = p['statut']?.toString() ?? 'en_attente';
                                final isPending = statut == 'en_attente';
                                final operateur =
                                    (p['operateur']?.toString() ?? '').toUpperCase();
                                return DataRow(
                                  cells: [
                                    DataCell(Text(_formatDate(p['cree_le']))),
                                    DataCell(
                                      SizedBox(
                                        width: 180,
                                        child: Text(
                                          _userLabel(p),
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 2,
                                        ),
                                      ),
                                    ),
                                    DataCell(Text('$operateur · ${p['numero_telephone'] ?? '-'}')),
                                    DataCell(Text(p['palier_key']?.toString() ?? '-')),
                                    DataCell(
                                      Text(
                                        '${p['montant'] ?? 0} FCFA',
                                        style: const TextStyle(fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    DataCell(
                                      SelectableText(
                                        p['reference_transaction']?.toString() ?? '-',
                                      ),
                                    ),
                                    DataCell(_buildStatusBadge(statut)),
                                    DataCell(
                                      isPending
                                          ? Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                FilledButton.icon(
                                                  onPressed: _isBusy
                                                      ? null
                                                      : () => _validatePayment(p),
                                                  icon: const Icon(Icons.check_rounded, size: 16),
                                                  label: const Text('Valider'),
                                                  style: FilledButton.styleFrom(
                                                    backgroundColor: AppColors.success,
                                                    padding: const EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                      vertical: 8,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 8),
                                                OutlinedButton(
                                                  onPressed: _isBusy
                                                      ? null
                                                      : () => _rejectPayment(p),
                                                  style: OutlinedButton.styleFrom(
                                                    foregroundColor: AppColors.error,
                                                    side: const BorderSide(color: AppColors.error),
                                                    padding: const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 8,
                                                    ),
                                                  ),
                                                  child: const Text('Rejeter'),
                                                ),
                                              ],
                                            )
                                          : Text(
                                              p['valide_le'] != null
                                                  ? 'Validé le ${_formatDate(p['valide_le'])}'
                                                  : 'Traité',
                                              style: const TextStyle(
                                                fontSize: 12,
                                                color: AppColors.textMuted,
                                              ),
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
    final selected = _statusFilter == value;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      selectedColor: AppColors.primary,
      labelStyle: TextStyle(
        color: selected ? Colors.white : AppColors.textDark,
        fontWeight: FontWeight.w600,
      ),
      onSelected: (_) => setState(() => _statusFilter = value),
    );
  }

  Widget _buildStatusBadge(String statut) {
    Color color;
    String label;
    switch (statut) {
      case 'valide':
        color = AppColors.success;
        label = 'Validé';
        break;
      case 'echoue':
        color = AppColors.error;
        label = 'Échoué';
        break;
      case 'rembourse':
        color = Colors.blueGrey;
        label = 'Remboursé';
        break;
      default:
        color = Colors.orange.shade800;
        label = 'En attente';
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12),
      ),
    );
  }
}
