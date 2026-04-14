import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../data/mock_data.dart';
import '../../models/models.dart';
import '../../widgets/common_widgets.dart';

class NurseScheduleScreen extends StatefulWidget {
  final void Function(int) onNavigate;
  const NurseScheduleScreen({super.key, required this.onNavigate});
  @override
  State<NurseScheduleScreen> createState() => _NurseScheduleScreenState();
}

class _NurseScheduleScreenState extends State<NurseScheduleScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tab;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 3, vsync: this);
    _tab.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  List<NurseSchedule> get _filtered {
    final tabs = ['upcoming', 'completed', 'all'];
    final t = tabs[_tab.index];
    if (t == 'all') return MockData.nurseSchedule;
    return MockData.nurseSchedule.where((s) => s.status == t).toList();
  }

  int get _upcomingCount =>
      MockData.nurseSchedule.where((s) => s.status == "upcoming").length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text('Lịch làm việc'),
        automaticallyImplyLeading: false,
        bottom: TabBar(
          controller: _tab,
          indicatorColor: AppColors.lavDark,
          labelColor: AppColors.lavDark,
          unselectedLabelColor: AppColors.textLight,
          labelStyle: GoogleFonts.lora(fontSize: 13, fontWeight: FontWeight.w700),
          tabs: [
            // FIX: Use computed variable to avoid single-quote-in-string crash
            Tab(text: 'Sắp tới ($_upcomingCount)'),
            const Tab(text: 'Hoàn thành'),
            const Tab(text: 'Tất cả'),
          ],
        ),
      ),
      body: _filtered.isEmpty
          ? Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Text('📅', style: TextStyle(fontSize: 48)),
                const SizedBox(height: 12),
                Text(
                  _tab.index == 0
                      ? 'Không có ca sắp tới'
                      : 'Không có ca nào',
                  style: GoogleFonts.lora(color: AppColors.textLight),
                ),
              ]),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _filtered.length,
              separatorBuilder: (_, __) => const SizedBox(height: 14),
              itemBuilder: (_, i) {
                final s = _filtered[i];
                return _ScheduleCard(
                  schedule: s,
                  onChecklist: () => widget.onNavigate(2),
                );
              },
            ),
    );
  }
}

class _ScheduleCard extends StatelessWidget {
  final NurseSchedule schedule;
  final VoidCallback onChecklist;
  const _ScheduleCard({required this.schedule, required this.onChecklist});

  @override
  Widget build(BuildContext context) {
    final s = schedule;
    return AppCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Header
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                s.clientName,
                style: GoogleFonts.playfairDisplay(
                  fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textDark,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                '${s.service} · Bé ${s.babyAge}',
                style: GoogleFonts.lora(fontSize: 13, color: AppColors.textLight),
              ),
            ]),
          ),
          const SizedBox(width: 8),
          StatusBadge(status: s.status),
        ]),
        const SizedBox(height: 14),

        // Info tiles as column rows (avoids GridView overflow)
        _InfoRow(icon: '📅', label: 'Ngày & Giờ', value: '${s.date} · ${s.time}'),
        const SizedBox(height: 8),
        _InfoRow(icon: '📍', label: 'Địa chỉ', value: s.address),
        const SizedBox(height: 8),
        _InfoRow(icon: '📞', label: 'Liên hệ', value: s.phone),

        // Note
        if (s.note.isNotEmpty) ...[
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.pink1,
              borderRadius: BorderRadius.circular(10),
              border: const Border(left: BorderSide(color: AppColors.pinkDark, width: 3)),
            ),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('📝 ', style: TextStyle(fontSize: 14)),
              Expanded(
                child: Text(
                  s.note,
                  style: GoogleFonts.lora(fontSize: 13, color: AppColors.pinkDark),
                ),
              ),
            ]),
          ),
        ],
        const AppDivider(),

        // Actions
        if (s.status == 'upcoming')
          Wrap(spacing: 8, runSpacing: 8, children: [
            AppBtn(
              label: '✅ AI Checklist',
              small: true,
              onTap: onChecklist,
            ),
            AppBtn(
              label: '🗺 Đường đi',
              variant: BtnVariant.soft,
              small: true,
            ),
            AppBtn(
              label: '📞 Gọi',
              variant: BtnVariant.soft,
              small: true,
            ),
            AppBtn(
              label: 'Huỷ ca',
              variant: BtnVariant.danger,
              small: true,
            ),
          ])
        else if (s.status == 'completed')
          AppBtn(
            label: '📊 Xem báo cáo ca',
            variant: BtnVariant.soft,
            small: true,
            full: true,
          ),
      ]),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String icon;
  final String label;
  final String value;
  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Container(
        width: 36, height: 36,
        decoration: BoxDecoration(
          color: AppColors.lav1,
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: Text(icon, style: const TextStyle(fontSize: 16)),
      ),
      const SizedBox(width: 10),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: GoogleFonts.lora(fontSize: 10.5, color: AppColors.textLight)),
        Text(
          value,
          style: GoogleFonts.lora(
            fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textDark,
          ),
        ),
      ]),
    ]);
  }
}
