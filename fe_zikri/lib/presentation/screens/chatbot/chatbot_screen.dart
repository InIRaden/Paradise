import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];
  bool _isTyping = false;

  @override
  void initState() {
    super.initState();
    // Add welcome message
    _messages.add(
      ChatMessage(
        message: AppStrings.chatbotWelcome,
        isBot: true,
        timestamp: DateTime.now(),
      ),
    );
    _messages.add(
      ChatMessage(
        message:
            'Aku bisa membantu kamu untuk:\n• Memahami pola konsumsi konten\n• Memberikan tips mengelola dorongan\n• Menganalisis tren deteksi\n• Mini-counseling berbasis CBT\n\nAda yang bisa aku bantu?',
        isBot: true,
        timestamp: DateTime.now(),
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(
        ChatMessage(message: text, isBot: false, timestamp: DateTime.now()),
      );
      _messageController.clear();
      _isTyping = true;
    });

    _scrollToBottom();

    // Simulate bot response
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          _isTyping = false;
          _messages.add(
            ChatMessage(
              message: _getBotResponse(text),
              isBot: true,
              timestamp: DateTime.now(),
            ),
          );
        });
        _scrollToBottom();
      }
    });
  }

  String _getBotResponse(String message) {
    final lowerMessage = message.toLowerCase();

    if (lowerMessage.contains('youtube') ||
        lowerMessage.contains('terdeteksi')) {
      return 'Dari data kamu, YouTube terdeteksi beberapa kali minggu ini. Ini biasanya dari thumbnail video suggestive di recommendation feed.\n\nBeberapa trigger yang bisa kamu waspadai:\n• Scroll feed tanpa tujuan spesifik\n• Waktu bosan (sore & malam)\n• Setelah stres dari aktivitas lain\n\nCoba strategi ini:\n✓ Set tujuan spesifik sebelum buka YouTube\n✓ Gunakan Search langsung, hindari feed\n✓ Aktifkan Restricted Mode di settings';
    }

    if (lowerMessage.contains('dorongan') ||
        lowerMessage.contains('kuat') ||
        lowerMessage.contains('sulit')) {
      return 'Aku paham perasaan kamu. Ketika dorongan terasa kuat, coba teknik STOP:\n\n🛑 S - Stop: Berhenti sejenak, jangan langsung bereaksi\n🤔 T - Think: Pikirkan konsekuensi jangka panjang\n👀 O - Observe: Perhatikan sensasi tubuh tanpa menghakimi\n🚶 P - Proceed: Lakukan aktivitas alternatif\n\nCoba deep breathing 4-7-8:\n• Tarik napas 4 detik\n• Tahan 7 detik\n• Hembuskan 8 detik\n\nUlangi 3-4 kali. Bagaimana perasaanmu sekarang?';
    }

    if (lowerMessage.contains('tren') ||
        lowerMessage.contains('statistik') ||
        lowerMessage.contains('minggu')) {
      return 'Berdasarkan data minggu ini:\n\n📊 Tren Deteksi:\n• Total deteksi: 8 kali\n• High Risk: 2 (25%)\n• Medium Risk: 3 (37.5%)\n• Low Risk: 3 (37.5%)\n\n📱 Aplikasi Paling Sering:\n1. YouTube - 3 deteksi\n2. Twitter - 2 deteksi\n3. Instagram - 2 deteksi\n\n⏰ Waktu Paling Rentan:\n• Malam (20:00-23:00): 5 deteksi\n\nRekomendasi: Kurangi penggunaan device di malam hari, atau aktifkan mode tidur lebih awal.';
    }

    if (lowerMessage.contains('tips') ||
        lowerMessage.contains('saran') ||
        lowerMessage.contains('bantu')) {
      return 'Berikut beberapa tips yang bisa membantu:\n\n1️⃣ Kenali Trigger\nCatat situasi yang memicu: bosan, stres, sendirian, atau waktu tertentu.\n\n2️⃣ Buat Rencana Alternatif\nSiapkan aktivitas pengganti: olahraga, main game, belajar, atau hubungi teman.\n\n3️⃣ Batasi Akses\nGunakan fitur Screen Time, aktifkan Restricted Mode, atau gunakan app blocker.\n\n4️⃣ Mindfulness\nLatih perhatian penuh saat menggunakan device. Tanyakan: "Apa tujuanku sekarang?"\n\n5️⃣ Cari Dukungan\nJika kesulitan, berbicara dengan orang terpercaya bisa sangat membantu.\n\nMau aku jelaskan lebih detail tentang salah satunya?';
    }

    return 'Terima kasih sudah berbagi! Aku di sini untuk membantu kamu.\n\nKamu bisa bertanya tentang:\n• Tren deteksi mingguan\n• Tips mengelola dorongan\n• Teknik relaksasi\n• Cara kerja monitoring\n\nAtau ceritakan apa yang kamu rasakan, aku akan coba memberikan perspektif yang membantu. 💙';
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.psychology,
                color: Colors.white,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  AppStrings.chatbot,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                Text(
                  _isTyping ? 'Sedang mengetik...' : 'Online',
                  style: TextStyle(
                    fontSize: 12,
                    color: _isTyping
                        ? AppColors.warningLight
                        : AppColors.lowRisk,
                    fontWeight: FontWeight.normal,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Chat Messages
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _messages.length && _isTyping) {
                  return _buildTypingIndicator(isDark);
                }
                return _buildMessageBubble(_messages[index], isDark);
              },
            ),
          ),

          // Input Area
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      decoration: InputDecoration(
                        hintText: AppStrings.typeMessage,
                        filled: true,
                        fillColor: isDark
                            ? AppColors.cardDark
                            : AppColors.cardLight,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                      ),
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  GestureDetector(
                    onTap: _sendMessage,
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: const Icon(Icons.send, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessage message, bool isDark) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: 12,
        left: message.isBot ? 0 : 50,
        right: message.isBot ? 50 : 0,
      ),
      child: Row(
        mainAxisAlignment: message.isBot
            ? MainAxisAlignment.start
            : MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (message.isBot) ...[
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.psychology,
                color: Colors.white,
                size: 18,
              ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: message.isBot
                    ? (isDark ? AppColors.cardDark : AppColors.cardLight)
                    : (isDark ? AppColors.primaryDark : AppColors.primaryLight),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(20),
                  topRight: const Radius.circular(20),
                  bottomLeft: Radius.circular(message.isBot ? 4 : 20),
                  bottomRight: Radius.circular(message.isBot ? 20 : 4),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                message.message,
                style: TextStyle(
                  color: message.isBot
                      ? (isDark
                            ? AppColors.textPrimaryDark
                            : AppColors.textPrimaryLight)
                      : Colors.white,
                  height: 1.4,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypingIndicator(bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.psychology, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: isDark ? AppColors.cardDark : AppColors.cardLight,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
                bottomLeft: Radius.circular(4),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildDot(0),
                const SizedBox(width: 4),
                _buildDot(1),
                const SizedBox(width: 4),
                _buildDot(2),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDot(int index) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 600 + (index * 200)),
      builder: (context, value, child) {
        return Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: AppColors.primaryLight.withValues(
              alpha: 0.3 + (value * 0.7),
            ),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      },
    );
  }
}

class ChatMessage {
  final String message;
  final bool isBot;
  final DateTime timestamp;

  ChatMessage({
    required this.message,
    required this.isBot,
    required this.timestamp,
  });
}
