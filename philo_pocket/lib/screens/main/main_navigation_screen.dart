import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/edu_navigation_chrome.dart';
import '../dashboard/main_dashboard_screen.dart';
import '../chat/aleckse_chat_screen.dart';
import '../chat/widgets/aleckse_avatar_widget.dart';
import '../cours/cours_screen.dart';
import 'profile_screen.dart';
import 'revisions_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const MainDashboardScreen(),
    const CoursScreen(embeddedInShell: true),
    const AleckseChatScreen(),
    const RevisionsScreen(),
    const ProfileScreen(embeddedInShell: true),
  ];

  @override
  Widget build(BuildContext context) {
    return EduHomePopScope(
      child: Scaffold(
      body: _screens[_currentIndex],
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _currentIndex = 2; // Ouvre ALECKSE
          });
        },
        tooltip: 'Aleckse · Professeure Virtuelle',
        backgroundColor: AppColors.primary,
        elevation: 4,
        child: const AleckseMiniAvatar(
          size: 50,
          borderWidth: 2.2,
          borderColor: AppColors.secondary,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        color: Theme.of(context).scaffoldBackgroundColor,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.home_rounded, 'Accueil', 0),
              _buildNavItem(Icons.menu_book_rounded, 'Cours', 1),
              const SizedBox(
                  width: 48), // Espace pour le bouton central (Flamme)
              _buildNavItem(Icons.psychology_rounded, 'Révisions', 3),
              _buildNavItem(Icons.person_rounded, 'Profil', 4),
            ],
          ),
        ),
      ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _currentIndex == index;
    return InkWell(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isSelected ? AppColors.primary : Colors.grey,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isSelected ? AppColors.primary : Colors.grey,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
