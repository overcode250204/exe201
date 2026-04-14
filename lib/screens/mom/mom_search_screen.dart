import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../data/mock_data.dart';
import '../../models/models.dart';
import '../../widgets/common_widgets.dart';
import 'mom_book_screen.dart';
import 'mom_compare_screen.dart';

class MomSearchScreen extends StatefulWidget {
  final void Function(int) onNavigate;
  final void Function(Nurse) setBookNurse;
  final List<int> compareIds;
  final void Function(List<int>) setCompareIds;

  const MomSearchScreen({
    super.key,
    required this.onNavigate,
    required this.setBookNurse,
    required this.compareIds,
    required this.setCompareIds,
  });

  @override
  State<MomSearchScreen> createState() => _MomSearchScreenState();
}

class _MomSearchScreenState extends State<MomSearchScreen> {
  String _q = '';
  String _skill = 'Tất cả';
  String _sort = 'AI gợi ý';
  bool _showAvail = false;
  bool _showVerify = false;

  List<Nurse> get _filtered {
    var list = MockData.nurses.where((n) {
      final mQ = _q.isEmpty ||
          n.name.toLowerCase().contains(_q.toLowerCase()) ||
          n.skills.any((s) => s.toLowerCase().contains(_q.toLowerCase()));
      final mS = _skill == 'Tất cả' || n.skills.contains(_skill);
      final mA = !_showAvail || n.available;
      final mV = !_showVerify || n.verified;
      return mQ && mS && mA && mV;
    }).toList();

    if (_sort == 'Giá thấp nhất') list.sort((a, b) => a.price.compareTo(b.price));
    else if (_sort == 'Đánh giá cao nhất') list.sort((a, b) => b.rating.compareTo(a.rating));
    else if (_sort == 'Gần nhất') list.sort((a, b) => a.distance.compareTo(b.distance));
    else list.sort((a, b) => b.rating.compareTo(a.rating));
    return list;
  }

  void _toggleCompare(int id) {
    final ids = List<int>.from(widget.compareIds);
    if (ids.contains(id)) {
      ids.remove(id);
    } else if (ids.length < 2) {
      ids.add(id);
    }
    widget.setCompareIds(ids);
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header ───────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                children: [
                  Expanded(
                    child: Text('Tìm điều dưỡng',
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 24, fontWeight: FontWeight.w900,
                          color: AppColors.textDark,
                        )),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.lav1,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.lav2),
                    ),
                    child: Text('${filtered.length} kết quả',
                        style: GoogleFonts.lora(
                          fontSize: 12, color: AppColors.textMid, fontWeight: FontWeight.w600,
                        )),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // ── Search Bar ───────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                onChanged: (v) => setState(() => _q = v),
                decoration: const InputDecoration(
                  hintText: 'Tìm theo tên, kỹ năng...',
                  prefixIcon: Icon(Icons.search, color: AppColors.textLight),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // ── Skill Filter Chips ────────────────────────────
            SizedBox(
              height: 36,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemCount: MockData.allSkills.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final s = MockData.allSkills[i];
                  final active = _skill == s;
                  return GestureDetector(
                    onTap: () => setState(() => _skill = s),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(
                        gradient: active ? AppColors.grad : null,
                        color: active ? null : AppColors.lav1,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: active ? Colors.transparent : AppColors.lav2,
                        ),
                        boxShadow: active
                            ? [BoxShadow(color: AppColors.lavAcc.withOpacity(0.35), blurRadius: 10)]
                            : null,
                      ),
                      child: Text(s,
                          style: GoogleFonts.lora(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: active ? Colors.white : AppColors.lavDark,
                          )),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),

            // ── Sort + Toggles ────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  // Sort dropdown
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.lav2),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _sort,
                        isDense: true,
                        style: GoogleFonts.lora(fontSize: 12, color: AppColors.textDark),
                        items: ['AI gợi ý', 'Đánh giá cao nhất', 'Giá thấp nhất', 'Gần nhất']
                            .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                            .toList(),
                        onChanged: (v) => setState(() => _sort = v!),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  _ToggleChip(label: 'Còn lịch', value: _showAvail,
                      onTap: () => setState(() => _showAvail = !_showAvail)),
                  const SizedBox(width: 8),
                  _ToggleChip(label: '✓ Xác thực', value: _showVerify,
                      onTap: () => setState(() => _showVerify = !_showVerify)),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // ── Compare Bar ───────────────────────────────────
            if (widget.compareIds.isNotEmpty)
              _CompareBar(
                compareIds: widget.compareIds,
                onClear: () => widget.setCompareIds([]),
                onCompare: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MomCompareScreen(
                      compareIds: widget.compareIds,
                      onBook: (nurse) {
                        widget.setBookNurse(nurse);
                        Navigator.pop(context);
                        Navigator.push(context,
                          MaterialPageRoute(builder: (_) => MomBookScreen(nurse: nurse)));
                      },
                    ),
                  ),
                ),
              ),

            // ── Results ───────────────────────────────────────
            Expanded(
              child: filtered.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('🔍', style: TextStyle(fontSize: 48)),
                          const SizedBox(height: 12),
                          Text('Không tìm thấy điều dưỡng phù hợp',
                              style: GoogleFonts.lora(color: AppColors.textMid)),
                        ],
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                      itemCount: filtered.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 14),
                      itemBuilder: (_, i) {
                        final n = filtered[i];
                        final inCompare = widget.compareIds.contains(n.id);
                        return _NurseCard(
                          nurse: n,
                          inCompare: inCompare,
                          isAiTop: _sort == 'AI gợi ý' && n.id == 5,
                          onToggleCompare: () => _toggleCompare(n.id),
                          onBook: () {
                            widget.setBookNurse(n);
                            Navigator.push(context,
                              MaterialPageRoute(builder: (_) => MomBookScreen(nurse: n)));
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── NURSE CARD ────────────────────────────────────────────────
class _NurseCard extends StatelessWidget {
  final Nurse nurse;
  final bool inCompare;
  final bool isAiTop;
  final VoidCallback onToggleCompare;
  final VoidCallback onBook;

  const _NurseCard({
    required this.nurse,
    required this.inCompare,
    required this.isAiTop,
    required this.onToggleCompare,
    required this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      border: inCompare
          ? Border.all(color: AppColors.lavAcc, width: 2)
          : Border.all(color: AppColors.border),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tags row
          Wrap(
            spacing: 6, runSpacing: 4,
            children: [
              if (isAiTop) const AppTag(label: '🤖 AI Top', variant: TagVariant.grad),
              if (nurse.verified) const AppTag(label: '✓ Xác thực', variant: TagVariant.green),
              AppTag(
                label: nurse.available ? '🟢 Còn lịch' : '⏸ Hết lịch',
                variant: nurse.available ? TagVariant.purple : TagVariant.pink,
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Nurse info
          Row(
            children: [
              GradientAvatar(initials: nurse.avatar, size: 52),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(nurse.name,
                        style: GoogleFonts.playfairDisplay(
                          fontWeight: FontWeight.w800, fontSize: 15,
                          color: AppColors.textDark,
                        ),
                        overflow: TextOverflow.ellipsis),
                    Text('${nurse.title} · ${nurse.exp} năm',
                        style: GoogleFonts.lora(fontSize: 12, color: AppColors.textLight)),
                    StarRating(rating: nurse.rating, size: 12),
                    Text('${nurse.reviews} đánh giá · 📍${nurse.distance}km',
                        style: GoogleFonts.lora(fontSize: 11, color: AppColors.textLight)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Skills
          SkillChips(skills: nurse.skills),
          const SizedBox(height: 12),

          // Stats
          Row(
            children: [
              _StatBox(label: 'Ca', value: '${nurse.completedCases}'),
              const SizedBox(width: 8),
              _StatBox(label: 'Huỷ', value: nurse.cancelRate),
              const SizedBox(width: 8),
              _StatBox(label: 'Phản hồi', value: nurse.responseTime.replaceAll('< ', '')),
            ],
          ),
          const AppDivider(),

          // Price + actions
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Giá/ca',
                        style: GoogleFonts.lora(fontSize: 11, color: AppColors.textLight)),
                    GradientText(
                      formatCurrency(nurse.price),
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 18, fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
              AppBtn(
                label: inCompare ? '✓ Đang so' : 'So sánh',
                variant: inCompare ? BtnVariant.pink : BtnVariant.soft,
                small: true,
                onTap: onToggleCompare,
              ),
              const SizedBox(width: 8),
              AppBtn(
                label: 'Đặt lịch',
                small: true,
                onTap: nurse.available ? onBook : null,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final String value;
  const _StatBox({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 7),
        decoration: BoxDecoration(
          color: AppColors.lav1,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Text(value,
                style: GoogleFonts.lora(
                  fontWeight: FontWeight.w700, fontSize: 12,
                  color: AppColors.lavDark,
                )),
            Text(label,
                style: GoogleFonts.lora(fontSize: 10, color: AppColors.textLight)),
          ],
        ),
      ),
    );
  }
}

class _ToggleChip extends StatelessWidget {
  final String label;
  final bool value;
  final VoidCallback onTap;
  const _ToggleChip({required this.label, required this.value, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: value ? AppColors.lav1 : AppColors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: value ? AppColors.lavAcc : AppColors.lav2),
        ),
        child: Text(label,
            style: GoogleFonts.lora(
              fontSize: 11, fontWeight: FontWeight.w600,
              color: value ? AppColors.lavDark : AppColors.textMid,
            )),
      ),
    );
  }
}

class _CompareBar extends StatelessWidget {
  final List<int> compareIds;
  final VoidCallback onClear;
  final VoidCallback onCompare;
  const _CompareBar({required this.compareIds, required this.onClear, required this.onCompare});

  @override
  Widget build(BuildContext context) {
    final nurses = MockData.nurses.where((n) => compareIds.contains(n.id)).toList();
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.dark,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          ...nurses.map((n) => Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Row(
              children: [
                GradientAvatar(initials: n.avatar, size: 28),
                const SizedBox(width: 6),
                Text(n.name.split(' ').last,
                    style: GoogleFonts.lora(color: Colors.white, fontSize: 12)),
              ],
            ),
          )),
          Text('${compareIds.length}/2',
              style: GoogleFonts.lora(color: Colors.white38, fontSize: 11)),
          const Spacer(),
          if (compareIds.length == 2)
            AppBtn(label: 'So sánh →', small: true, onTap: onCompare),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onClear,
            child: Text('Xoá', style: GoogleFonts.lora(color: Colors.white38, fontSize: 12)),
          ),
        ],
      ),
    );
  }
}
