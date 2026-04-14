import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../models/models.dart';
import 'mom_home_screen.dart';
import 'mom_search_screen.dart';
import 'mom_bookings_screen.dart';
import 'mom_chat_screen.dart';
import 'mom_profile_screen.dart';

class MomNav extends StatefulWidget {
  const MomNav({super.key});
  @override
  State<MomNav> createState() => _MomNavState();
}

class _MomNavState extends State<MomNav> {
  int _idx = 0;
  Nurse? _bookNurse;
  List<int> _compareIds = [];

  void _setBookNurse(Nurse n) => setState(() => _bookNurse = n);
  void _setCompareIds(List<int> ids) => setState(() => _compareIds = ids);
  void _goTo(int i) => setState(() => _idx = i);

  @override
  Widget build(BuildContext context) {
    final screens = [
      MomHomeScreen(onNavigate: _goTo, setCompareIds: _setCompareIds),
      MomSearchScreen(
        onNavigate: _goTo,
        setBookNurse: _setBookNurse,
        compareIds: _compareIds,
        setCompareIds: _setCompareIds,
      ),
      MomBookingsScreen(setBookNurse: _setBookNurse),
      const MomChatScreen(),
      const MomProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _idx, children: screens),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          boxShadow: [
            BoxShadow(
              color: AppColors.lavAcc.withOpacity(0.12),
              blurRadius: 20,
              offset: const Offset(0, -4),
            )
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                _NavItem(icon: '🏠', label: 'Trang chủ', active: _idx == 0, onTap: () => _goTo(0)),
                _NavItem(icon: '🔍', label: 'Tìm kiếm',  active: _idx == 1, onTap: () => _goTo(1)),
                _NavItem(icon: '📅', label: 'Đơn hàng',  active: _idx == 2, onTap: () => _goTo(2)),
                _NavItem(icon: '💬', label: 'Chat & AI', active: _idx == 3, onTap: () => _goTo(3)),
                _NavItem(icon: '👤', label: 'Hồ sơ',     active: _idx == 4, onTap: () => _goTo(4)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                gradient: active ? AppColors.grad : null,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(icon, style: const TextStyle(fontSize: 20)),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: GoogleFonts.lora(
                fontSize: 9.5,
                fontWeight: active ? FontWeight.w700 : FontWeight.w400,
                color: active ? AppColors.lavDark : AppColors.textLight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
