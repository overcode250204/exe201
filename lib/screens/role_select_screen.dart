import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import 'mom/mom_nav.dart';
import 'nurse/nurse_nav.dart';
import 'admin/admin_nav.dart';

class RoleSelectScreen extends StatefulWidget {
  const RoleSelectScreen({super.key});

  @override
  State<RoleSelectScreen> createState() => _RoleSelectScreenState();
}

class _RoleSelectScreenState extends State<RoleSelectScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide = Tween(begin: const Offset(0, 0.12), end: Offset.zero)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _navigate(String role) {
    Widget dest = switch (role) {
      'nurse' => const NurseNav(),
      'admin'  => const AdminNav(),
      _        => const MomNav(),
    };
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => dest),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.grad),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fade,
            child: SlideTransition(
              position: _slide,
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  children: [
                    const SizedBox(height: 32),
                    // Logo
                    Container(
                      width: 72, height: 72,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      alignment: Alignment.center,
                      child: const Text('🌸', style: TextStyle(fontSize: 38)),
                    ),
                    const SizedBox(height: 18),
                    Text('Happabi',
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 40, fontWeight: FontWeight.w900,
                          color: Colors.white,
                        )),
                    const SizedBox(height: 8),
                    Text(
                      'Nền tảng chăm sóc mẹ & bé sau sinh',
                      style: GoogleFonts.lora(
                        fontSize: 14, color: Colors.white.withOpacity(0.8),
                      ),
                    ),
                    const SizedBox(height: 52),
                    Text(
                      'Bạn là ai?',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 22, fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 24),

                    _RoleCard(
                      emoji: '🤱',
                      title: 'Mẹ bỉm sữa',
                      subtitle: 'Tìm & đặt lịch điều dưỡng hậu sản',
                      onTap: () => _navigate('mom'),
                    ),
                    const SizedBox(height: 14),
                    _RoleCard(
                      emoji: '👩‍⚕️',
                      title: 'Điều dưỡng',
                      subtitle: 'Quản lý lịch, ca và thu nhập của bạn',
                      onTap: () => _navigate('nurse'),
                    ),
                    const SizedBox(height: 14),
                    _RoleCard(
                      emoji: '🛡️',
                      title: 'Admin',
                      subtitle: 'Quản lý nền tảng Happabi',
                      onTap: () => _navigate('admin'),
                      dark: true,
                    ),

                    const Spacer(),
                    Text(
                      'Happabi © 2025 · Phiên bản 1.0',
                      style: GoogleFonts.lora(
                        fontSize: 11, color: Colors.white.withOpacity(0.4),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatefulWidget {
  final String emoji;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool dark;

  const _RoleCard({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.dark = false,
  });

  @override
  State<_RoleCard> createState() => _RoleCardState();
}

class _RoleCardState extends State<_RoleCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) { setState(() => _pressed = false); widget.onTap(); },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          decoration: BoxDecoration(
            color: widget.dark
                ? AppColors.dark
                : Colors.white.withOpacity(0.18),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withOpacity(widget.dark ? 0.1 : 0.3),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 52, height: 52,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(widget.dark ? 0.08 : 0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: Text(widget.emoji, style: const TextStyle(fontSize: 26)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.title,
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 17, fontWeight: FontWeight.w800,
                          color: Colors.white,
                        )),
                    const SizedBox(height: 3),
                    Text(widget.subtitle,
                        style: GoogleFonts.lora(
                          fontSize: 12.5,
                          color: Colors.white.withOpacity(0.72),
                        )),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded,
                  color: Colors.white, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}
