import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common_widgets.dart';

class MomProfileScreen extends StatefulWidget {
  const MomProfileScreen({super.key});
  @override
  State<MomProfileScreen> createState() => _MomProfileScreenState();
}

class _MomProfileScreenState extends State<MomProfileScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tab;
  bool _editing = false;
  String _name = 'Nguyễn Ngọc Hà';
  String _phone = '0901 111 222';
  String _email = 'ngocHa@gmail.com';
  String _address = '123 Nguyễn Văn Linh, Quận 7, TP.HCM';
  String _babyName = 'Bé Bún';
  String _babyGender = 'Bé gái';
  DateTime _babyBirth = DateTime(2025, 2, 1);

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 3, vsync: this);
    _tab.addListener(() => setState(() {}));
  }

  @override
  void dispose() { _tab.dispose(); super.dispose(); }

  int get _days => DateTime.now().difference(_babyBirth).inDays;
  int get _weeks => _days ~/ 7;
  int get _months => (_days / 30.44).floor();
  String get _stage => _months < 1 ? 'Sơ sinh' : _months < 12 ? 'Nhũ nhi' : 'Chập chững';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: NestedScrollView(
        headerSliverBuilder: (_, __) => [
          SliverAppBar(
            expandedHeight: 200,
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
                        const GradientAvatar(initials: 'NH', size: 80),
                        Container(
                          width: 26, height: 26,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
                          ),
                          alignment: Alignment.center,
                          child: const Text('✏️', style: TextStyle(fontSize: 12)),
                        ),
                      ]),
                      const SizedBox(height: 10),
                      Text(_name,
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 20, fontWeight: FontWeight.w900, color: Colors.white,
                          )),
                      const SizedBox(height: 6),
                      const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                        AppTag(label: '💖 Mẹ bỉm sữa', variant: TagVariant.pink),
                        SizedBox(width: 8),
                        AppTag(label: '✓ Đã xác thực', variant: TagVariant.green),
                      ]),
                    ],
                  ),
                ),
              ),
            ),
            bottom: TabBar(
              controller: _tab,
              indicatorColor: AppColors.lavDark,
              labelColor: AppColors.lavDark,
              unselectedLabelColor: AppColors.textLight,
              labelStyle: GoogleFonts.lora(fontSize: 12.5, fontWeight: FontWeight.w700),
              tabs: const [
                Tab(text: '👩 Cá nhân'),
                Tab(text: '👶 Bé yêu'),
                Tab(text: '📈 Hành trình'),
              ],
            ),
          ),
        ],
        body: TabBarView(
          controller: _tab,
          children: [_buildPersonal(), _buildBaby(), _buildHealth()],
        ),
      ),
    );
  }

  Widget _buildPersonal() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Expanded(
                  child: Text('Thông tin cá nhân',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textDark,
                      )),
                ),
                AppBtn(
                  label: _editing ? '💾 Lưu' : '✏️ Sửa',
                  variant: _editing ? BtnVariant.grad : BtnVariant.soft,
                  small: true,
                  onTap: () => setState(() => _editing = !_editing),
                ),
              ]),
              const SizedBox(height: 20),
              ...[
                ['Họ và tên', _name],
                ['Số điện thoại', _phone],
                ['Email', _email],
                ['Địa chỉ', _address],
              ].map((f) => _FieldRow(
                label: f[0], value: f[1], editing: _editing,
                onChanged: (v) => setState(() {
                  if (f[0] == 'Họ và tên') _name = v;
                  else if (f[0] == 'Số điện thoại') _phone = v;
                  else if (f[0] == 'Email') _email = v;
                  else _address = v;
                }),
              )),
            ],
          ),
        ),
        const SizedBox(height: 14),
        AppCard(
          color: AppColors.dark,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Tóm tắt hoạt động',
                  style: GoogleFonts.lora(
                    fontSize: 12, fontWeight: FontWeight.w700,
                    color: Colors.white38, letterSpacing: 0.5,
                  )),
              const SizedBox(height: 12),
              ...[
                ['Lịch hẹn sắp tới', '2'],
                ['Ca đã hoàn thành', '4'],
                ['Đánh giá của bạn', '4.9/5'],
              ].map((r) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(children: [
                  Expanded(child: Text(r[0],
                      style: GoogleFonts.lora(fontSize: 13, color: Colors.white60))),
                  GradientText(r[1],
                      style: GoogleFonts.lora(fontSize: 14, fontWeight: FontWeight.w700)),
                ]),
              )),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBaby() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                const Text('👶', style: TextStyle(fontSize: 48)),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(_babyName,
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.textDark,
                        )),
                    Text(_babyGender,
                        style: GoogleFonts.lora(fontSize: 13, color: AppColors.textLight)),
                    AppTag(label: 'Giai đoạn: $_stage', variant: TagVariant.grad),
                  ]),
                ),
              ]),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.lav1, AppColors.pink0],
                    begin: Alignment.topLeft, end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.lav2),
                ),
                child: Column(children: [
                  Text('Tuổi của bé hiện tại',
                      style: GoogleFonts.lora(
                        fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textDark,
                      )),
                  const SizedBox(height: 14),
                  Row(children: [
                    _AgeBox(value: '$_days', label: 'Ngày tuổi'),
                    _AgeBox(value: '$_weeks', label: 'Tuần tuổi'),
                    _AgeBox(value: '$_months', label: 'Tháng tuổi'),
                  ]),
                ]),
              ),
              const SizedBox(height: 16),
              ...[
                ['Tên của bé', _babyName],
                ['Giới tính', _babyGender],
                ['Ngày sinh', '${_babyBirth.day}/${_babyBirth.month}/${_babyBirth.year}'],
              ].map((f) => _FieldRow(
                label: f[0], value: f[1], editing: _editing, onChanged: (v) {},
              )),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHealth() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        AppCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Hành trình của mẹ & bé',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textDark,
                )),
            const SizedBox(height: 20),

            Text('Phục hồi sức khoẻ sau sinh',
                style: GoogleFonts.lora(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark)),
            const SizedBox(height: 4),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Mẹ đang phục hồi rất tốt!',
                  style: GoogleFonts.lora(fontSize: 12, color: AppColors.textLight)),
              GradientText('65%',
                  style: GoogleFonts.lora(fontSize: 14, fontWeight: FontWeight.w700)),
            ]),
            const SizedBox(height: 6),
            const AppProgressBar(value: 65),
            const SizedBox(height: 20),

            Text('Phát triển của bé',
                style: GoogleFonts.lora(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark)),
            const SizedBox(height: 4),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Bé đang ở giai đoạn khám phá',
                  style: GoogleFonts.lora(fontSize: 12, color: AppColors.textLight)),
              Text('40%', style: GoogleFonts.lora(
                fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.pinkDark,
              )),
            ]),
            const SizedBox(height: 6),
            const AppProgressBar(value: 40, gradient: AppColors.gradR),
            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.lav1,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.lavAcc, style: BorderStyle.solid),
              ),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('🤖', style: TextStyle(fontSize: 24)),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Dựa trên dữ liệu, bé Bún sắp đến kỳ tiêm chủng định kỳ. Mẹ nên kiểm tra lịch tiêm và đặt điều dưỡng hỗ trợ theo dõi phản ứng sau tiêm nhé!',
                    style: GoogleFonts.lora(fontSize: 13, color: AppColors.textDark, height: 1.6),
                  ),
                ),
              ]),
            ),
          ]),
        ),
      ],
    );
  }
}

class _AgeBox extends StatelessWidget {
  final String value;
  final String label;
  const _AgeBox({required this.value, required this.label});
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: AppColors.shadow,
        ),
        child: Column(children: [
          GradientText(value,
              style: GoogleFonts.playfairDisplay(fontSize: 26, fontWeight: FontWeight.w900)),
          Text(label, style: GoogleFonts.lora(fontSize: 11, color: AppColors.textLight)),
        ]),
      ),
    );
  }
}

class _FieldRow extends StatelessWidget {
  final String label;
  final String value;
  final bool editing;
  final ValueChanged<String> onChanged;
  const _FieldRow({required this.label, required this.value, required this.editing, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.border))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: GoogleFonts.lora(fontSize: 11.5, color: AppColors.textLight)),
        const SizedBox(height: 4),
        if (editing)
          TextField(
            controller: TextEditingController(text: value),
            onChanged: onChanged,
            style: GoogleFonts.lora(fontSize: 14, color: AppColors.textDark),
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              isDense: true,
              fillColor: AppColors.lav1,
            ),
          )
        else
          Text(value, style: GoogleFonts.lora(
            fontSize: 14.5, fontWeight: FontWeight.w600, color: AppColors.textDark,
          )),
      ]),
    );
  }
}