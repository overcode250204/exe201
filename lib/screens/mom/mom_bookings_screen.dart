import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../data/mock_data.dart';
import '../../models/models.dart';
import '../../widgets/common_widgets.dart';

class MomBookingsScreen extends StatefulWidget {
  final void Function(Nurse) setBookNurse;

  const MomBookingsScreen({super.key, required this.setBookNurse});

  @override
  State<MomBookingsScreen> createState() => _MomBookingsScreenState();
}

class _MomBookingsScreenState extends State<MomBookingsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabCtrl;
  Booking? _ratingBooking;
  int _ratingVal = 0;
  final Set<String> _ratedIds = {};

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 4, vsync: this);
    _tabCtrl.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    super.dispose();
  }

  List<Booking> get _filtered {
    final tabs = ['upcoming', 'completed', 'cancelled', 'all'];
    final tab = tabs[_tabCtrl.index];
    if (tab == 'all') return MockData.bookings;
    return MockData.bookings.where((b) => b.status == tab).toList();
  }

  void _openRating(Booking b) {
    setState(() { _ratingBooking = b; _ratingVal = 0; });
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setS) => Container(
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 32),
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(width: 40, height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(color: AppColors.lav2, borderRadius: BorderRadius.circular(2))),
            Text('Đánh giá điều dưỡng',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.textDark,
                )),
            const SizedBox(height: 4),
            Text(b.nurseName, style: GoogleFonts.lora(color: AppColors.textLight, fontSize: 13)),
            const SizedBox(height: 20),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              ...List.generate(5, (i) => GestureDetector(
                onTap: () => setS(() => _ratingVal = i + 1),
                child: AnimatedScale(
                  scale: _ratingVal >= i + 1 ? 1.2 : 1.0,
                  duration: const Duration(milliseconds: 150),
                  child: Text('★',
                      style: TextStyle(
                        fontSize: 40,
                        color: _ratingVal >= i + 1 ? AppColors.star : AppColors.lav2,
                      )),
                ),
              )),
            ]),
            const SizedBox(height: 16),
            const TextField(
              maxLines: 3,
              decoration: InputDecoration(hintText: 'Chia sẻ trải nghiệm của bạn...'),
            ),
            const SizedBox(height: 16),
            Row(children: [
              Expanded(child: AppBtn(
                label: 'Huỷ', variant: BtnVariant.outline, full: true,
                onTap: () { setState(() => _ratingBooking = null); Navigator.pop(ctx); },
              )),
              const SizedBox(width: 10),
              Expanded(child: AppBtn(
                label: 'Gửi đánh giá', full: true,
                onTap: _ratingVal == 0 ? null : () {
                  setState(() { _ratedIds.add(b.id); _ratingBooking = null; });
                  Navigator.pop(ctx);
                },
              )),
            ]),
          ]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text('Đơn của tôi'),
        automaticallyImplyLeading: false,
        bottom: TabBar(
          controller: _tabCtrl,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          indicatorColor: AppColors.lavDark,
          labelColor: AppColors.lavDark,
          unselectedLabelColor: AppColors.textLight,
          labelStyle: GoogleFonts.lora(fontSize: 13, fontWeight: FontWeight.w700),
          tabs: const [
            Tab(text: 'Sắp tới'),
            Tab(text: 'Hoàn thành'),
            Tab(text: 'Đã huỷ'),
            Tab(text: 'Tất cả'),
          ],
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _filtered.isEmpty ? 1 : _filtered.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (_, i) {
          if (_filtered.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 48),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Text('📋', style: TextStyle(fontSize: 48)),
                  SizedBox(height: 12),
                  Text('Không có đơn nào'),
                ]),
              ),
            );
          }
          final b = _filtered[i];
          final hasRated = b.rating != null || _ratedIds.contains(b.id);
          return AppCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // Header
              Row(children: [
                GradientAvatar(initials: b.nurseAvatar, size: 48),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(b.nurseName,
                        style: GoogleFonts.playfairDisplay(
                          fontWeight: FontWeight.w800, fontSize: 15, color: AppColors.textDark,
                        )),
                    Text(b.service,
                        style: GoogleFonts.lora(fontSize: 12, color: AppColors.textLight)),
                  ]),
                ),
                StatusBadge(status: b.status),
              ]),
              const SizedBox(height: 12),

              // Info chips
              Wrap(spacing: 8, runSpacing: 8, children: [
                _InfoChip(icon: '📅', text: '${b.date} · ${b.time}'),
                _InfoChip(icon: '📍', text: b.address),
                _InfoChip(icon: '💰', text: formatCurrency(b.price), bold: true),
              ]),

              // Rating
              if (b.status == 'completed' && hasRated) ...[
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.lav1,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(children: [
                    Text(
                      '★' * (b.rating ?? 5),
                      style: const TextStyle(color: AppColors.star, fontSize: 14),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '"${b.review ?? 'Cảm ơn bạn đã đánh giá!'}"',
                        style: GoogleFonts.lora(
                          fontSize: 12, color: AppColors.textMid, fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  ]),
                ),
              ],

              const AppDivider(),

              // Actions
              Wrap(spacing: 8, children: [
                if (b.status == 'upcoming') ...[
                  AppBtn(label: '📞 Liên hệ', variant: BtnVariant.soft, small: true),
                  AppBtn(label: 'Huỷ lịch', variant: BtnVariant.danger, small: true),
                ],
                if (b.status == 'completed' && !hasRated)
                  AppBtn(
                    label: '⭐ Đánh giá ngay',
                    small: true,
                    onTap: () => _openRating(b),
                  ),
                if (b.status == 'completed')
                  AppBtn(label: 'Đặt lại', variant: BtnVariant.soft, small: true),
                if (b.status == 'cancelled')
                  AppBtn(label: 'Tìm điều dưỡng khác', variant: BtnVariant.soft, small: true),
              ]),
            ]),
          );
        },
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final String icon;
  final String text;
  final bool bold;
  const _InfoChip({required this.icon, required this.text, this.bold = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.lav1,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Text('$icon ', style: const TextStyle(fontSize: 12)),
        Text(text, style: GoogleFonts.lora(
          fontSize: 11.5,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
          color: bold ? AppColors.lavDark : AppColors.textDark,
        )),
      ]),
    );
  }
}