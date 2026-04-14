import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../data/mock_data.dart';
import '../../models/models.dart';
import '../../widgets/common_widgets.dart';

class MomHomeScreen extends StatelessWidget {
  final void Function(int) onNavigate;
  final void Function(List<int>) setCompareIds;

  const MomHomeScreen({
    super.key,
    required this.onNavigate,
    required this.setCompareIds,
  });

  @override
  Widget build(BuildContext context) {
    final upcoming = MockData.bookings.where((b) => b.status == 'upcoming').toList();
    final suggested = MockData.nurses.where((n) => n.available).take(3).toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ── App Bar ──────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Xin chào, Ngọc Hà 🌸',
                              style: GoogleFonts.lora(
                                fontSize: 13.5,
                                color: AppColors.textLight,
                              )),
                          Text('Trang chủ',
                              style: GoogleFonts.playfairDisplay(
                                fontSize: 26,
                                fontWeight: FontWeight.w900,
                                color: AppColors.textDark,
                              )),
                        ],
                      ),
                    ),
                    // Notification bell
                    Stack(
                      children: [
                        Container(
                          width: 44, height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: AppColors.border),
                          ),
                          alignment: Alignment.center,
                          child: const Text('🔔', style: TextStyle(fontSize: 20)),
                        ),
                        Positioned(
                          top: 8, right: 8,
                          child: Container(
                            width: 8, height: 8,
                            decoration: const BoxDecoration(
                              color: AppColors.pinkDark,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 10),
                    const GradientAvatar(initials: 'NH', size: 44),
                  ],
                ),
              ),
            ),

            SliverToBoxAdapter(child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Hero Banner ───────────────────────────
                  GradientBanner(
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text('✨ AI GỢI Ý HÔM NAY',
                                    style: GoogleFonts.lora(
                                      fontSize: 10, color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.5,
                                    )),
                              ),
                              const SizedBox(height: 10),
                              Text('3 điều dưỡng\nphù hợp nhất\ngần bạn',
                                  style: GoogleFonts.playfairDisplay(
                                    fontSize: 20, fontWeight: FontWeight.w900,
                                    color: Colors.white, height: 1.3,
                                  )),
                              const SizedBox(height: 14),
                              GestureDetector(
                                onTap: () => onNavigate(1),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: Colors.white.withOpacity(0.4)),
                                  ),
                                  child: Text('Tìm điều dưỡng →',
                                      style: GoogleFonts.lora(
                                        fontSize: 13, fontWeight: FontWeight.w700,
                                        color: Colors.white,
                                      )),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Text('🤖', style: TextStyle(fontSize: 64)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ── Stats Row ─────────────────────────────
                  Row(children: const [
                    Expanded(child: StatCard(icon: '📅', value: '2', label: 'Lịch tới')),
                    SizedBox(width: 8),
                    Expanded(child: StatCard(icon: '✅', value: '4', label: 'Đã xong')),
                    SizedBox(width: 8),
                    Expanded(child: StatCard(icon: '⭐', value: '4.95', label: 'Rating')),
                    SizedBox(width: 8),
                    Expanded(child: StatCard(icon: '💜', value: '3', label: 'Đặt lịch')),
                  ]),
                  const SizedBox(height: 20),

                  // ── Upcoming Bookings ─────────────────────
                  AppCard(
                    child: Column(
                      children: [
                        SectionTitle(
                          title: 'Lịch hẹn sắp tới',
                          actionLabel: 'Xem tất cả',
                          onAction: () => onNavigate(2),
                        ),
                        const SizedBox(height: 14),
                        if (upcoming.isEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            child: Text('Chưa có lịch hẹn nào sắp tới',
                                style: GoogleFonts.lora(color: AppColors.textLight)),
                          )
                        else
                          ...upcoming.map((b) => _UpcomingItem(booking: b)),
                        const SizedBox(height: 12),
                        AppBtn(
                          label: '+ Đặt lịch mới',
                          full: true,
                          onTap: () => onNavigate(1),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ── AI Suggestions ────────────────────────
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionTitle(
                          title: 'AI gợi ý cho bạn',
                          actionLabel: 'Xem tất cả',
                          onAction: () => onNavigate(1),
                        ),
                        const SizedBox(height: 4),
                        Text('Dựa trên vị trí & nhu cầu của bạn',
                            style: GoogleFonts.lora(
                              fontSize: 12, color: AppColors.textLight,
                            )),
                        const SizedBox(height: 14),
                        ...suggested.map((n) => _SuggestedNurseRow(
                          nurse: n,
                          onBook: () => onNavigate(1),
                        )),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}

class _UpcomingItem extends StatelessWidget {
  final Booking booking;
  const _UpcomingItem({required this.booking});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          GradientAvatar(initials: booking.nurseAvatar, size: 44),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(booking.nurseName,
                    style: GoogleFonts.lora(
                      fontWeight: FontWeight.w700, fontSize: 14,
                      color: AppColors.textDark,
                    )),
                Text(booking.service,
                    style: GoogleFonts.lora(fontSize: 12, color: AppColors.textLight)),
                Text('📅 ${booking.date} · ${booking.time}',
                    style: GoogleFonts.lora(fontSize: 12, color: AppColors.textLight)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              StatusBadge(status: booking.status),
              const SizedBox(height: 4),
              Text(formatCurrency(booking.price),
                  style: GoogleFonts.lora(
                    fontSize: 13, fontWeight: FontWeight.w700,
                    color: AppColors.lavDark,
                  )),
            ],
          ),
        ],
      ),
    );
  }
}

class _SuggestedNurseRow extends StatelessWidget {
  final Nurse nurse;
  final VoidCallback onBook;
  const _SuggestedNurseRow({required this.nurse, required this.onBook});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          GradientAvatar(initials: nurse.avatar, size: 38),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(nurse.name,
                    style: GoogleFonts.lora(
                      fontWeight: FontWeight.w700, fontSize: 13,
                      color: AppColors.textDark,
                    ),
                    overflow: TextOverflow.ellipsis),
                StarRating(rating: nurse.rating, size: 11),
                Text('📍 ${nurse.distance}km',
                    style: GoogleFonts.lora(fontSize: 11, color: AppColors.textLight)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('${(nurse.price / 1000).toStringAsFixed(0)}k',
                  style: GoogleFonts.playfairDisplay(
                    fontWeight: FontWeight.w800,
                    color: AppColors.lavDark, fontSize: 13,
                  )),
              const SizedBox(height: 4),
              AppBtn(label: 'Đặt', small: true, onTap: onBook),
            ],
          ),
        ],
      ),
    );
  }
}
