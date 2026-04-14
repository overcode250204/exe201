import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../data/mock_data.dart';
import '../../models/models.dart';
import '../../widgets/common_widgets.dart';

class MomCompareScreen extends StatelessWidget {
  final List<int> compareIds;
  final void Function(Nurse) onBook;

  const MomCompareScreen({
    super.key,
    required this.compareIds,
    required this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    final nurses = MockData.nurses.where((n) => compareIds.contains(n.id)).toList();

    if (nurses.length < 2) {
      return Scaffold(
        appBar: AppBar(title: const Text('So sánh điều dưỡng')),
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Text('⚖️', style: TextStyle(fontSize: 48)),
            const SizedBox(height: 12),
            Text('Hãy chọn 2 điều dưỡng để so sánh',
                style: GoogleFonts.lora(color: AppColors.textMid)),
            const SizedBox(height: 16),
            AppBtn(label: '← Quay lại', onTap: () => Navigator.pop(context)),
          ]),
        ),
      );
    }

    final a = nurses[0];
    final b = nurses[1];

    final rows = [
      ['Kinh nghiệm', '${a.exp} năm', '${b.exp} năm', a.exp > b.exp ? 0 : 1],
      ['Đánh giá', '${a.rating}/5', '${b.rating}/5', a.rating > b.rating ? 0 : 1],
      ['Số đánh giá', '${a.reviews}', '${b.reviews}', a.reviews > b.reviews ? 0 : 1],
      ['Tỷ lệ huỷ', a.cancelRate, b.cancelRate,
        double.parse(a.cancelRate.replaceAll('%', '')) < double.parse(b.cancelRate.replaceAll('%', '')) ? 0 : 1],
      ['Tổng ca', '${a.completedCases}', '${b.completedCases}', a.completedCases > b.completedCases ? 0 : 1],
      ['Phản hồi', a.responseTime, b.responseTime, -1],
      ['Khoảng cách', '${a.distance}km', '${b.distance}km', a.distance < b.distance ? 0 : 1],
      ['Giá/ca', formatCurrency(a.price), formatCurrency(b.price), a.price < b.price ? 0 : 1],
      ['Xác thực', a.verified ? '✅ Có' : '❌ Chưa', b.verified ? '✅ Có' : '❌ Chưa',
        a.verified && !b.verified ? 0 : !a.verified && b.verified ? 1 : -1],
    ];

    final better = a.rating > b.rating ? a : b;
    final cheaper = a.price < b.price ? a : b;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text('So sánh điều dưỡng'),
        actions: [const AppTag(label: 'AI phân tích', variant: TagVariant.grad),
          const SizedBox(width: 16)],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Nurse headers
          Row(children: [
            const SizedBox(width: 110),
            ...nurses.map((n) => Expanded(
              child: Column(children: [
                GradientAvatar(initials: n.avatar, size: 52),
                const SizedBox(height: 8),
                Text(n.name,
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 13, fontWeight: FontWeight.w800,
                      color: AppColors.textDark,
                    ),
                    textAlign: TextAlign.center),
                Text(n.title,
                    style: GoogleFonts.lora(fontSize: 11, color: AppColors.textLight),
                    textAlign: TextAlign.center),
                StarRating(rating: n.rating, size: 11),
              ]),
            )),
          ]),
          const SizedBox(height: 16),

          // Comparison rows
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: List.generate(rows.length, (i) {
                final row = rows[i];
                return Container(
                  decoration: BoxDecoration(
                    color: i.isEven ? Colors.white : AppColors.bg,
                    border: const Border(top: BorderSide(color: AppColors.border)),
                  ),
                  child: Row(children: [
                    SizedBox(
                      width: 110,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Text(row[0] as String,
                            style: GoogleFonts.lora(
                              fontSize: 12, fontWeight: FontWeight.w600,
                              color: AppColors.textMid,
                            )),
                      ),
                    ),
                    ...List.generate(2, (j) {
                      final isWinner = row[3] == j;
                      return Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isWinner
                                ? AppColors.lavAcc.withOpacity(0.08)
                                : Colors.transparent,
                            border: const Border(
                              left: BorderSide(color: AppColors.border),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Flexible(
                                child: Text(
                                  j == 0 ? row[1] as String : row[2] as String,
                                  style: GoogleFonts.lora(
                                    fontSize: 13,
                                    fontWeight: isWinner
                                        ? FontWeight.w800
                                        : FontWeight.w500,
                                    color: isWinner
                                        ? AppColors.lavDark
                                        : AppColors.textDark,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              if (isWinner) ...[
                                const SizedBox(width: 4),
                                const Text('🏆', style: TextStyle(fontSize: 13)),
                              ],
                            ],
                          ),
                        ),
                      );
                    }),
                  ]),
                );
              }),
            ),
          ),
          const SizedBox(height: 14),

          // Skills comparison
          AppCard(
            child: Column(children: [
              Row(children: [
                const SizedBox(width: 110),
                ...nurses.map((n) => Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Kỹ năng',
                            style: GoogleFonts.lora(
                              fontSize: 11, color: AppColors.textLight,
                              fontWeight: FontWeight.w700,
                            )),
                        const SizedBox(height: 6),
                        SkillChips(skills: n.skills, maxShow: 4),
                      ],
                    ),
                  ),
                )),
              ]),
            ]),
          ),
          const SizedBox(height: 14),

          // Action buttons
          Row(children: nurses.map((n) => Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                left: n == nurses.first ? 0 : 8,
                right: n == nurses.last ? 0 : 8,
              ),
              child: Column(children: [
                GradientText(
                  formatCurrency(n.price),
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 16, fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                AppBtn(
                  label: n.available ? 'Đặt lịch' : 'Hết lịch',
                  full: true,
                  onTap: n.available ? () => onBook(n) : null,
                ),
              ]),
            ),
          )).toList()),
          const SizedBox(height: 16),

          // AI Insight
          AppCard(
            color: AppColors.dark,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(
                    gradient: AppColors.grad,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  alignment: Alignment.center,
                  child: const Text('🤖', style: TextStyle(fontSize: 22)),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('AI Happabi phân tích',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 15, fontWeight: FontWeight.w800,
                            color: Colors.white,
                          )),
                      const SizedBox(height: 8),
                      Text(
                        'Dựa trên dữ liệu, ${better.name.split(' ').sublist(2).join(' ')} '
                        'có rating cao hơn và tỷ lệ huỷ thấp hơn. Tuy nhiên nếu ngân sách là '
                        'ưu tiên, ${cheaper.name.split(' ').sublist(2).join(' ')} phù hợp hơn '
                        'với giá ${formatCurrency(cheaper.price)}/ca.',
                        style: GoogleFonts.lora(
                          fontSize: 13, color: Colors.white70, height: 1.65,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
