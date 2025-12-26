import 'package:flutter/material.dart';
import '../../config/app_theme.dart';

enum PINMode { setup, verify, change }

class PINScreen extends StatefulWidget {
  final PINMode mode;
  final VoidCallback onSuccess;

  const PINScreen({
    super.key,
    required this.mode,
    required this.onSuccess,
  });

  @override
  State<PINScreen> createState() => _PINScreenState();
}

class _PINScreenState extends State<PINScreen> {
  final List<int> _pin = [];
  final int _pinLength = 6;
  List<int>? _confirmPin;
  int _attemptCount = 0;
  final int _maxAttempts = 3;

  String get _title {
    switch (widget.mode) {
      case PINMode.setup:
        return _confirmPin == null ? 'Create PIN' : 'Confirm PIN';
      case PINMode.verify:
        return 'Enter PIN';
      case PINMode.change:
        return 'Enter Current PIN';
    }
  }

  String get _subtitle {
    switch (widget.mode) {
      case PINMode.setup:
        return _confirmPin == null
            ? 'Set a $_pinLength-digit PIN for security'
            : 'Re-enter your PIN to confirm';
      case PINMode.verify:
        return 'Enter your PIN to continue';
      case PINMode.change:
        return 'Enter your current PIN first';
    }
  }

  void _onNumberTap(int number) {
    if (_pin.length < _pinLength) {
      setState(() {
        _pin.add(number);
      });

      if (_pin.length == _pinLength) {
        _handlePINComplete();
      }
    }
  }

  void _onBackspace() {
    if (_pin.isNotEmpty) {
      setState(() {
        _pin.removeLast();
      });
    }
  }

  void _handlePINComplete() {
    if (widget.mode == PINMode.setup) {
      if (_confirmPin == null) {
        // First PIN entry - ask for confirmation
        setState(() {
          _confirmPin = List.from(_pin);
          _pin.clear();
        });
      } else {
        // Confirm PIN
        if (_pinsMatch()) {
          // Success!
          _showSuccessAndNavigate('PIN created successfully!');
        } else {
          // Mismatch
          _showError('PINs do not match. Please try again.');
          setState(() {
            _confirmPin = null;
            _pin.clear();
          });
        }
      }
    } else if (widget.mode == PINMode.verify) {
      // Dummy verification (in real app, check against stored PIN)
      if (_verifyPIN()) {
        _showSuccessAndNavigate('PIN verified!');
      } else {
        _attemptCount++;
        if (_attemptCount >= _maxAttempts) {
          _showError('Too many attempts. Please try again later.');
          Navigator.of(context).pop();
        } else {
          _showError('Incorrect PIN. ${_maxAttempts - _attemptCount} attempts remaining.');
          setState(() {
            _pin.clear();
          });
        }
      }
    }
  }

  bool _pinsMatch() {
    if (_confirmPin == null) return false;
    if (_pin.length != _confirmPin!.length) return false;
    for (int i = 0; i < _pin.length; i++) {
      if (_pin[i] != _confirmPin![i]) return false;
    }
    return true;
  }

  bool _verifyPIN() {
    // Dummy verification - in real app check against stored PIN
    // For demo, accept any 6-digit PIN
    return _pin.length == _pinLength;
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
      ),
    );
  }

  void _showSuccessAndNavigate(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.success,
      ),
    );
    Future.delayed(const Duration(milliseconds: 500), () {
      widget.onSuccess();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Security PIN'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Icon
              Container(
                padding: const EdgeInsets.all(AppSpacing.xl),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.lock_outline,
                  size: 64,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              // Title
              Text(
                _title,
                style: AppTypography.displaySmall.copyWith(
                  color: isDark ? AppColors.darkTextPrimary : AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: AppSpacing.sm),

              // Subtitle
              Text(
                _subtitle,
                style: AppTypography.bodyMedium.copyWith(
                  color: isDark ? AppColors.darkTextSecondary : AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: AppSpacing.xxl),

              // PIN Dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _pinLength,
                  (index) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: _PINDot(isFilled: index < _pin.length),
                  ),
                ),
              ),

              const SizedBox(height: AppSpacing.xxl),

              // Number Pad
              _NumberPad(
                onNumberTap: _onNumberTap,
                onBackspace: _onBackspace,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PINDot extends StatelessWidget {
  final bool isFilled;

  const _PINDot({required this.isFilled});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 16,
      height: 16,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isFilled ? AppColors.primary : Colors.transparent,
        border: Border.all(
          color: AppColors.primary,
          width: 2,
        ),
      ),
    );
  }
}

class _NumberPad extends StatelessWidget {
  final Function(int) onNumberTap;
  final VoidCallback onBackspace;

  const _NumberPad({
    required this.onNumberTap,
    required this.onBackspace,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildRow([1, 2, 3]),
        const SizedBox(height: AppSpacing.md),
        _buildRow([4, 5, 6]),
        const SizedBox(height: AppSpacing.md),
        _buildRow([7, 8, 9]),
        const SizedBox(height: AppSpacing.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(width: 80), // Spacer
            _NumberButton(
              number: 0,
              onTap: () => onNumberTap(0),
            ),
            SizedBox(
              width: 80,
              child: IconButton(
                onPressed: onBackspace,
                icon: const Icon(Icons.backspace_outlined),
                color: AppColors.textPrimary,
                iconSize: 28,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRow(List<int> numbers) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: numbers.map((number) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: _NumberButton(
            number: number,
            onTap: () => onNumberTap(number),
          ),
        );
      }).toList(),
    );
  }
}

class _NumberButton extends StatelessWidget {
  final int number;
  final VoidCallback onTap;

  const _NumberButton({
    required this.number,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(40),
        child: Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.primary.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Center(
            child: Text(
              number.toString(),
              style: AppTypography.displaySmall.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
