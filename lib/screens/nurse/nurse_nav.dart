import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import 'nurse_home_screen.dart';
import 'nurse_schedule_screen.dart';
import 'nurse_checklist_screen.dart';
import 'nurse_earnings_screen.dart';
import 'nurse_profile_screen.dart';

class NurseNav extends StatefulWidget {
  const NurseNav({super.key});
  @override
  State<NurseNav> createState() => _NurseNavState();
}

class _NurseNavState extends State<NurseNav> {
  int _idx = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      NurseHomeScreen(onNavigate: (i) => setState(() => _idx = i)),
      NurseScheduleScreen(onNavigate: (i) => setState(() => _idx = i)),
      const NurseChecklistScreen(),
      const NurseEarningsScreen(),
      const NurseProfileScreen(),
    ];

    const items = [
      ['🏠', 'Tổng quan'],
      ['📅', 'Lịch làm việc'],
      ['✅', 'Checklist'],
      ['💰', 'Doanh thu'],
      ['👤', 'Hồ sơ'],
    ];

    return Scaffold(
      body: IndexedStack(index: _idx, children: screens),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          boxShadow: [BoxShadow(
            color: AppColors.lavAcc.withOpacity(0.12),
            blurRadius: 20, offset: const Offset(0, -4),
          )],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: List.generate(5, (i) => Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _idx = i),
                  behavior: HitTestBehavior.opaque,
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                        gradient: _idx == i ? AppColors.grad : null,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(items[i][0], style: const TextStyle(fontSize: 20)),
                    ),
                    const SizedBox(height: 2),
                    Text(items[i][1],
                        style: GoogleFonts.lora(
                          fontSize: 9.5,
                          fontWeight: _idx == i ? FontWeight.w700 : FontWeight.w400,
                          color: _idx == i ? AppColors.lavDark : AppColors.textLight,
                        )),
                  ]),
                ),
              )),
            ),
          ),
        ),
      ),
    );
  }
}
