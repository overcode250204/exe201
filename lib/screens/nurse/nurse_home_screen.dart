import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../data/mock_data.dart';
import '../../widgets/common_widgets.dart';

class NurseHomeScreen extends StatelessWidget {
  final void Function(int) onNavigate;
  const NurseHomeScreen({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final today = MockData.nurseSchedule.where((s) => s.status == 'upcoming').take(2).toList();
    final weekly = MockData.earningsWeekly;
    final total = weekly.reduce((a, b) => a + b);

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // Welcome banner
            GradientBanner(
              child: Row(children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('⭐ XIN CHÀO, LAN ANH',
                        style: GoogleFonts.lora(
                          fontSize: 11, color: Colors.white70,
                          fontWeight: FontWeight.w600, letterSpacing: 0.5,
                        )),
                    const SizedBox(height: 8),
                    RichText(
                      text: TextSpan(
                        style: GoogleFonts.playfairDisplay(
                          fontWeight: FontWeight.w900, color: Colors.white,
                        ),
                        children: [
                          const TextSpan(text: 'Hôm nay bạn có\n', style: TextStyle(fontSize: 16)),
                          const TextSpan(text: '2 ca chăm sóc', style: TextStyle(fontSize: 26)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    GestureDetector(
                      onTap: () => onNavigate(1),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white.withOpacity(0.4)),
                        ),
                        child: Text('Xem lịch →',
                            style: GoogleFonts.lora(
                              fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white,
                            )),
                      ),
                    ),
                  ]),
                ),
                const Text('👩‍⚕️', style: TextStyle(fontSize: 64)),
              ]),
            ),
            const SizedBox(height: 20),

            // Stats
            Row(children: const [
              Expanded(child: StatCard(icon: '💰', value: '5.6M', label: 'Tháng này')),
              SizedBox(width: 8),
              Expanded(child: StatCard(icon: '📅', value: '2', label: 'Ca hôm nay')),
              SizedBox(width: 8),
              Expanded(child: StatCard(icon: '⭐', value: '4.97', label: 'Rating')),
              SizedBox(width: 8),
              Expanded(child: StatCard(icon: '✅', value: '312', label: 'Tổng ca')),
            ]),
            const SizedBox(height: 20),

            // Today's schedule
            AppCard(
              child: Column(children: [
                SectionTitle(
                  title: 'Ca hôm nay',
                  actionLabel: 'Xem đầy đủ',
                  onAction: () => onNavigate(1),
                ),
                const SizedBox(height: 14),
                ...today.map((s) => Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.lav1,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(s.clientName,
                              style: GoogleFonts.playfairDisplay(
                                fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.textDark,
                              )),
                          Text('${s.service} · Bé ${s.babyAge}',
                              style: GoogleFonts.lora(fontSize: 12, color: AppColors.textLight)),
                        ]),
                      ),
                      Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                        Text(s.time,
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.lavDark,
                            )),
                        StatusBadge(status: s.status),
                      ]),
                    ]),
                    const SizedBox(height: 8),
                    Text('📍 ${s.address}',
                        style: GoogleFonts.lora(fontSize: 12, color: AppColors.textMid)),
                    if (s.note.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                        decoration: BoxDecoration(
                          color: AppColors.pink1,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text('📝 ${s.note}',
                            style: GoogleFonts.lora(fontSize: 12, color: AppColors.pinkDark)),
                      ),
                    ],
                    const SizedBox(height: 12),
                    AppBtn(label: '✅ Mở AI Checklist', full: true,
                        onTap: () => onNavigate(2)),
                  ]),
                )),
              ]),
            ),
            const SizedBox(height: 16),

            // Mini earnings chart
            AppCard(
              child: Column(children: [
                Row(children: [
                  const Expanded(
                    child: Text('Thu nhập tuần này',
                        style: TextStyle(fontFamily: 'PlayfairDisplay')),
                  ),
                  GradientText(
                    formatCurrency(total),
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 15, fontWeight: FontWeight.w800,
                    ),
                  ),
                ]),
                const SizedBox(height: 14),
                MiniBarChart(
                  data: MockData.earningsWeekly,
                  labels: MockData.weekLabels,
                  height: 70,
                ),
              ]),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
