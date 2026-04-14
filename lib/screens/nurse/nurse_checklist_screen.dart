import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../data/mock_data.dart';
import '../../models/models.dart';
import '../../widgets/common_widgets.dart';

class NurseChecklistScreen extends StatefulWidget {
  const NurseChecklistScreen({super.key});
  @override
  State<NurseChecklistScreen> createState() => _NurseChecklistScreenState();
}

class _NurseChecklistScreenState extends State<NurseChecklistScreen> {
  late List<ChecklistItem> _items;
  String _cat = 'all';
  bool _submitted = false;

  final List<List<String>> _cats = [
    ['all', 'Tất cả'],
    ['chuẩn bị', '🛡️ Chuẩn bị'],
    ['mẹ', '👩 Chăm sóc mẹ'],
    ['bé', '👶 Chăm sóc bé'],
    ['kết thúc', '📋 Kết thúc'],
  ];

  @override
  void initState() {
    super.initState();
    _items = MockData.checklistTemplate;
  }

  List<ChecklistItem> get _filtered =>
      _cat == 'all' ? _items : _items.where((i) => i.cat == _cat).toList();

  int get _done => _items.where((i) => i.done).length;
  double get _pct => _items.isEmpty ? 0 : _done / _items.length * 100;

  Color _catColor(String cat) {
    switch (cat) {
      case 'chuẩn bị': return AppColors.lavAcc;
      case 'mẹ': return AppColors.pinkAcc;
      case 'bé': return const Color(0xFF60A5FA);
      case 'kết thúc': return AppColors.star;
      default: return AppColors.lavAcc;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_submitted) return _SuccessView(done: _done, total: _items.length);

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text('AI Checklist'),
        automaticallyImplyLeading: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: GradientText(
                '$_done/${_items.length}',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 18, fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(children: [
        // Active session banner
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: const BoxDecoration(color: AppColors.dark),
          child: Row(children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: AppColors.grad,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text('⚡', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Ca đang diễn ra',
                    style: GoogleFonts.lora(
                      fontSize: 11, color: Colors.white38, fontWeight: FontWeight.w600,
                    )),
                Text('Chị Ngọc Hà · Bé 15 ngày · 08:00',
                    style: GoogleFonts.lora(
                      fontSize: 13, color: Colors.white, fontWeight: FontWeight.w700,
                    )),
              ]),
            ),
          ]),
        ),

        // Progress bar
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Tiến độ ca chăm sóc',
                  style: GoogleFonts.lora(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textMid)),
              GradientText('${_pct.toStringAsFixed(0)}%',
                  style: GoogleFonts.playfairDisplay(fontSize: 16, fontWeight: FontWeight.w900)),
            ]),
            const SizedBox(height: 8),
            AppProgressBar(value: _pct, height: 10),
          ]),
        ),

        // Category filter chips
        SizedBox(
          height: 38,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: _cats.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final isActive = _cat == _cats[i][0];
              return GestureDetector(
                onTap: () => setState(() => _cat = _cats[i][0]),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    gradient: isActive ? AppColors.grad : null,
                    color: isActive ? null : AppColors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: isActive ? Colors.transparent : AppColors.lav2),
                  ),
                  child: Text(_cats[i][1],
                      style: GoogleFonts.lora(
                        fontSize: 12, fontWeight: FontWeight.w600,
                        color: isActive ? Colors.white : AppColors.textMid,
                      )),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),

        // Checklist
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            itemCount: _filtered.length,
            itemBuilder: (_, i) {
              final item = _filtered[i];
              final color = _catColor(item.cat);
              return _ChecklistTile(
                item: item,
                color: color,
                onToggle: () {
                  final idx = _items.indexWhere((it) => it.id == item.id);
                  if (idx != -1) {
                    setState(() => _items[idx] = _items[idx].copyWith(done: !_items[idx].done));
                  }
                },
              );
            },
          ),
        ),
      ]),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
          child: AppBtn(
            label: _pct < 100
                ? '📋 Hoàn thành $_done/${_items.length} mục'
                : '🎉 Nộp báo cáo ca',
            full: true,
            large: true,
            variant: _pct < 100 ? BtnVariant.outline : BtnVariant.grad,
            onTap: _pct >= 80 ? () => setState(() => _submitted = true) : null,
          ),
        ),
      ),
    );
  }
}

class _ChecklistTile extends StatelessWidget {
  final ChecklistItem item;
  final Color color;
  final VoidCallback onToggle;

  const _ChecklistTile({
    required this.item,
    required this.color,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onToggle,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: item.done ? color.withOpacity(0.06) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: item.done ? color.withOpacity(0.4) : AppColors.border,
          ),
        ),
        child: Row(children: [
          // Checkbox
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 24, height: 24,
            decoration: BoxDecoration(
              gradient: item.done ? AppColors.grad : null,
              color: item.done ? null : Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: item.done ? Colors.transparent : AppColors.lav2,
                width: 1.5,
              ),
            ),
            alignment: Alignment.center,
            child: item.done
                ? const Icon(Icons.check_rounded, color: Colors.white, size: 14)
                : null,
          ),
          const SizedBox(width: 12),

          // Text
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                item.text,
                style: GoogleFonts.lora(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: item.done ? AppColors.textLight : AppColors.textDark,
                  decoration: item.done ? TextDecoration.lineThrough : null,
                ),
              ),
              const SizedBox(height: 4),
              Row(children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(item.cat,
                      style: GoogleFonts.lora(fontSize: 10, color: color, fontWeight: FontWeight.w600)),
                ),
                const SizedBox(width: 6),
                if (item.priority == 'high')
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.dangerBg,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text('⚠️ Quan trọng',
                        style: GoogleFonts.lora(fontSize: 10, color: AppColors.danger, fontWeight: FontWeight.w600)),
                  ),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _SuccessView extends StatelessWidget {
  final int done;
  final int total;
  const _SuccessView({required this.done, required this.total});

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
            Text('Ca hoàn thành!',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 26, fontWeight: FontWeight.w900, color: AppColors.textDark,
                )),
            const SizedBox(height: 10),
            GradientText('$done/$total mục hoàn thành',
                style: GoogleFonts.playfairDisplay(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.verifiedBg,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                '🛡️ Báo cáo đã được gửi đến Happabi và gia đình. Cảm ơn bạn đã tận tâm chăm sóc!',
                style: GoogleFonts.lora(fontSize: 13.5, color: AppColors.verified, height: 1.6),
                textAlign: TextAlign.center,
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
