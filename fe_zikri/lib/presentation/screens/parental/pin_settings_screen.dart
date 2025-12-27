import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../providers/parental_provider.dart';

class PinSettingsScreen extends StatefulWidget {
  const PinSettingsScreen({super.key});

  @override
  State<PinSettingsScreen> createState() => _PinSettingsScreenState();
}

class _PinSettingsScreenState extends State<PinSettingsScreen> {
  final _currentPinController = TextEditingController();
  final _newPinController = TextEditingController();
  final _confirmPinController = TextEditingController();

  bool _showCurrentPin = false;
  bool _showNewPin = false;
  bool _showConfirmPin = false;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _currentPinController.dispose();
    _newPinController.dispose();
    _confirmPinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final parentalProvider = context.watch<ParentalProvider>();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text('Pengaturan PIN'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Info Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF7C3AED), Color(0xFF2563EB)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.lock,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'PIN Parental Control',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'PIN digunakan untuk mengamankan pengaturan parental control. Pastikan PIN tidak diketahui oleh anak.',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // PIN Status
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? AppColors.cardDark : AppColors.cardLight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: parentalProvider.hasPin
                          ? AppColors.lowRisk.withValues(alpha: 0.1)
                          : AppColors.mediumRisk.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      parentalProvider.hasPin
                          ? Icons.check_circle
                          : Icons.warning,
                      color: parentalProvider.hasPin
                          ? AppColors.lowRisk
                          : AppColors.mediumRisk,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          parentalProvider.hasPin
                              ? 'PIN Aktif'
                              : 'PIN Belum Diatur',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          parentalProvider.hasPin
                              ? 'PIN parental control sudah diatur'
                              : 'Atur PIN untuk mengaktifkan parental control',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Form Section
            Text(
              parentalProvider.hasPin ? 'Ubah PIN' : 'Buat PIN Baru',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),

            if (_errorMessage != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: AppColors.highRisk.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.highRisk.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.error_outline,
                      color: AppColors.highRisk,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _errorMessage!,
                        style: const TextStyle(color: AppColors.highRisk),
                      ),
                    ),
                  ],
                ),
              ),

            // Current PIN (only if PIN exists)
            if (parentalProvider.hasPin) ...[
              _buildPinField(
                controller: _currentPinController,
                label: 'PIN Saat Ini',
                hint: 'Masukkan PIN saat ini',
                showPin: _showCurrentPin,
                onToggleVisibility: () =>
                    setState(() => _showCurrentPin = !_showCurrentPin),
                isDark: isDark,
              ),
              const SizedBox(height: 16),
            ],

            // New PIN
            _buildPinField(
              controller: _newPinController,
              label: 'PIN Baru',
              hint: 'Masukkan 6 digit PIN',
              showPin: _showNewPin,
              onToggleVisibility: () =>
                  setState(() => _showNewPin = !_showNewPin),
              isDark: isDark,
            ),
            const SizedBox(height: 16),

            // Confirm PIN
            _buildPinField(
              controller: _confirmPinController,
              label: 'Konfirmasi PIN',
              hint: 'Masukkan ulang PIN',
              showPin: _showConfirmPin,
              onToggleVisibility: () =>
                  setState(() => _showConfirmPin = !_showConfirmPin),
              isDark: isDark,
            ),

            const SizedBox(height: 16),

            // PIN Guidelines
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: 18,
                        color: isDark
                            ? AppColors.primaryDark
                            : AppColors.primaryLight,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Panduan PIN',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? AppColors.primaryDark
                              : AppColors.primaryLight,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildGuideline('Gunakan 6 digit angka', isDark),
                  _buildGuideline(
                    'Hindari tanggal lahir atau angka berurutan',
                    isDark,
                  ),
                  _buildGuideline('Jangan bagikan PIN kepada anak', isDark),
                  _buildGuideline('Ubah PIN secara berkala', isDark),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Save Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _savePin,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation(Colors.white),
                        ),
                      )
                    : const Text(
                        'Simpan PIN',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 16),

            // Remove PIN (only if PIN exists)
            if (parentalProvider.hasPin)
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => _showRemovePinDialog(context),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    foregroundColor: AppColors.highRisk,
                    side: const BorderSide(color: AppColors.highRisk),
                  ),
                  child: const Text(
                    'Hapus PIN',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPinField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required bool showPin,
    required VoidCallback onToggleVisibility,
    required bool isDark,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: !showPin,
          keyboardType: TextInputType.number,
          maxLength: 6,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(
            hintText: hint,
            counterText: '',
            prefixIcon: const Icon(Icons.pin),
            suffixIcon: IconButton(
              icon: Icon(showPin ? Icons.visibility_off : Icons.visibility),
              onPressed: onToggleVisibility,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            filled: true,
            fillColor: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
          ),
        ),
      ],
    );
  }

  Widget _buildGuideline(String text, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(Icons.check_circle, size: 16, color: AppColors.lowRisk),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }

  Future<void> _savePin() async {
    final parentalProvider = context.read<ParentalProvider>();

    // Validate current PIN if exists
    if (parentalProvider.hasPin) {
      if (_currentPinController.text.isEmpty) {
        setState(() => _errorMessage = 'Masukkan PIN saat ini');
        return;
      }
      if (!parentalProvider.verifyPin(_currentPinController.text)) {
        setState(() => _errorMessage = 'PIN saat ini salah');
        return;
      }
    }

    // Validate new PIN
    if (_newPinController.text.length != 6) {
      setState(() => _errorMessage = 'PIN harus 6 digit');
      return;
    }

    // Validate confirm PIN
    if (_newPinController.text != _confirmPinController.text) {
      setState(() => _errorMessage = 'Konfirmasi PIN tidak cocok');
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    await parentalProvider.setPin(_newPinController.text);

    setState(() => _isLoading = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.white),
              const SizedBox(width: 8),
              Text(
                parentalProvider.hasPin
                    ? 'PIN berhasil diubah'
                    : 'PIN berhasil disimpan',
              ),
            ],
          ),
          backgroundColor: AppColors.lowRisk,
        ),
      );

      _currentPinController.clear();
      _newPinController.clear();
      _confirmPinController.clear();
    }
  }

  void _showRemovePinDialog(BuildContext context) {
    final pinController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.warning, color: AppColors.highRisk),
            SizedBox(width: 8),
            Text('Hapus PIN'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Masukkan PIN saat ini untuk mengkonfirmasi penghapusan:',
            ),
            const SizedBox(height: 16),
            TextField(
              controller: pinController,
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 6,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                hintText: 'Masukkan PIN',
                counterText: '',
                prefixIcon: const Icon(Icons.pin),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () async {
              final parentalProvider = context.read<ParentalProvider>();
              if (parentalProvider.verifyPin(pinController.text)) {
                await parentalProvider.removePin();
                if (context.mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.white),
                          SizedBox(width: 8),
                          Text('PIN berhasil dihapus'),
                        ],
                      ),
                      backgroundColor: AppColors.lowRisk,
                    ),
                  );
                }
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('PIN salah'),
                    backgroundColor: AppColors.highRisk,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.highRisk,
            ),
            child: const Text('Hapus', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
