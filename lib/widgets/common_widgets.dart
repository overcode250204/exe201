import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

// ── FORMAT HELPERS ───────────────────────────────────────────
String formatCurrency(int amount) {
  // Pure Dart formatting — no locale init needed (avoids Android crash)
  final s = amount.toString();
  final buf = StringBuffer();
  for (int i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
    buf.write(s[i]);
  }
  return '${buf}đ';
}

// ── GRADIENT AVATAR ───────────────────────────────────────────
class GradientAvatar extends StatelessWidget {
  final String initials;
  final double size;

  const GradientAvatar({super.key, required this.initials, this.size = 44});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: AppColors.grad,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFC084FC).withOpacity(0.38),
            blurRadius: 14,
            offset: const Offset(0, 4),
          )
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: GoogleFonts.playfairDisplay(
          color: Colors.white,
          fontWeight: FontWeight.w800,
          fontSize: (size * 0.28).clamp(10.0, 24.0),
        ),
      ),
    );
  }
}

// ── TAG / CHIP ────────────────────────────────────────────────
enum TagVariant { purple, pink, green, grad, gray, orange }

class AppTag extends StatelessWidget {
  final String label;
  final TagVariant variant;
  final bool small;

  const AppTag({
    super.key,
    required this.label,
    this.variant = TagVariant.purple,
    this.small = false,
  });

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color textColor;
    Gradient? gradient;

    switch (variant) {
      case TagVariant.purple:
        bg = AppColors.lav2; textColor = AppColors.lavDark;
      case TagVariant.pink:
        bg = AppColors.pink1; textColor = AppColors.pinkDark;
      case TagVariant.green:
        bg = AppColors.verifiedBg; textColor = AppColors.verified;
      case TagVariant.grad:
        bg = Colors.transparent; textColor = Colors.white;
        gradient = AppColors.grad;
      case TagVariant.gray:
        bg = const Color(0xFFF1F5F9); textColor = const Color(0xFF64748B);
      case TagVariant.orange:
        bg = const Color(0xFFFFF7ED); textColor = const Color(0xFFC2410C);
    }

    final px = small ? 8.0 : 12.0;
    final py = small ? 3.0 : 5.0;
    final fs = small ? 10.0 : 11.0;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: px, vertical: py),
      decoration: BoxDecoration(
        color: gradient == null ? bg : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: GoogleFonts.lora(
          fontSize: fs,
          fontWeight: FontWeight.w700,
          color: textColor,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}

// ── BUTTON ────────────────────────────────────────────────────
enum BtnVariant { grad, outline, ghost, danger, soft, pink, dark }

class AppBtn extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final BtnVariant variant;
  final bool full;
  final bool small;
  final bool large;
  final Widget? icon;

  const AppBtn({
    super.key,
    required this.label,
    this.onTap,
    this.variant = BtnVariant.grad,
    this.full = false,
    this.small = false,
    this.large = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final double fs = small ? 12.0 : large ? 15.0 : 13.5;
    final EdgeInsets pad = small
        ? const EdgeInsets.symmetric(horizontal: 14, vertical: 8)
        : large
            ? const EdgeInsets.symmetric(horizontal: 28, vertical: 14)
            : const EdgeInsets.symmetric(horizontal: 18, vertical: 11);

    Widget child = Row(
      mainAxisSize: full ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[icon!, const SizedBox(width: 6)],
        Text(label,
            style: GoogleFonts.lora(
                fontSize: fs, fontWeight: FontWeight.w700, color: _textColor)),
      ],
    );

    if (variant == BtnVariant.grad) {
      return GestureDetector(
        onTap: onTap,
        child: Container(
          width: full ? double.infinity : null,
          padding: pad,
          decoration: BoxDecoration(
            gradient: AppColors.grad,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFC084FC).withOpacity(0.4),
                blurRadius: 14,
                offset: const Offset(0, 4),
              )
            ],
          ),
          alignment: Alignment.center,
          child: child,
        ),
      );
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: full ? double.infinity : null,
        padding: pad,
        decoration: BoxDecoration(
          color: _bgColor,
          borderRadius: BorderRadius.circular(12),
          border: _border,
        ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }

  Color get _textColor {
    switch (variant) {
      case BtnVariant.grad: return Colors.white;
      case BtnVariant.outline: return AppColors.lavDark;
      case BtnVariant.ghost: return AppColors.textMid;
      case BtnVariant.danger: return AppColors.danger;
      case BtnVariant.soft: return AppColors.lavDark;
      case BtnVariant.pink: return AppColors.pinkDark;
      case BtnVariant.dark: return Colors.white;
    }
  }

  Color get _bgColor {
    switch (variant) {
      case BtnVariant.grad: return Colors.transparent;
      case BtnVariant.outline: return Colors.white;
      case BtnVariant.ghost: return Colors.transparent;
      case BtnVariant.danger: return AppColors.dangerBg;
      case BtnVariant.soft: return AppColors.lav1;
      case BtnVariant.pink: return AppColors.pink1;
      case BtnVariant.dark: return AppColors.dark;
    }
  }

  Border? get _border {
    switch (variant) {
      case BtnVariant.outline:
        return Border.all(color: AppColors.lav3, width: 1.5);
      case BtnVariant.danger:
        return Border.all(color: const Color(0xFFFECACA));
      case BtnVariant.soft:
        return Border.all(color: AppColors.lav2);
      case BtnVariant.pink:
        return Border.all(color: AppColors.pink2);
      default:
        return null;
    }
  }
}

// ── STAR RATING ────────────────────────────────────────────────
class StarRating extends StatelessWidget {
  final double rating;
  final double size;

  const StarRating({super.key, required this.rating, this.size = 13});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(5, (i) => Text(
          '★',
          style: TextStyle(
            fontSize: size,
            color: i < rating.floor() ? AppColors.star : AppColors.lav2,
          ),
        )),
        const SizedBox(width: 4),
        Text(
          rating.toStringAsFixed(2),
          style: GoogleFonts.lora(
            fontSize: size - 1,
            fontWeight: FontWeight.w700,
            color: AppColors.textMid,
          ),
        ),
      ],
    );
  }
}

// ── STATUS BADGE ──────────────────────────────────────────────
class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final Map<String, List<dynamic>> map = {
      'completed': ['Hoàn thành', AppColors.verifiedBg, AppColors.verified],
      'upcoming': ['Sắp tới', AppColors.lav1, AppColors.lavDark],
      'cancelled': ['Đã huỷ', AppColors.dangerBg, AppColors.danger],
      'pending': ['Chờ xác nhận', const Color(0xFFFEF9C3), const Color(0xFFCA8A04)],
      'inprogress': ['Đang diễn ra', const Color(0xFFE0F2FE), const Color(0xFF0284C7)],
    };
    final data = map[status] ?? ['Không rõ', AppColors.lav1, AppColors.textMid];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: data[1] as Color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        data[0] as String,
        style: GoogleFonts.lora(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: data[2] as Color,
        ),
      ),
    );
  }
}

// ── PROGRESS BAR ──────────────────────────────────────────────
class AppProgressBar extends StatelessWidget {
  final double value; // 0–100
  final double height;
  final Gradient? gradient;

  const AppProgressBar({
    super.key,
    required this.value,
    this.height = 8,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (_, constraints) {
      final w = constraints.maxWidth;
      final fill = (value.clamp(0, 100) / 100) * w;
      return Container(
        height: height,
        width: w,
        decoration: BoxDecoration(
          color: AppColors.lav2,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Align(
          alignment: Alignment.centerLeft,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            width: fill,
            height: height,
            decoration: BoxDecoration(
              gradient: gradient ?? AppColors.grad,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      );
    });
  }
}

// ── GRADIENT TEXT ─────────────────────────────────────────────
class GradientText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final Gradient gradient;

  const GradientText(
    this.text, {
    super.key,
    this.style,
    this.gradient = AppColors.grad,
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) =>
          gradient.createShader(Rect.fromLTWH(0, 0, bounds.width, bounds.height)),
      child: Text(text, style: style),
    );
  }
}

// ── SECTION TITLE ─────────────────────────────────────────────
class SectionTitle extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const SectionTitle({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: GoogleFonts.playfairDisplay(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
            ),
          ),
        ),
        if (actionLabel != null)
          GestureDetector(
            onTap: onAction,
            child: Text(
              '$actionLabel →',
              style: GoogleFonts.lora(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.lavDark,
              ),
            ),
          ),
      ],
    );
  }
}

// ── APP CARD ──────────────────────────────────────────────────
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final Color? color;
  final VoidCallback? onTap;
  final Border? border;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.color,
    this.onTap,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: padding ?? const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color ?? AppColors.white,
          borderRadius: BorderRadius.circular(20),
          border: border ?? Border.all(color: AppColors.border),
          boxShadow: AppColors.shadow,
        ),
        child: child,
      ),
    );
  }
}

// ── APP DIVIDER ───────────────────────────────────────────────
class AppDivider extends StatelessWidget {
  const AppDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(height: 1, color: AppColors.lav2,
        margin: const EdgeInsets.symmetric(vertical: 14));
  }
}

// ── GRADIENT HEADER BANNER ────────────────────────────────────
class GradientBanner extends StatelessWidget {
  final Widget child;
  final double? height;

  const GradientBanner({super.key, required this.child, this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColors.grad,
        borderRadius: BorderRadius.circular(24),
      ),
      child: child,
    );
  }
}

// ── STAT CARD ─────────────────────────────────────────────────
class StatCard extends StatelessWidget {
  final String icon;
  final String value;
  final String label;

  const StatCard({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text(icon, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 6),
          GradientText(
            value,
            style: GoogleFonts.playfairDisplay(
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: GoogleFonts.lora(
              fontSize: 10.5,
              color: AppColors.textLight,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ── SKILL CHIP ROW ────────────────────────────────────────────
class SkillChips extends StatelessWidget {
  final List<String> skills;
  final int maxShow;

  const SkillChips({super.key, required this.skills, this.maxShow = 3});

  @override
  Widget build(BuildContext context) {
    final shown = skills.take(maxShow).toList();
    final extra = skills.length - maxShow;
    return Wrap(
      spacing: 4,
      runSpacing: 4,
      children: [
        ...shown.map((s) => AppTag(label: s, variant: TagVariant.purple, small: true)),
        if (extra > 0)
          AppTag(label: '+$extra', variant: TagVariant.pink, small: true),
      ],
    );
  }
}

// ── BAR CHART ─────────────────────────────────────────────────
class MiniBarChart extends StatelessWidget {
  final List<int> data;
  final List<String> labels;
  final int highlightIndex;
  final double height;

  const MiniBarChart({
    super.key,
    required this.data,
    required this.labels,
    this.highlightIndex = -1,
    this.height = 80,
  });

  @override
  Widget build(BuildContext context) {
    final max = data.reduce((a, b) => a > b ? a : b);
    return SizedBox(
      height: height + 20,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(data.length, (i) {
          final isHigh = i == highlightIndex || (highlightIndex == -1 && i == data.length - 1);
          final barH = max > 0 ? (data[i] / max) * height : 0.0;
          return Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  height: barH,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    gradient: isHigh ? AppColors.grad : AppColors.gradBar,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  labels[i],
                  style: GoogleFonts.lora(
                    fontSize: 9,
                    color: isHigh ? AppColors.lavDark : AppColors.textLight,
                    fontWeight: isHigh ? FontWeight.w700 : FontWeight.w400,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
