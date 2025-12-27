import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/detection_model.dart';
import '../../providers/detection_provider.dart';

class HistoryDetailScreen extends StatelessWidget {
  final String detectionId;

  const HistoryDetailScreen({super.key, required this.detectionId});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final detectionProvider = context.read<DetectionProvider>();
    final detection = detectionProvider.getDetectionById(detectionId);

    if (detection == null) {
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.pop(),
          ),
        ),
        body: const Center(child: Text('Deteksi tidak ditemukan')),
      );
    }

    Color riskColor;
    IconData riskIcon;
    String riskDescription;

    switch (detection.riskLevel) {
      case RiskLevel.low:
        riskColor = AppColors.lowRisk;
        riskIcon = Icons.check_circle;
        riskDescription =
            'Konten borderline seperti pakaian minim, thumbnail suggestive, atau gambar yang tidak eksplisit.';
        break;
      case RiskLevel.medium:
        riskColor = AppColors.mediumRisk;
        riskIcon = Icons.warning;
        riskDescription =
            'Pose sensual, pakaian sangat terbuka, konten suggestive yang hampir eksplisit.';
        break;
      case RiskLevel.high:
        riskColor = AppColors.highRisk;
        riskIcon = Icons.dangerous;
        riskDescription =
            'Nudity, aktivitas seksual, konten eksplisit dalam bentuk gambar/video.';
        break;
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text('Detail Deteksi'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // App Info Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: riskColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: riskColor.withValues(alpha: 0.3)),
              ),
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: riskColor.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        detection.appIcon,
                        style: const TextStyle(fontSize: 40),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    detection.appName,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: riskColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(riskIcon, color: Colors.white, size: 18),
                        const SizedBox(width: 8),
                        Text(
                          detection.riskLevelText,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Risk Description
            _buildInfoSection(
              context,
              'Kriteria Risiko',
              riskDescription,
              Icons.info_outline,
              riskColor,
              isDark,
            ),

            const SizedBox(height: 16),

            // Timestamp
            _buildDetailRow(
              context,
              'Waktu Deteksi',
              _formatDateTime(detection.timestamp),
              Icons.access_time,
              isDark,
            ),

            const SizedBox(height: 12),

            // Action Taken
            _buildDetailRow(
              context,
              'Aksi Sistem',
              detection.actionText,
              Icons.gavel,
              isDark,
            ),

            const SizedBox(height: 12),

            // Duration (if available)
            if (detection.duration != null)
              _buildDetailRow(
                context,
                'Durasi Paparan',
                '${detection.duration} detik',
                Icons.timer,
                isDark,
              ),

            const SizedBox(height: 24),

            // CBT Intervention Section
            _buildCbtSection(context, detection.riskLevel, isDark),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection(
    BuildContext context,
    String title,
    String content,
    IconData icon,
    Color color,
    bool isDark,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.cardLight,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(content, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }

  Widget _buildDetailRow(
    BuildContext context,
    String label,
    String value,
    IconData icon,
    bool isDark,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.cardLight,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 4),
              Text(
                value,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCbtSection(
    BuildContext context,
    RiskLevel riskLevel,
    bool isDark,
  ) {
    String trigger, psycho, behavioral;

    switch (riskLevel) {
      case RiskLevel.low:
        trigger =
            'Sepertinya kamu melihat konten yang agak sensitif. Kadang thumbnail atau gambar tertentu bisa memicu rasa penasaran tanpa disadari.';
        psycho =
            'Konten seperti ini bisa mengganggu fokus dan membentuk kebiasaan scrolling yang impulsif.';
        behavioral =
            'Coba lanjutkan ke aktivitas lain yang kamu rencanakan. Kamu bisa alihkan ke aplikasi belajar atau musik santai.';
        break;
      case RiskLevel.medium:
        trigger =
            'Kamu sedang terpapar konten yang memicu dorongan visual. Situasi ini sering muncul tanpa disengaja dari rekomendasi aplikasi.';
        psycho =
            'Konten semi-pornografi dapat memperkuat kebiasaan menonton berulang dan memengaruhi kontrol diri.';
        behavioral =
            'Ambil jeda sebentar. Tutup aplikasi ini atau buka sesuatu yang lebih aman.';
        break;
      case RiskLevel.high:
        trigger =
            'Sistem mendeteksi konten pornografi eksplisit. Situasi seperti ini sering memicu dorongan kuat dan pola konsumsi impulsif.';
        psycho =
            'Paparan pornografi berulang dapat memengaruhi regulasi emosi, mengubah pola pikir tentang relasi, dan memicu kebiasaan adiktif.';
        behavioral =
            'Konten ini diblokir untuk melindungi kamu. Lakukan deep breathing 30 detik atau gunakan bantuan CBT chatbot.';
        break;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Intervensi CBT', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        _buildCbtCard(
          context,
          '🧩 Trigger Identification',
          trigger,
          Colors.blue,
          isDark,
        ),
        const SizedBox(height: 12),
        _buildCbtCard(
          context,
          '📘 Psychoeducation',
          psycho,
          Colors.purple,
          isDark,
        ),
        const SizedBox(height: 12),
        _buildCbtCard(
          context,
          '⚡ Behavioral Activation',
          behavioral,
          Colors.orange,
          isDark,
        ),
      ],
    );
  }

  Widget _buildCbtCard(
    BuildContext context,
    String title,
    String content,
    Color color,
    bool isDark,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontWeight: FontWeight.w600, color: color),
          ),
          const SizedBox(height: 8),
          Text(content, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    final months = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];

    return '${dateTime.day} ${months[dateTime.month - 1]} ${dateTime.year}, '
        '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }
}
