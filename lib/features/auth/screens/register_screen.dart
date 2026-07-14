import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/theme/pawlex_colors.dart';
import '../../../core/theme/pawlex_theme.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../models/user_model.dart';

class RegisterScreen extends StatefulWidget {
  final String phoneNumber;

  const RegisterScreen({super.key, required this.phoneNumber});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  PawlexRole _selectedRole = PawlexRole.parent;
  bool _submitted = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      FocusManager.instance.primaryFocus?.unfocus();
      setState(() {
        _submitted = true;
      });
      context.read<AuthBloc>().add(
            AuthRegisterUser(
              name: _nameController.text,
              email: _emailController.text,
              role: _selectedRole,
            ),
          );
    }
  }


  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthUnauthenticated && _submitted) {
          setState(() {
            _submitted = false;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Registration failed. Please try again.'),
              backgroundColor: PawlexColors.danger600,
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: PawlexColors.bgApp,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: PawlexColors.brandSubtle,
                        borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
                      ),
                      child: const Icon(
                        LucideIcons.userPlus,
                        color: PawlexColors.brand,
                        size: 24,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Create Your Profile',
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Set up your details to get started with petcare.',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: PawlexColors.textSecondary,
                        ),
                  ),
                  const SizedBox(height: 28),
                  // Name Field
                  TextFormField(
                    controller: _nameController,
                    keyboardType: TextInputType.name,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      labelText: 'Full Name',
                      hintText: 'Maya R.',
                      prefixIcon: Icon(LucideIcons.user, size: 20),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter your name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  // Email Field
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email Address',
                      hintText: 'maya@example.com',
                      prefixIcon: Icon(LucideIcons.mail, size: 20),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                        return 'Enter a valid email address';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),
                  // Role Label
                  Text(
                    'SELECT YOUR ACCOUNT TYPE',
                    style: PawlexTheme.eyebrowLabel,
                  ),
                  const SizedBox(height: 12),
                  // Role Selection Cards
                  Column(
                    children: [
                      _buildRoleCard(
                        role: PawlexRole.parent,
                        title: 'Pet Parent (Client)',
                        description: 'I want caretakers for my pets & to track visits live.',
                        icon: LucideIcons.footprints,
                      ),
                      const SizedBox(height: 10),
                      _buildRoleCard(
                        role: PawlexRole.caretaker,
                        title: 'Caretaker (Agent)',
                        description: 'I want assignments, session trackers & to track my earnings.',
                        icon: LucideIcons.briefcase,
                      ),
                      const SizedBox(height: 10),
                      _buildRoleCard(
                        role: PawlexRole.admin,
                        title: 'Admin (Operations)',
                        description: 'I want dashboards, caretakers lists & scheduling control.',
                        icon: LucideIcons.layoutDashboard,
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  // Register Button
                  BlocBuilder<AuthBloc, AuthState>(
                    builder: (context, state) {
                      final isLoading = state is AuthLoading;
                      return ElevatedButton(
                        onPressed: isLoading ? null : _submit,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                                'Create Account',
                                style: PawlexTheme.displayFont.copyWith(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRoleCard({
    required PawlexRole role,
    required String title,
    required String description,
    required IconData icon,
  }) {
    bool isSelected = _selectedRole == role;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedRole = role;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: PawlexColors.bgSurface,
          borderRadius: BorderRadius.circular(PawlexTheme.radiusMD),
          border: Border.all(
            color: isSelected ? PawlexColors.brand : PawlexColors.border,
            width: isSelected ? 2.25 : 1.5,
          ),
          boxShadow: isSelected ? PawlexTheme.shadowSM : PawlexTheme.shadowXS,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isSelected ? PawlexColors.brandSubtle : PawlexColors.warm100,
                borderRadius: BorderRadius.circular(PawlexTheme.radiusSM),
              ),
              child: Icon(
                icon,
                color: isSelected ? PawlexColors.brand : PawlexColors.textMuted,
                size: 20,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: PawlexTheme.displayFont.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: PawlexColors.textStrong,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    description,
                    style: PawlexTheme.sansFont.copyWith(
                      fontSize: 12.5,
                      color: PawlexColors.textSecondary,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Container(
                margin: const EdgeInsets.only(top: 2),
                width: 20,
                height: 20,
                decoration: const BoxDecoration(
                  color: PawlexColors.brand,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  LucideIcons.check,
                  color: Colors.white,
                  size: 13,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
