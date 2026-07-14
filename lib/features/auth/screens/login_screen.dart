import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/pawlex_colors.dart';
import '../../../core/theme/pawlex_theme.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      FocusManager.instance.primaryFocus?.unfocus();
      final phone = '+1 ${_phoneController.text}';
      context.read<AuthBloc>().add(AuthSendOtp(phone));
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PawlexColors.bgApp,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 48.0, // account for vertical padding (24.0 * 2)
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 24),
                          // Icon Header
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: PawlexColors.brandSubtle,
                                borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
                              ),
                              child: const Icon(
                                LucideIcons.phone,
                                color: PawlexColors.brand,
                                size: 24,
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          // Heading
                          Text(
                            'Welcome to Pawlex',
                            style: Theme.of(context).textTheme.headlineLarge,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Enter your mobile number to check in or sign up.',
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  color: PawlexColors.textSecondary,
                                ),
                          ),
                          const SizedBox(height: 32),
                          // Phone Input Row
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Mock Country Selector
                              Container(
                                height: 54,
                                padding: const EdgeInsets.symmetric(horizontal: 14),
                                decoration: BoxDecoration(
                                  color: PawlexColors.bgSurface,
                                  borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
                                  border: Border.all(color: PawlexColors.border, width: 1.5),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  '🇺🇸  +1',
                                  style: PawlexTheme.sansFont.copyWith(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: PawlexColors.textStrong,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              // Input Field
                              Expanded(
                                child: TextFormField(
                                  controller: _phoneController,
                                  keyboardType: TextInputType.phone,
                                  style: PawlexTheme.displayFont.copyWith(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.5,
                                    color: PawlexColors.textStrong,
                                  ),
                                  decoration: const InputDecoration(
                                    hintText: '(555) 000-0000',
                                    counterText: '',
                                  ),
                                  maxLength: 10,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter phone number';
                                    }
                                    if (value.length < 10) {
                                      return 'Enter a valid 10-digit number';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 32), // Spacer when keyboard is open
                          // Continue Button
                          ElevatedButton(
                            onPressed: _submit,
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Continue',
                                  style: PawlexTheme.displayFont.copyWith(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Icon(LucideIcons.arrowRight, size: 18),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'By continuing, you agree to receive SMS codes for verification.',
                            textAlign: TextAlign.center,
                            style: PawlexTheme.sansFont.copyWith(
                              fontSize: 12.0,
                              color: PawlexColors.textMuted,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
