import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../data/mock_data.dart';
import '../../widgets/common_widgets.dart';

class NurseProfileScreen extends StatefulWidget {
  const NurseProfileScreen({super.key});
  @override
  State<NurseProfileScreen> createState() => _NurseProfileScreenState();
}

class _NurseProfileScreenState extends State<NurseProfileScreen> {
  bool _editing = false;
  String _name = 'Nguyễn Thị Lan Anh';
  String _title = 'Điều dưỡng trưởng';
  String _phone = '0901 234 567';
  String _email = 'lanAnh.nurse@gmail.com';
  String _location = 'Quận 7, TP.HCM';
  String _bio =
      '8 năm kinh nghiệm tại BV Từ Dũ, chuyên sâu phục hồi sau sinh và hỗ trợ cho con bú. Luôn tận tâm và chu đáo với từng gia đình.';

  final nurse = MockData.nurses.first;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: NestedScrollView(
        headerSliverBuilder: (_, __) => [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(gradient: AppColors.grad),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(alignment: Alignment.bottomRight, children: [
                        const GradientAvatar(initials: 'LA', size: 88),
                        Container(
                          width: 28, height: 28,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
                          ),
                          alignment: Alignment.center,
                          child: const Text('✏️', style: TextStyle(fontSize: 13)),
                        ),
                      ]),
                      const SizedBox(height: 10),
                      Text(_name,
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 20, fontWeight: FontWeight.w900, color: Colors.white,
                          )),
                      const SizedBox(height: 4),
                      Text(_title,
                          style: GoogleFonts.lora(fontSize: 13, color: Colors.white70)),
                      const SizedBox(height: 8),
                      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                        const AppTag(label: '✓ Đã xác thực', variant: TagVariant.green),
                        const SizedBox(width: 8),
                        const AppTag(label: '🟢 Đang hoạt động', variant: TagVariant.purple),
                      ]),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Stats row
            Row(children: [
              Expanded(child: _StatTile(value: '${nurse.exp}', label: 'Năm KN', icon: '⏳')),
              const SizedBox(width: 8),
              Expanded(child: _StatTile(value: '${nurse.rating}', label: 'Rating', icon: '⭐')),
              const SizedBox(width: 8),
              Expanded(child: _StatTile(value: '${nurse.completedCases}', label: 'Tổng ca', icon: '✅')),
              const SizedBox(width: 8),
              Expanded(child: _StatTile(value: '${nurse.reviews}', label: 'Đánh giá', icon: '💬')),
            ]),
            const SizedBox(height: 16),

            // Skills
            AppCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Kỹ năng chuyên môn',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textDark,
                    )),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8, runSpacing: 8,
                  children: nurse.skills
                      .map((s) => AppTag(label: s, variant: TagVariant.purple))
                      .toList(),
                ),
              ]),
            ),
            const SizedBox(height: 14),

            // Personal info
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Expanded(
                      child: Text('Thông tin cá nhân',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textDark,
                          )),
                    ),
                    AppBtn(
                      label: _editing ? '💾 Lưu' : '✏️ Chỉnh sửa',
                      variant: _editing ? BtnVariant.grad : BtnVariant.soft,
                      small: true,
                      onTap: () => setState(() => _editing = !_editing),
                    ),
                  ]),
                  const SizedBox(height: 16),
                  ...[
                    ['Họ tên', _name],
                    ['Chức danh', _title],
                    ['Điện thoại', _phone],
                    ['Email', _email],
                    ['Khu vực', _location],
                  ].map((f) => _InfoRow(
                        label: f[0],
                        value: f[1],
                        editing: _editing,
                        onChanged: (v) => setState(() {
                          if (f[0] == 'Họ tên') _name = v;
                          else if (f[0] == 'Chức danh') _title = v;
                          else if (f[0] == 'Điện thoại') _phone = v;
                          else if (f[0] == 'Email') _email = v;
                          else _location = v;
                        }),
                      )),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Bio
            AppCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Giới thiệu bản thân',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textDark,
                    )),
                const SizedBox(height: 12),
                if (_editing)
                  TextField(
                    maxLines: 4,
                    controller: TextEditingController(text: _bio),
                    onChanged: (v) => _bio = v,
                    decoration: const InputDecoration(hintText: 'Viết giới thiệu ngắn về bạn...'),
                  )
                else
                  Text(_bio,
                      style: GoogleFonts.lora(
                        fontSize: 13.5, color: AppColors.textMid, height: 1.75,
                      )),
              ]),
            ),
            const SizedBox(height: 14),

            // Certificates
            AppCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(
                    child: Text('Chứng chỉ & Bằng cấp',
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textDark,
                        )),
                  ),
                  AppBtn(label: '+ Thêm', variant: BtnVariant.soft, small: true),
                ]),
                const SizedBox(height: 14),
                ...[
                  ['📜 Chứng chỉ điều dưỡng', 'BV Từ Dũ · 2016', true],
                  ['🎓 Cử nhân Điều dưỡng', 'ĐH Y Dược TP.HCM · 2015', true],
                  ['🏆 Chứng chỉ sơ sinh', 'WHO · 2019', true],
                  ['🌟 Khóa tư vấn hậu sản', 'Happabi Academy · 2024', false],
                ].map((cert) => Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: const BoxDecoration(
                    border: Border(bottom: BorderSide(color: AppColors.border)),
                  ),
                  child: Row(children: [
                    Text(cert[0] as String,
                        style: GoogleFonts.lora(
                          fontSize: 13.5, fontWeight: FontWeight.w700, color: AppColors.textDark,
                        )),
                    const Spacer(),
                    Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      Text(cert[1] as String,
                          style: GoogleFonts.lora(fontSize: 11, color: AppColors.textLight)),
                      const SizedBox(height: 3),
                      AppTag(
                        label: cert[2] as bool ? '✓ Xác thực' : '⏳ Đang duyệt',
                        variant: cert[2] as bool ? TagVariant.green : TagVariant.orange,
                        small: true,
                      ),
                    ]),
                  ]),
                )),
              ]),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String value;
  final String label;
  final String icon;
  const _StatTile({required this.value, required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(12),
      child: Column(children: [
        Text(icon, style: const TextStyle(fontSize: 18)),
        const SizedBox(height: 4),
        GradientText(value,
            style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.w900)),
        Text(label, style: GoogleFonts.lora(fontSize: 10, color: AppColors.textLight),
            textAlign: TextAlign.center),
      ]),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool editing;
  final ValueChanged<String> onChanged;
  const _InfoRow({required this.label, required this.value, required this.editing, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 11),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.border))),
      child: Row(children: [
        SizedBox(
          width: 90,
          child: Text(label, style: GoogleFonts.lora(fontSize: 12, color: AppColors.textLight)),
        ),
        Expanded(
          child: editing
              ? TextField(
                  controller: TextEditingController(text: value),
                  onChanged: onChanged,
                  style: GoogleFonts.lora(fontSize: 13.5, color: AppColors.textDark),
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    fillColor: AppColors.lav1,
                  ),
                )
              : Text(value,
                  style: GoogleFonts.lora(
                    fontSize: 13.5, fontWeight: FontWeight.w600, color: AppColors.textDark,
                  )),
        ),
      ]),
    );
  }
}
