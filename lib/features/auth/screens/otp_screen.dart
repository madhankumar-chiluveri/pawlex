import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/pawlex_colors.dart';
import '../../../core/theme/pawlex_theme.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';

class OtpScreen extends StatefulWidget {
  final String phoneNumber;

  const OtpScreen({super.key, required this.phoneNumber});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());
  final List<TextEditingController> _controllers = List.generate(4, (_) => TextEditingController());
  
  int _timerSeconds = 60;
  Timer? _timer;
  bool _canResend = false;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _startTimer();
    // Auto-focus first digit
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNodes[0].requestFocus();
    });
  }

  void _startTimer() {
    setState(() {
      _timerSeconds = 60;
      _canResend = false;
    });
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_timerSeconds == 0) {
        setState(() {
          _canResend = true;
          _timer?.cancel();
        });
      } else {
        setState(() {
          _timerSeconds--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (var node in _focusNodes) {
      node.dispose();
    }
    for (var ctrl in _controllers) {
      ctrl.dispose();
    }
    super.dispose();
  }

  void _onDigitChanged(int index, String value) {
    if (value.length == 1 && index < 3) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
    
    // Auto-verify if all digits are entered
    String otp = _controllers.map((c) => c.text).join();
    if (otp.length == 4) {
      _verify(otp);
    }
  }

  void _verify(String otp) {
    if (otp.length == 4) {
      FocusManager.instance.primaryFocus?.unfocus();
      context.read<AuthBloc>().add(AuthVerifyOtp(otp));
    } else {
      setState(() {
        _errorMessage = 'Invalid code. Please try again.';
      });
    }
  }


  void _resend() {
    _startTimer();
    context.read<AuthBloc>().add(AuthSendOtp(widget.phoneNumber));
    setState(() {
      _errorMessage = 'Code resent to ${widget.phoneNumber}';
    });
    // Clear fields
    for (var ctrl in _controllers) {
      ctrl.clear();
    }
    _focusNodes[0].requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PawlexColors.bgApp,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(LucideIcons.chevronLeft, color: PawlexColors.textStrong),
          onPressed: () => context.read<AuthBloc>().add(AuthLogout()),
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 16.0, // account for vertical padding (8.0 * 2)
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 16),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: PawlexColors.brandSubtle,
                              borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
                            ),
                            child: const Icon(
                              LucideIcons.shieldAlert,
                              color: PawlexColors.brand,
                              size: 24,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Enter Verification Code',
                          style: Theme.of(context).textTheme.headlineLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'We sent a 4-digit code to ${widget.phoneNumber}. Enter it below.',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: PawlexColors.textSecondary,
                              ),
                        ),
                        const SizedBox(height: 36),
                        // OTP digits row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: List.generate(4, (index) {
                            return SizedBox(
                              width: 64,
                              child: TextFormField(
                                controller: _controllers[index],
                                focusNode: _focusNodes[index],
                                keyboardType: TextInputType.number,
                                textAlign: TextAlign.center,
                                maxLength: 1,
                                onChanged: (val) => _onDigitChanged(index, val),
                                style: PawlexTheme.displayFont.copyWith(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w900,
                                  color: PawlexColors.textStrong,
                                ),
                                decoration: InputDecoration(
                                  counterText: '',
                                  filled: true,
                                  fillColor: PawlexColors.bgSurface,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
                                    borderSide: const BorderSide(color: PawlexColors.border, width: 1.5),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
                                    borderSide: const BorderSide(color: PawlexColors.brand, width: 2.5),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 20),
                        if (_errorMessage.isNotEmpty)
                          Text(
                            _errorMessage,
                            textAlign: TextAlign.center,
                            style: PawlexTheme.sansFont.copyWith(
                              color: _errorMessage.contains('resent') ? PawlexColors.success700 : PawlexColors.danger600,
                              fontWeight: FontWeight.bold,
                              fontSize: 14.5,
                            ),
                          ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 32), // Spacer when keyboard is open
                        // Resend code or timer
                        Center(
                          child: _canResend
                              ? TextButton(
                                  onPressed: _resend,
                                  child: Text(
                                    'Resend code',
                                    style: PawlexTheme.sansFont.copyWith(
                                      color: PawlexColors.brand,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15.0,
                                    ),
                                  ),
                                )
                              : Text(
                                  'Resend code in 0:${_timerSeconds.toString().padLeft(2, '0')}',
                                  style: PawlexTheme.sansFont.copyWith(
                                    color: PawlexColors.textMuted,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15.0,
                                  ),
                                ),
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: () {
                            String otp = _controllers.map((c) => c.text).join();
                            _verify(otp);
                          },
                          child: const Text('Verify Code'),
                        ),
                        const SizedBox(height: 12),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
