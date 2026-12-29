import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/external_link.dart';

const String _edupocketAppUrl = String.fromEnvironment(
  'EDUPOCKET_APP_URL',
  defaultValue: 'https://edupocket-philopocket.onrender.com',
);

class AdminLayout extends StatelessWidget {
  final Widget child;

  const AdminLayout({super.key, required this.child});

  static const List<Map<String, dynamic>> _menuItems = [
    {'icon': Icons.dashboard_rounded, 'label': 'Tableau de Bord', 'route': '/dashboard'},
    {'icon': Icons.payments_rounded, 'label': 'Paiements Mobile Money', 'route': '/payments'},
    {'icon': Icons.assignment_ind_rounded, 'label': 'Demandes d’habilitation', 'route': '/applications'},
    {'icon': Icons.groups_rounded, 'label': 'Contributeurs & DPF', 'route': '/contributors'},
    {'icon': Icons.workspace_premium_rounded, 'label': 'Formation Continue (IP)', 'route': '/ip-training'},
    {'icon': Icons.menu_book_rounded, 'label': 'Cours & Modération', 'route': '/cours'},
    {'icon': Icons.fact_check_rounded, 'label': 'Rapports Supervision IA', 'route': '/supervision-reports'},
    {'icon': Icons.folder_copy_rounded, 'label': 'Documents pédagogiques', 'route': '/documents'},
    {'icon': Icons.people_alt_rounded, 'label': 'Utilisateurs & Formules', 'route': '/users'},
    {'icon': Icons.assignment_turned_in_rounded, 'label': 'Bac Blanc', 'route': '/bac-blanc'},
    {'icon': Icons.forum_rounded, 'label': 'Modération Foyer', 'route': '/foyer'},
    {'icon': Icons.rate_review_rounded, 'label': 'Retours Test Privé', 'route': '/feedback'},
    {'icon': Icons.tune_rounded, 'label': 'Tarifs & Paramètres', 'route': '/settings'},
  ];

  int _selectedIndexForLocation(String location) {
    final idx = _menuItems.indexWhere((item) => item['route'] == location);
    return idx >= 0 ? idx : 0;
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;
    final location = GoRouterState.of(context).matchedLocation;
    final selectedIndex = _selectedIndexForLocation(location);

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: isDesktop
          ? null
          : AppBar(
              backgroundColor: AppColors.sidebar,
              foregroundColor: Colors.white,
              title: Text(
                _menuItems[selectedIndex]['label'] as String,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
              ),
              actions: [
                IconButton(
                  tooltip: 'Ouvrir l’appli EduPocket',
                  icon: const Icon(Icons.open_in_new_rounded),
                  onPressed: () => openExternalUrl(_edupocketAppUrl),
                ),
              ],
            ),
      drawer: isDesktop ? null : _buildDrawer(context, selectedIndex),
      body: Row(
        children: [
          if (isDesktop) _buildSidebar(context, selectedIndex),
          Expanded(
            child: Column(
              children: [
                if (isDesktop) _buildTopBar(selectedIndex),
                Expanded(child: child),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawer(BuildContext context, int selectedIndex) {
    return Drawer(
      backgroundColor: AppColors.sidebar,
      child: _buildSidebarContent(context, selectedIndex),
    );
  }

  Widget _buildSidebar(BuildContext context, int selectedIndex) {
    return Container(
      width: 270,
      color: AppColors.sidebar,
      child: _buildSidebarContent(context, selectedIndex),
    );
  }

  Widget _buildSidebarContent(BuildContext context, int selectedIndex) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.all(28.0),
          child: Column(
            children: [
              const Icon(Icons.school_rounded, color: AppColors.accent, size: 44),
              const SizedBox(height: 12),
              const Text(
                'EduPocket Admin',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.8,
                ),
              ),
              Text(
                'Portail d’administration',
                style: TextStyle(
                  color: Colors.grey.shade400,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        const Divider(color: Colors.white24, height: 1),
        const SizedBox(height: 12),
        Expanded(
          child: ListView.builder(
            itemCount: _menuItems.length,
            itemBuilder: (context, index) {
              final item = _menuItems[index];
              final isSelected = selectedIndex == index;

              return ListTile(
                leading: Icon(
                  item['icon'] as IconData,
                  color: isSelected ? AppColors.accent : Colors.grey.shade400,
                ),
                title: Text(
                  item['label'] as String,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.grey.shade300,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    fontSize: 14,
                  ),
                ),
                selected: isSelected,
                selectedTileColor: AppColors.primary.withValues(alpha: 0.25),
                contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
                onTap: () {
                  final scaffold = Scaffold.maybeOf(context);
                  if (scaffold != null && scaffold.hasDrawer && scaffold.isDrawerOpen) {
                    Navigator.pop(context);
                  }
                  context.go(item['route'] as String);
                },
              );
            },
          ),
        ),
        const Divider(color: Colors.white24, height: 1),
        ListTile(
          leading: const Icon(Icons.open_in_new_rounded, color: AppColors.accent),
          title: const Text(
            'Ouvrir EduPocket',
            style: TextStyle(color: AppColors.accent, fontWeight: FontWeight.bold),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
          onTap: () => openExternalUrl(_edupocketAppUrl),
        ),
        ListTile(
          leading: const Icon(Icons.logout_rounded, color: AppColors.secondary),
          title: const Text('Déconnexion', style: TextStyle(color: AppColors.secondary)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          onTap: () async {
            await Supabase.instance.client.auth.signOut();
            if (context.mounted) {
              context.go('/login');
            }
          },
        ),
      ],
    );
  }

  Widget _buildTopBar(int selectedIndex) {
    final userEmail = Supabase.instance.client.auth.currentUser?.email ?? 'Admin';
    return Container(
      height: 68,
      padding: const EdgeInsets.symmetric(horizontal: 28),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            _menuItems[selectedIndex]['label'] as String,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          Row(
            children: [
              const CircleAvatar(
                backgroundColor: AppColors.secondary,
                child: Icon(Icons.admin_panel_settings_rounded, color: AppColors.primary),
              ),
              const SizedBox(width: 12),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    userEmail,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                      fontSize: 13.5,
                    ),
                  ),
                  const Text(
                    'Super Admin',
                    style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
