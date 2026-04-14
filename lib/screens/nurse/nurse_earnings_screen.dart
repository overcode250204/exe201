import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../data/mock_data.dart';
import '../../widgets/common_widgets.dart';

class NurseEarningsScreen extends StatefulWidget {
  const NurseEarningsScreen({super.key});
  @override
  State<NurseEarningsScreen> createState() => _NurseEarningsScreenState();
}

class _NurseEarningsScreenState extends State<NurseEarningsScreen> {
  bool _weekly = true;

  @override
  Widget build(BuildContext context) {
    final data = _weekly ? MockData.earningsWeekly : MockData.earningsMonthly;
    final labels = _weekly ? MockData.weekLabels : MockData.monthLabels;
    final total = data.reduce((a, b) => a + b);
    final avg = total ~/ data.length;
    final max = data.reduce((a, b) => a > b ? a : b);

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(title: const Text('Doanh thu'), automaticallyImplyLeading: false),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // KPI cards
          Row(children: [
            Expanded(child: _KpiCard(
              icon: '💰',
              value: '${(total / 1000000).toStringAsFixed(1)}M',
              suffix: 'đ',
              label: _weekly ? 'Tuần này' : '6 tháng',
              highlight: true,
            )),
            const SizedBox(width: 10),
            Expanded(child: _KpiCard(
              icon: '📈',
              value: '${(avg / 1000).toStringAsFixed(0)}k',
              suffix: 'đ',
              label: 'Trung bình/ngày',
              highlight: false,
            )),
            const SizedBox(width: 10),
            Expanded(child: _KpiCard(
              icon: '🎯',
              value: '${(max / 1000).toStringAsFixed(0)}k',
              suffix: 'đ',
              label: 'Ca tốt nhất',
              highlight: false,
            )),
          ]),
          const SizedBox(height: 16),

          // Chart card
          AppCard(
            child: Column(children: [
              Row(children: [
                Expanded(
                  child: Text('Biểu đồ thu nhập',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textDark,
                      )),
                ),
                // Toggle
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: AppColors.lav1,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(children: [
                    _TabBtn(label: 'Tuần', active: _weekly, onTap: () => setState(() => _weekly = true)),
                    _TabBtn(label: '6 tháng', active: !_weekly, onTap: () => setState(() => _weekly = false)),
                  ]),
                ),
              ]),
              const SizedBox(height: 16),
              MiniBarChart(data: data, labels: labels, height: 120),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.verifiedBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(children: [
                  const Text('📈 ', style: TextStyle(fontSize: 16)),
                  Expanded(
                    child: Text(
                      _weekly
                          ? 'Thứ 6 là ngày bận nhất của bạn tuần này.'
                          : 'Tháng 1/2025 đạt kỷ lục với 5.6M đồng.',
                      style: GoogleFonts.lora(
                        fontSize: 12.5, color: AppColors.verified, fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ]),
              ),
            ]),
          ),
          const SizedBox(height: 16),

          // Recent transactions
          AppCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SectionTitle(title: 'Giao dịch gần đây'),
              const SizedBox(height: 12),
              ...MockData.nurseSchedule.map((s) => Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: AppColors.border)),
                ),
                child: Row(children: [
                  GradientAvatar(initials: s.clientName.split(' ').last.substring(0, 2), size: 38),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(s.clientName,
                          style: GoogleFonts.lora(fontSize: 13.5, fontWeight: FontWeight.w700, color: AppColors.textDark)),
                      Text('${s.service} · ${s.date}',
                          style: GoogleFonts.lora(fontSize: 12, color: AppColors.textLight)),
                    ]),
                  ),
                  Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                    Text(s.status == 'completed' ? '+350.000đ' : '0đ',
                        style: GoogleFonts.lora(
                          fontSize: 14, fontWeight: FontWeight.w800,
                          color: s.status == 'completed' ? AppColors.verified : AppColors.textLight,
                        )),
                    StatusBadge(status: s.status),
                  ]),
                ]),
              )),
            ]),
          ),
          const SizedBox(height: 16),

          // Reviews
          AppCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SectionTitle(title: 'Đánh giá của khách'),
              const SizedBox(height: 4),
              // Rating summary
              Row(children: [
                Column(children: [
                  GradientText('4.97',
                      style: GoogleFonts.playfairDisplay(fontSize: 42, fontWeight: FontWeight.w900)),
                  const StarRating(rating: 4.97, size: 12),
                  Text('${MockData.nurseReviews.length * 31} đánh giá',
                      style: GoogleFonts.lora(fontSize: 11, color: AppColors.textLight)),
                ]),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(children: List.generate(5, (i) {
                    final star = 5 - i;
                    final pct = star == 5 ? 87.0 : star == 4 ? 11.0 : 2.0;
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(children: [
                        Text('$star★', style: GoogleFonts.lora(fontSize: 11, color: AppColors.textLight)),
                        const SizedBox(width: 6),
                        Expanded(child: AppProgressBar(value: pct, height: 6)),
                        const SizedBox(width: 6),
                        Text('${pct.toStringAsFixed(0)}%',
                            style: GoogleFonts.lora(fontSize: 10, color: AppColors.textLight)),
                      ]),
                    );
                  })),
                ),
              ]),
              const AppDivider(),
              ...MockData.nurseReviews.map((r) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    GradientAvatar(initials: r.client.split(' ').last.substring(0, 2), size: 32),
                    const SizedBox(width: 8),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(r.client, style: GoogleFonts.lora(fontWeight: FontWeight.w700, fontSize: 13)),
                      StarRating(rating: r.stars.toDouble(), size: 11),
                    ])),
                    Text(r.date, style: GoogleFonts.lora(fontSize: 11, color: AppColors.textLight)),
                  ]),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.lav1,
                      borderRadius: BorderRadius.circular(10),
                      border: Border(left: BorderSide(color: AppColors.lavAcc, width: 3)),
                    ),
                    child: Text('"${r.text}"',
                        style: GoogleFonts.lora(
                          fontSize: 13, color: AppColors.textDark,
                          fontStyle: FontStyle.italic, height: 1.5,
                        )),
                  ),
                ]),
              )),
            ]),
          ),
        ],
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String icon;
  final String value;
  final String suffix;
  final String label;
  final bool highlight;
  const _KpiCard({required this.icon, required this.value, required this.suffix,
    required this.label, required this.highlight});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: highlight ? AppColors.grad : null,
        color: highlight ? null : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: highlight ? Colors.transparent : AppColors.border),
        boxShadow: highlight ? AppColors.shadowHov : AppColors.shadow,
      ),
      child: Column(children: [
        Text(icon, style: const TextStyle(fontSize: 22)),
        const SizedBox(height: 6),
        RichText(text: TextSpan(
          style: GoogleFonts.playfairDisplay(
            fontSize: 21, fontWeight: FontWeight.w900,
            color: highlight ? Colors.white : AppColors.lavDark,
          ),
          children: [
            TextSpan(text: value),
            TextSpan(text: suffix, style: const TextStyle(fontSize: 12)),
          ],
        )),
        const SizedBox(height: 2),
        Text(label,
            style: GoogleFonts.lora(
              fontSize: 10,
              color: highlight ? Colors.white70 : AppColors.textLight,
            ),
            textAlign: TextAlign.center),
      ]),
    );
  }
}

class _TabBtn extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _TabBtn({required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          gradient: active ? AppColors.grad : null,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(label,
            style: GoogleFonts.lora(
              fontSize: 12, fontWeight: FontWeight.w600,
              color: active ? Colors.white : AppColors.textMid,
            )),
      ),
    );
  }
}
