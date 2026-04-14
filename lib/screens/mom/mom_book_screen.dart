import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../models/models.dart';
import '../../widgets/common_widgets.dart';

class MomBookScreen extends StatefulWidget {
  final Nurse nurse;
  const MomBookScreen({super.key, required this.nurse});

  @override
  State<MomBookScreen> createState() => _MomBookScreenState();
}

class _MomBookScreenState extends State<MomBookScreen> {
  int _step = 1;
  String _service = '';
  String _date = '';
  String _time = '';
  String _note = '';
  String _address = '';
  String _payMethod = 'cash';
  bool _booked = false;

  final List<Map<String, String>> _services = [
    {'name': 'Chăm sóc sau sinh', 'icon': '🌸', 'desc': 'Phục hồi thể chất, massage, theo dõi sức khoẻ'},
    {'name': 'Chăm sóc sơ sinh', 'icon': '🍼', 'desc': 'Tắm bé, chăm rốn, theo dõi dinh dưỡng bé'},
    {'name': 'Hỗ trợ cho con bú', 'icon': '🤱', 'desc': 'Kỹ thuật cho bú, xử lý tắc tia sữa'},
    {'name': 'Phục hồi toàn diện', 'icon': '🧘', 'desc': 'Kết hợp chăm sóc mẹ + bé trọn gói'},
  ];

  final List<String> _times = ['07:00','08:00','09:00','10:00','13:00','14:00','15:00','16:00'];
  final List<String> _stepLabels = ['Chọn dịch vụ', 'Thời gian', 'Thanh toán'];

  @override
  Widget build(BuildContext context) {
    if (_booked) return _SuccessScreen(nurse: widget.nurse, date: _date, time: _time);

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text('Đặt lịch chăm sóc'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => _step == 1 ? Navigator.pop(context) : setState(() => _step--),
        ),
      ),
      body: Column(
        children: [
          // Step Indicator
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: Row(
              children: List.generate(3, (i) {
                final done = i + 1 < _step;
                final active = i + 1 == _step;
                return Expanded(
                  child: Row(children: [
                    Column(children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: 30, height: 30,
                        decoration: BoxDecoration(
                          gradient: done || active ? AppColors.grad : null,
                          color: done || active ? null : const Color(0xFFE2E8F0),
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          done ? '✓' : '${i + 1}',
                          style: GoogleFonts.lora(
                            fontSize: 12, fontWeight: FontWeight.w800,
                            color: done || active ? Colors.white : const Color(0xFF94A3B8),
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(_stepLabels[i],
                          style: GoogleFonts.lora(
                            fontSize: 10,
                            color: active ? AppColors.lavDark : AppColors.textLight,
                            fontWeight: active ? FontWeight.w700 : FontWeight.w400,
                          )),
                    ]),
                    if (i < 2)
                      Expanded(
                        child: Container(
                          height: 2, margin: const EdgeInsets.only(bottom: 18),
                          color: done ? AppColors.lavAcc : AppColors.lav2,
                        ),
                      ),
                  ]),
                );
              }),
            ),
          ),

          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: _buildStep(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      // Nurse summary bottom sheet hint
      bottomNavigationBar: SafeArea(
        child: _NurseSummaryBar(nurse: widget.nurse),
      ),
    );
  }

  Widget _buildStep() {
    switch (_step) {
      case 1:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Chọn dịch vụ cần chăm sóc',
              style: GoogleFonts.playfairDisplay(
                fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textDark,
              )),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 2, shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 10, mainAxisSpacing: 10,
            childAspectRatio: 1.05,
            children: _services.map((sv) {
              final sel = _service == sv['name'];
              return GestureDetector(
                onTap: () => setState(() => _service = sv['name']!),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: sel ? AppColors.lav1 : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: sel ? AppColors.lavAcc : AppColors.border,
                      width: sel ? 2 : 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(sv['icon']!, style: const TextStyle(fontSize: 30)),
                      const SizedBox(height: 8),
                      Text(sv['name']!,
                          style: GoogleFonts.lora(
                            fontSize: 13, fontWeight: FontWeight.w700,
                            color: sel ? AppColors.lavDark : AppColors.textDark,
                          )),
                      const SizedBox(height: 4),
                      Text(sv['desc']!,
                          style: GoogleFonts.lora(
                            fontSize: 11, color: AppColors.textLight, height: 1.4,
                          )),
                      const SizedBox(height: 6),
                      Text(formatCurrency(widget.nurse.price),
                          style: GoogleFonts.lora(
                            fontWeight: FontWeight.w800, color: AppColors.lavDark, fontSize: 13,
                          )),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          Text('Ghi chú đặc biệt (tuỳ chọn)',
              style: GoogleFonts.lora(
                fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textMid,
              )),
          const SizedBox(height: 8),
          TextField(
            maxLines: 3,
            onChanged: (v) => _note = v,
            decoration: const InputDecoration(
              hintText: 'VD: Mình sinh mổ 5 ngày trước, bé trai 3.2kg...',
            ),
          ),
          const SizedBox(height: 20),
          AppBtn(label: 'Tiếp theo →', full: true, large: true,
              onTap: _service.isEmpty ? null : () => setState(() => _step = 2)),
        ]);

      case 2:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Chọn ngày, giờ & địa chỉ',
              style: GoogleFonts.playfairDisplay(
                fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textDark,
              )),
          const SizedBox(height: 16),
          // Date picker with native dialog
          GestureDetector(
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: DateTime.now().add(const Duration(days: 1)),
                firstDate: DateTime.now(),
                lastDate: DateTime.now().add(const Duration(days: 60)),
                builder: (ctx, child) => Theme(
                  data: Theme.of(ctx).copyWith(
                    colorScheme: const ColorScheme.light(primary: AppColors.lavAcc),
                  ),
                  child: child!,
                ),
              );
              if (picked != null) {
                setState(() => _date = '${picked.day}/${picked.month}/${picked.year}');
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: AppColors.lav1,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.lav2, width: 1.5),
              ),
              child: Row(children: [
                const Text('📅 ', style: TextStyle(fontSize: 16)),
                Text(
                  _date.isEmpty ? 'Chọn ngày chăm sóc' : _date,
                  style: GoogleFonts.lora(
                    fontSize: 14,
                    color: _date.isEmpty ? AppColors.textLight : AppColors.textDark,
                  ),
                ),
              ]),
            ),
          ),
          const SizedBox(height: 14),
          Text('Khung giờ mong muốn',
              style: GoogleFonts.lora(
                fontSize: 12.5, fontWeight: FontWeight.w700, color: AppColors.textMid,
              )),
          const SizedBox(height: 8),
          GridView.count(
            crossAxisCount: 4, shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 8, mainAxisSpacing: 8,
            childAspectRatio: 2.2,
            children: _times.map((t) {
              final sel = _time == t;
              return GestureDetector(
                onTap: () => setState(() => _time = t),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  decoration: BoxDecoration(
                    color: sel ? AppColors.lav1 : Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: sel ? AppColors.lavAcc : AppColors.lav2,
                      width: sel ? 2 : 1,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(t,
                      style: GoogleFonts.lora(
                        fontSize: 13,
                        fontWeight: sel ? FontWeight.w700 : FontWeight.w400,
                        color: sel ? AppColors.lavDark : AppColors.textMid,
                      )),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          TextField(
            onChanged: (v) => setState(() => _address = v),
            decoration: const InputDecoration(
              hintText: 'Số nhà, tên đường, quận...',
              prefixIcon: Icon(Icons.location_on_outlined, color: AppColors.textLight),
            ),
          ),
          const SizedBox(height: 20),
          AppBtn(
            label: 'Tiếp theo →', full: true, large: true,
            onTap: _date.isEmpty || _time.isEmpty || _address.isEmpty
                ? null
                : () => setState(() => _step = 3),
          ),
        ]);

      case 3:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Xác nhận & Thanh toán',
              style: GoogleFonts.playfairDisplay(
                fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textDark,
              )),
          const SizedBox(height: 16),
          // Order summary
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.lav1,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              children: [
                ...[ ['Dịch vụ', _service], ['Điều dưỡng', widget.nurse.name],
                  ['Ngày', _date], ['Giờ', _time], ['Địa chỉ', _address] ].map((r) =>
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(r[0], style: GoogleFonts.lora(fontSize: 13, color: AppColors.textLight)),
                        Flexible(
                          child: Text(r[1],
                              style: GoogleFonts.lora(
                                fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textDark,
                              ),
                              textAlign: TextAlign.right),
                        ),
                      ],
                    ),
                  )),
                const Divider(color: AppColors.lav2),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('Tổng thanh toán',
                      style: GoogleFonts.lora(fontSize: 15, fontWeight: FontWeight.w700)),
                  GradientText(
                    formatCurrency(widget.nurse.price),
                    style: GoogleFonts.playfairDisplay(fontSize: 17, fontWeight: FontWeight.w900),
                  ),
                ]),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text('Phương thức thanh toán',
              style: GoogleFonts.lora(fontSize: 12.5, fontWeight: FontWeight.w700, color: AppColors.textMid)),
          const SizedBox(height: 10),
          Row(children: [
            ...[ ['cash', '💵 Tiền mặt'], ['momo', '💜 MoMo'], ['bank', '🏦 Chuyển khoản'] ].map((m) {
              final sel = _payMethod == m[0];
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _payMethod = m[0]),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: sel ? AppColors.lav1 : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: sel ? AppColors.lavAcc : AppColors.lav2, width: sel ? 2 : 1),
                    ),
                    alignment: Alignment.center,
                    child: Text(m[1],
                        style: GoogleFonts.lora(
                          fontSize: 12, fontWeight: sel ? FontWeight.w700 : FontWeight.w400,
                          color: sel ? AppColors.lavDark : AppColors.textMid,
                        )),
                  ),
                ),
              );
            }),
          ]),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.verifiedBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '🛡️ Happabi bảo đảm: Hoàn tiền 100% nếu điều dưỡng không đến đúng hẹn hoặc không đạt yêu cầu.',
              style: GoogleFonts.lora(fontSize: 12.5, color: AppColors.verified, height: 1.5),
            ),
          ),
          const SizedBox(height: 20),
          AppBtn(
            label: '🎉 Xác nhận đặt lịch',
            full: true, large: true,
            onTap: () => setState(() => _booked = true),
          ),
        ]);

      default:
        return const SizedBox();
    }
  }
}

class _NurseSummaryBar extends StatelessWidget {
  final Nurse nurse;
  const _NurseSummaryBar({required this.nurse});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Row(children: [
        GradientAvatar(initials: nurse.avatar, size: 38),
        const SizedBox(width: 10),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(nurse.name,
                style: GoogleFonts.lora(fontWeight: FontWeight.w700, fontSize: 13, color: AppColors.textDark),
                overflow: TextOverflow.ellipsis),
            StarRating(rating: nurse.rating, size: 11),
          ]),
        ),
        GradientText(
          formatCurrency(nurse.price),
          style: GoogleFonts.playfairDisplay(fontSize: 15, fontWeight: FontWeight.w900),
        ),
      ]),
    );
  }
}

class _SuccessScreen extends StatelessWidget {
  final Nurse nurse;
  final String date;
  final String time;
  const _SuccessScreen({required this.nurse, required this.date, required this.time});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Text('🎉', style: TextStyle(fontSize: 72)),
            const SizedBox(height: 16),
            Text('Đặt lịch thành công!',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 26, fontWeight: FontWeight.w900, color: AppColors.textDark,
                )),
            const SizedBox(height: 10),
            Text('${nurse.name} sẽ đến vào',
                style: GoogleFonts.lora(color: AppColors.textMid)),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
              decoration: BoxDecoration(
                gradient: AppColors.grad,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text('$date · $time',
                  style: GoogleFonts.lora(
                    color: Colors.white, fontWeight: FontWeight.w800, fontSize: 17,
                  )),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.verifiedBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '🛡️ Happabi bảo đảm hoàn tiền 100% nếu điều dưỡng không đến đúng hẹn',
                style: GoogleFonts.lora(fontSize: 13, color: AppColors.verified, height: 1.5),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 24),
            AppBtn(
              label: 'Xem lịch hẹn của tôi', full: true,
              onTap: () => Navigator.of(context).popUntil((r) => r.isFirst),
            ),
          ]),
        ),
      ),
    );
  }
}
