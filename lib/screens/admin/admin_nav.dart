import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../data/mock_data.dart';
import '../../widgets/common_widgets.dart';
import '../../screens/role_select_screen.dart';

class AdminNav extends StatefulWidget {
  const AdminNav({super.key});
  @override
  State<AdminNav> createState() => _AdminNavState();
}

class _AdminNavState extends State<AdminNav> {
  int _idx = 0;

  final _tabs = const [
    ['📊', 'Dashboard'],
    ['👩‍⚕️', 'Điều dưỡng'],
    ['📅', 'Lịch hẹn'],
    ['💰', 'Doanh thu'],
    ['⚙️', 'Cài đặt'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _idx,
        children: [
          _AdminDashboard(onNavigate: (i) => setState(() => _idx = i)),
          const _AdminNurses(),
          const _AdminBookings(),
          const _AdminRevenue(),
          _AdminSettings(onLogout: () => Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const RoleSelectScreen()),
          )),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.dark,
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 16, offset: const Offset(0, -4))],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: List.generate(_tabs.length, (i) => Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _idx = i),
                  behavior: HitTestBehavior.opaque,
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        gradient: _idx == i ? AppColors.grad : null,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(_tabs[i][0], style: const TextStyle(fontSize: 20)),
                    ),
                    const SizedBox(height: 2),
                    Text(_tabs[i][1],
                        style: GoogleFonts.lora(
                          fontSize: 9.5,
                          fontWeight: _idx == i ? FontWeight.w700 : FontWeight.w400,
                          color: _idx == i ? AppColors.lavAcc : Colors.white38,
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

// ── ADMIN DASHBOARD ───────────────────────────────────────────
class _AdminDashboard extends StatelessWidget {
  final void Function(int) onNavigate;
  const _AdminDashboard({required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('HAPPABI ADMIN',
                          style: GoogleFonts.lora(fontSize: 11, color: Colors.white38, letterSpacing: 1)),
                      Text('Dashboard',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 28, fontWeight: FontWeight.w900, color: Colors.white,
                          )),
                    ]),
                  ),
                  const GradientAvatar(initials: 'AD', size: 44),
                ]),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // KPI grid
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.4,
                      children: const [
                        _DarkKpiCard(icon: '💰', value: '1.85B đ', label: 'Doanh thu T1', delta: '+23%'),
                        _DarkKpiCard(icon: '📋', value: '512', label: 'Lịch hẹn tháng', delta: '+18%'),
                        _DarkKpiCard(icon: '👩‍⚕️', value: '158', label: 'Điều dưỡng', delta: '+12'),
                        _DarkKpiCard(icon: '👥', value: '2.847', label: 'Người dùng', delta: '+7%'),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Revenue mini chart
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.dark2,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white12),
                      ),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(children: [
                          Expanded(
                            child: Text('Xu hướng doanh thu',
                                style: GoogleFonts.playfairDisplay(
                                  fontSize: 16, fontWeight: FontWeight.w800, color: Colors.white,
                                )),
                          ),
                          Text('T8–T1/25',
                              style: GoogleFonts.lora(fontSize: 11, color: Colors.white38)),
                        ]),
                        const SizedBox(height: 16),
                        MiniBarChart(
                          data: MockData.monthlyRevenue.map((v) => (v ~/ 1000000)).toList(),
                          labels: MockData.monthlyLabels,
                          height: 80,
                        ),
                      ]),
                    ),
                    const SizedBox(height: 20),

                    // Alerts
                    Text('🔔 Thông báo hệ thống',
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 16, fontWeight: FontWeight.w800, color: Colors.white,
                        )),
                    const SizedBox(height: 12),
                    ...[
                      ['⏳', 'Chờ xét duyệt', '12 điều dưỡng mới đợi duyệt hồ sơ', AppColors.star, 1],
                      ['⚠️', 'Tỷ lệ huỷ cao', '3 điều dưỡng có tỷ lệ huỷ >10%', AppColors.pinkDark, 2],
                      ['📢', 'Thứ 6 cao điểm', 'Dự kiến 85 ca ngày mai — cần thêm ĐD', AppColors.lavAcc, 0],
                    ].map((a) => GestureDetector(
                      onTap: () => onNavigate(a[4] as int),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.dark2,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: (a[3] as Color).withOpacity(0.4)),
                        ),
                        child: Row(children: [
                          Container(
                            width: 40, height: 40,
                            decoration: BoxDecoration(
                              color: (a[3] as Color).withOpacity(0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            alignment: Alignment.center,
                            child: Text(a[0] as String, style: const TextStyle(fontSize: 18)),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(a[1] as String,
                                  style: GoogleFonts.lora(
                                    fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white,
                                  )),
                              Text(a[2] as String,
                                  style: GoogleFonts.lora(fontSize: 12, color: Colors.white54)),
                            ]),
                          ),
                          const Icon(Icons.chevron_right, color: Colors.white24, size: 18),
                        ]),
                      ),
                    )),
                    const SizedBox(height: 10),

                    // Recent bookings
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.dark2,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white12),
                      ),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(children: [
                          Expanded(
                            child: Text('Lịch hẹn gần nhất',
                                style: GoogleFonts.playfairDisplay(
                                  fontSize: 15, fontWeight: FontWeight.w800, color: Colors.white,
                                )),
                          ),
                          GestureDetector(
                            onTap: () => onNavigate(2),
                            child: Text('Xem tất cả →',
                                style: GoogleFonts.lora(
                                  fontSize: 12, color: AppColors.lavAcc, fontWeight: FontWeight.w700,
                                )),
                          ),
                        ]),
                        const SizedBox(height: 12),
                        ...MockData.adminBookings.take(4).map((b) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Row(children: [
                            GradientAvatar(initials: b.nurseAvatar, size: 34),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Text(b.momName,
                                    style: GoogleFonts.lora(
                                      fontSize: 12.5, fontWeight: FontWeight.w700, color: Colors.white,
                                    )),
                                Text('${b.service} · ${b.date}',
                                    style: GoogleFonts.lora(fontSize: 11, color: Colors.white38)),
                              ]),
                            ),
                            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                              StatusBadge(status: b.status),
                              const SizedBox(height: 3),
                              Text(formatCurrency(b.price),
                                  style: GoogleFonts.lora(
                                    fontSize: 11.5, fontWeight: FontWeight.w700,
                                    color: AppColors.lavAcc,
                                  )),
                            ]),
                          ]),
                        )),
                      ]),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DarkKpiCard extends StatelessWidget {
  final String icon;
  final String value;
  final String label;
  final String delta;
  const _DarkKpiCard({required this.icon, required this.value, required this.label, required this.delta});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.dark2,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Text(icon, style: const TextStyle(fontSize: 20)),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.verifiedBg.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(delta,
                style: GoogleFonts.lora(
                  fontSize: 10, color: AppColors.online, fontWeight: FontWeight.w700,
                )),
          ),
        ]),
        const SizedBox(height: 8),
        GradientText(value,
            style: GoogleFonts.playfairDisplay(fontSize: 22, fontWeight: FontWeight.w900)),
        Text(label, style: GoogleFonts.lora(fontSize: 11, color: Colors.white38)),
      ]),
    );
  }
}

// ── ADMIN NURSES (simplified) ────────────────────────────────
class _AdminNurses extends StatefulWidget {
  const _AdminNurses();
  @override
  State<_AdminNurses> createState() => _AdminNursesState();
}
class _AdminNursesState extends State<_AdminNurses> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final list = MockData.nurses.where((n) =>
        _q.isEmpty || n.name.toLowerCase().contains(_q.toLowerCase())).toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(title: const Text('Quản lý điều dưỡng')),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            onChanged: (v) => setState(() => _q = v),
            decoration: const InputDecoration(
              hintText: 'Tìm điều dưỡng...',
              prefixIcon: Icon(Icons.search, color: AppColors.textLight),
            ),
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            itemCount: list.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (_, i) {
              final n = list[i];
              return AppCard(
                child: Row(children: [
                  GradientAvatar(initials: n.avatar, size: 46),
                  const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(n.name, style: GoogleFonts.lora(fontWeight: FontWeight.w700, fontSize: 14, color: AppColors.textDark)),
                    Text('${n.title} · ${n.exp} năm', style: GoogleFonts.lora(fontSize: 12, color: AppColors.textLight)),
                    Row(children: [
                      StarRating(rating: n.rating, size: 11),
                      const SizedBox(width: 8),
                      AppTag(label: n.verified ? '✓ Xác thực' : '⏳ Chờ', variant: n.verified ? TagVariant.green : TagVariant.orange, small: true),
                    ]),
                  ])),
                  Column(children: [
                    AppBtn(label: n.verified ? 'Chi tiết' : 'Duyệt', small: true,
                        variant: n.verified ? BtnVariant.soft : BtnVariant.grad),
                  ]),
                ]),
              );
            },
          ),
        ),
      ]),
    );
  }
}

// ── ADMIN BOOKINGS (simplified) ──────────────────────────────
class _AdminBookings extends StatefulWidget {
  const _AdminBookings();
  @override
  State<_AdminBookings> createState() => _AdminBookingsState();
}
class _AdminBookingsState extends State<_AdminBookings> {
  String _filter = 'all';
  @override
  Widget build(BuildContext context) {
    final list = _filter == 'all'
        ? MockData.adminBookings
        : MockData.adminBookings.where((b) => b.status == _filter).toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(title: const Text('Quản lý lịch hẹn')),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final f in [['all','Tất cả'],['upcoming','Sắp tới'],['completed','Hoàn thành'],['cancelled','Đã huỷ']])
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: GestureDetector(
                      onTap: () => setState(() => _filter = f[0]),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          gradient: _filter == f[0] ? AppColors.grad : null,
                          color: _filter == f[0] ? null : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: _filter == f[0] ? Colors.transparent : AppColors.lav2),
                        ),
                        child: Text(f[1], style: GoogleFonts.lora(fontSize: 12, fontWeight: FontWeight.w600,
                            color: _filter == f[0] ? Colors.white : AppColors.textMid)),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            itemCount: list.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (_, i) {
              final b = list[i];
              return AppCard(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    GradientAvatar(initials: b.nurseAvatar, size: 40),
                    const SizedBox(width: 10),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(b.momName, style: GoogleFonts.lora(fontWeight: FontWeight.w700, color: AppColors.textDark)),
                      Text('${b.nurseName.split(' ').last} · ${b.service}', style: GoogleFonts.lora(fontSize: 12, color: AppColors.textLight)),
                    ])),
                    StatusBadge(status: b.status),
                  ]),
                  const SizedBox(height: 10),
                  Wrap(spacing: 8, children: [
                    AppTag(label: '📅 ${b.date} · ${b.time}', small: true),
                    AppTag(label: '📍 ${b.district}', variant: TagVariant.purple, small: true),
                    AppTag(label: formatCurrency(b.price), variant: TagVariant.grad, small: true),
                  ]),
                ]),
              );
            },
          ),
        ),
      ]),
    );
  }
}

// ── ADMIN REVENUE (simplified) ───────────────────────────────
class _AdminRevenue extends StatelessWidget {
  const _AdminRevenue();

  @override
  Widget build(BuildContext context) {
    final total = MockData.monthlyRevenue.reduce((a, b) => a + b);
    final fee = (total * 0.15).toInt();

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(title: const Text('Báo cáo doanh thu')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(children: [
            Expanded(child: StatCard(icon: '💎', value: '${(total / 1000000000).toStringAsFixed(1)}B', label: 'Tổng GMV')),
            const SizedBox(width: 10),
            Expanded(child: StatCard(icon: '🏦', value: '${(fee / 1000000000).toStringAsFixed(2)}B', label: 'Phí HB (15%)')),
            const SizedBox(width: 10),
            Expanded(child: StatCard(icon: '📋', value: '5.234', label: 'Giao dịch')),
          ]),
          const SizedBox(height: 16),
          AppCard(
            child: Column(children: [
              SectionTitle(title: 'Doanh thu 6 tháng'),
              const SizedBox(height: 16),
              MiniBarChart(
                data: MockData.monthlyRevenue.map((v) => v ~/ 1000000).toList(),
                labels: MockData.monthlyLabels,
                height: 120,
              ),
            ]),
          ),
          const SizedBox(height: 14),
          AppCard(
            child: Column(children: [
              SectionTitle(title: 'Phân bổ theo dịch vụ'),
              const SizedBox(height: 14),
              ...[
                ['Chăm sóc sau sinh', 42.0, AppColors.lavAcc],
                ['Chăm sóc sơ sinh', 28.0, AppColors.pinkAcc],
                ['Hỗ trợ cho con bú', 18.0, AppColors.lav3],
                ['Phục hồi toàn diện', 12.0, AppColors.pink2],
              ].map((s) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Column(children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text(s[0] as String, style: GoogleFonts.lora(fontSize: 13, color: AppColors.textMid)),
                    Text('${s[1]}%',
                        style: GoogleFonts.lora(fontSize: 13, fontWeight: FontWeight.w800,
                            color: s[2] as Color)),
                  ]),
                  const SizedBox(height: 5),
                  AppProgressBar(
                    value: s[1] as double,
                    gradient: LinearGradient(colors: [(s[2] as Color).withOpacity(0.5), s[2] as Color]),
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

// ── ADMIN SETTINGS (simplified) ──────────────────────────────
class _AdminSettings extends StatefulWidget {
  final VoidCallback onLogout;
  const _AdminSettings({required this.onLogout});
  @override
  State<_AdminSettings> createState() => _AdminSettingsState();
}
class _AdminSettingsState extends State<_AdminSettings> {
  bool _ai = true;
  bool _autoApprove = false;
  bool _maintenance = false;
  bool _emailNotif = true;
  bool _smsNotif = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(title: const Text('Cài đặt hệ thống')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AppCard(child: Column(children: [
            SectionTitle(title: '🤖 Cài đặt AI'),
            const AppDivider(),
            _Toggle(label: 'AI Matching tự động', desc: 'Gợi ý ĐD bằng ML model', value: _ai, onChange: (v) => setState(() => _ai = v)),
            _Toggle(label: 'Tự động duyệt hồ sơ', desc: 'Duyệt khi đủ điều kiện', value: _autoApprove, onChange: (v) => setState(() => _autoApprove = v)),
          ])),
          const SizedBox(height: 14),
          AppCard(child: Column(children: [
            SectionTitle(title: '🔔 Thông báo'),
            const AppDivider(),
            _Toggle(label: 'Email thông báo', desc: 'Gửi email cho user', value: _emailNotif, onChange: (v) => setState(() => _emailNotif = v)),
            _Toggle(label: 'SMS nhắc nhở', desc: 'SMS trước ca 2 tiếng', value: _smsNotif, onChange: (v) => setState(() => _smsNotif = v)),
            _Toggle(label: 'Chế độ bảo trì', desc: 'Tắt app với người dùng', value: _maintenance, onChange: (v) => setState(() => _maintenance = v)),
          ])),
          const SizedBox(height: 20),
          AppBtn(
            label: '🔄 Đổi vai trò / Đăng xuất',
            variant: BtnVariant.danger,
            full: true,
            onTap: widget.onLogout,
          ),
          const SizedBox(height: 10),
          Center(
            child: Text('Happabi Admin · v1.0.0',
                style: GoogleFonts.lora(fontSize: 11, color: AppColors.textLight)),
          ),
        ],
      ),
    );
  }
}

class _Toggle extends StatelessWidget {
  final String label;
  final String desc;
  final bool value;
  final ValueChanged<bool> onChange;
  const _Toggle({required this.label, required this.desc, required this.value, required this.onChange});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: GoogleFonts.lora(fontWeight: FontWeight.w600, fontSize: 14, color: AppColors.textDark)),
          Text(desc, style: GoogleFonts.lora(fontSize: 12, color: AppColors.textLight)),
        ])),
        GestureDetector(
          onTap: () => onChange(!value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: 50, height: 28,
            decoration: BoxDecoration(
              gradient: value ? AppColors.grad : null,
              color: value ? null : const Color(0xFFE2E8F0),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Stack(children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 250),
                left: value ? 24 : 3, top: 4,
                child: Container(
                  width: 20, height: 20,
                  decoration: const BoxDecoration(
                    color: Colors.white, shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)],
                  ),
                ),
              ),
            ]),
          ),
        ),
      ]),
    );
  }
}
