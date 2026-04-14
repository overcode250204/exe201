import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../data/mock_data.dart';
import '../../widgets/common_widgets.dart';

class MomChatScreen extends StatefulWidget {
  const MomChatScreen({super.key});
  @override
  State<MomChatScreen> createState() => _MomChatScreenState();
}

class _MomChatScreenState extends State<MomChatScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tab;
  final List<Map<String, String>> _msgs = [
    {'from': 'bot', 'text': 'Xin chào mẹ! 💜 Mình là AI Happabi. Mẹ đang cần hỗ trợ gì — sức khoẻ mẹ sau sinh, chăm sóc bé hay tìm điều dưỡng?'}
  ];
  final _inputCtrl = TextEditingController();
  final _scroll = ScrollController();
  bool _typing = false;

  static const Map<String, String> _replies = {
    'triệu chứng': 'Sau sinh, mẹ thường gặp:\n\n🩸 Sản dịch ra 4–6 tuần\n🤱 Căng tức ngực khi sữa về\n💧 Đổ mồ hôi nhiều ban đêm\n😔 Baby blues 3–5 ngày đầu\n🩹 Đau vết mổ/vết may 2–4 tuần\n\n⚠️ Cần gặp bác sĩ nếu: sốt >38.5°C, vết thương mưng mủ.',
    'bú': 'Cách kiểm tra bé bú đủ:\n\n✅ Tã ướt 6–8 lần/ngày\n✅ Bé tăng 150–200g/tuần\n✅ Bé tươi tỉnh, da hồng hào\n✅ Sau bú ngủ thỏa mãn 1–2 tiếng\n\n🍼 Số lần bú: 8–12 lần/ngày (cứ 2–3 tiếng/lần).',
    'tắc tia': 'Xử lý tắc tia sữa:\n\n1️⃣ Chườm ấm 10–15 phút trước bú\n2️⃣ Massage nhẹ từ ngoài → trong → đầu ti\n3️⃣ Cho bé bú đúng tư thế\n4️⃣ Bắt đầu bú bên bị tắc trước\n5️⃣ Chườm lạnh sau bú 10 phút\n\n⚠️ Sau 24h không đỡ → cần điều dưỡng ngay!',
    'vàng da': 'Vàng da sinh lý (bình thường):\n✅ Xuất hiện ngày 2–3, hết trước ngày 14\n✅ Chỉ vàng ở mặt và ngực\n✅ Bé vẫn bú tốt, tỉnh táo\n\n🚨 Vàng da bệnh lý - đi khám ngay:\n❌ Xuất hiện <24 giờ sau sinh\n❌ Vàng lan xuống bụng, tay, chân\n❌ Kèm bú kém, li bì',
    'khi nào': '🚨 Đưa bé đến viện NGAY khi:\n\n• Sốt >38°C (bé <2 tháng)\n• Thở nhanh >60 lần/phút\n• Da tím tái, lạnh toàn thân\n• Bỏ bú hoàn toàn >4 tiếng\n• Li bì, không tỉnh khi gọi\n• Co giật\n• Rốn chảy máu, mưng mủ\n\nGọi 115 nếu khẩn cấp!',
  };

  static const List<String> _quickReplies = [
    'Triệu chứng sau sinh thường gặp',
    'Bé bú đủ chưa?',
    'Tắc tia sữa phải làm gì?',
    'Vàng da sơ sinh có nguy hiểm?',
    'Khi nào nên đưa bé khám?',
  ];

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tab.dispose();
    _inputCtrl.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _send([String? preset]) {
    final text = preset ?? _inputCtrl.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _msgs.add({'from': 'user', 'text': text});
      _inputCtrl.clear();
      _typing = true;
    });
    _scrollToBottom();

    Future.delayed(const Duration(milliseconds: 1100), () {
      final key = _replies.keys.firstWhere(
        (k) => text.toLowerCase().contains(k),
        orElse: () => '',
      );
      setState(() {
        _msgs.add({
          'from': 'bot',
          'text': key.isNotEmpty
              ? _replies[key]!
              : 'Mình hiểu rồi! Để tư vấn chính xác hơn, hãy chia sẻ thêm về tình trạng cụ thể nhé 💜',
        });
        _typing = false;
      });
      _scrollToBottom();
    });
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text('Chat & AI Hỗ trợ'),
        automaticallyImplyLeading: false,
        bottom: TabBar(
          controller: _tab,
          indicatorColor: AppColors.lavDark,
          labelColor: AppColors.lavDark,
          unselectedLabelColor: AppColors.textLight,
          labelStyle: GoogleFonts.lora(fontSize: 13, fontWeight: FontWeight.w700),
          tabs: const [
            Tab(text: '🤖 AI Hỗ trợ'),
            Tab(text: '👩‍⚕️ Điều dưỡng'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tab,
        children: [_buildAIChat(), _buildNurseList()],
      ),
    );
  }

  Widget _buildAIChat() {
    return Column(children: [
      // Chat header
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: const BoxDecoration(gradient: AppColors.grad),
        child: Row(children: [
          Container(
            width: 42, height: 42,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Text('🤖', style: TextStyle(fontSize: 20)),
          ),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Happabi AI Assistant',
                style: GoogleFonts.playfairDisplay(
                  fontWeight: FontWeight.w800, color: Colors.white, fontSize: 15,
                )),
            Row(children: [
              Container(width: 6, height: 6,
                  decoration: const BoxDecoration(color: AppColors.online, shape: BoxShape.circle)),
              const SizedBox(width: 5),
              Text('Luôn sẵn sàng hỗ trợ 24/7',
                  style: GoogleFonts.lora(fontSize: 11, color: Colors.white70)),
            ]),
          ]),
        ]),
      ),

      // Messages
      Expanded(
        child: ListView.builder(
          controller: _scroll,
          padding: const EdgeInsets.all(16),
          itemCount: _msgs.length + (_typing ? 1 : 0),
          itemBuilder: (_, i) {
            if (i == _msgs.length) return _TypingIndicator();
            final m = _msgs[i];
            final isUser = m['from'] == 'user';
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (!isUser) ...[
                    Container(
                      width: 28, height: 28,
                      decoration: const BoxDecoration(gradient: AppColors.grad, shape: BoxShape.circle),
                      alignment: Alignment.center,
                      child: const Text('🌸', style: TextStyle(fontSize: 13)),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Flexible(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
                      decoration: BoxDecoration(
                        gradient: isUser ? AppColors.grad : null,
                        color: isUser ? null : Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(18),
                          topRight: const Radius.circular(18),
                          bottomLeft: Radius.circular(isUser ? 18 : 4),
                          bottomRight: Radius.circular(isUser ? 4 : 18),
                        ),
                        boxShadow: isUser
                            ? [BoxShadow(color: AppColors.lavAcc.withOpacity(0.3), blurRadius: 12)]
                            : [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
                      ),
                      child: Text(m['text']!,
                          style: GoogleFonts.lora(
                            fontSize: 13.5,
                            color: isUser ? Colors.white : AppColors.textDark,
                            height: 1.6,
                          )),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),

      // Quick replies
      SizedBox(
        height: 40,
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          scrollDirection: Axis.horizontal,
          itemCount: _quickReplies.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (_, i) => GestureDetector(
            onTap: () => _send(_quickReplies[i]),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.lav1,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.lav2),
              ),
              child: Text(_quickReplies[i],
                  style: GoogleFonts.lora(
                    fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.lavDark,
                  )),
            ),
          ),
        ),
      ),
      const SizedBox(height: 10),

      // Input
      Padding(
        padding: EdgeInsets.only(
          left: 16, right: 16, bottom: MediaQuery.of(context).viewInsets.bottom + 12,
        ),
        child: Row(children: [
          Expanded(
            child: TextField(
              controller: _inputCtrl,
              onSubmitted: (_) => _send(),
              decoration: const InputDecoration(hintText: 'Hỏi về sức khoẻ mẹ & bé...'),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: _send,
            child: Container(
              width: 46, height: 46,
              decoration: const BoxDecoration(gradient: AppColors.grad, shape: BoxShape.circle),
              alignment: Alignment.center,
              child: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
            ),
          ),
        ]),
      ),
    ]);
  }

  Widget _buildNurseList() {
    final nurses = MockData.nurses.where((n) => n.available).take(3).toList();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ...nurses.map((n) => Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: AppCard(
            child: Column(children: [
              Row(children: [
                Stack(children: [
                  GradientAvatar(initials: n.avatar, size: 52),
                  Positioned(
                    bottom: 2, right: 2,
                    child: Container(
                      width: 12, height: 12,
                      decoration: BoxDecoration(
                        color: AppColors.online,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
                ]),
                const SizedBox(width: 12),
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(n.name,
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.textDark,
                        )),
                    Text(n.title,
                        style: GoogleFonts.lora(fontSize: 12, color: AppColors.textLight)),
                    StarRating(rating: n.rating, size: 11),
                  ],
                )),
                AppBtn(label: '💬 Nhắn tin', variant: BtnVariant.grad, small: true),
              ]),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.lav1,
                  borderRadius: BorderRadius.circular(10),
                  border: Border(left: BorderSide(color: AppColors.lavAcc, width: 3)),
                ),
                child: Text(
                  '💬 "${n.bio.substring(0, n.bio.length.clamp(0, 80))}..."',
                  style: GoogleFonts.lora(
                    fontSize: 12.5, color: AppColors.textMid, fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ]),
          ),
        )),
        AppCard(
          color: AppColors.dark,
          child: Text(
            'Muốn chat với điều dưỡng đã đặt lịch? Vào phần Đơn của tôi và chọn "Liên hệ".',
            style: GoogleFonts.lora(fontSize: 13, color: Colors.white60, height: 1.6),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

class _TypingIndicator extends StatefulWidget {
  @override
  State<_TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<_TypingIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))
      ..repeat();
  }
  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(children: [
        Container(
          width: 28, height: 28,
          decoration: const BoxDecoration(gradient: AppColors.grad, shape: BoxShape.circle),
          alignment: Alignment.center,
          child: const Text('🌸', style: TextStyle(fontSize: 13)),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
          ),
          child: AnimatedBuilder(
            animation: _ctrl,
            builder: (_, __) => Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(3, (i) {
                final offset = ((_ctrl.value * 3 - i) % 1.0).clamp(0.0, 1.0);
                final scale = 1.0 + 0.5 * (offset < 0.5 ? offset * 2 : (1 - offset) * 2);
                return Transform.scale(
                  scale: scale,
                  child: Container(
                    width: 7, height: 7,
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    decoration: const BoxDecoration(
                      color: AppColors.lavAcc, shape: BoxShape.circle,
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ]),
    );
  }
}
