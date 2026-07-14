import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'core/theme/pawlex_colors.dart';
import 'core/theme/pawlex_theme.dart';
import 'core/widgets/pawlex_widgets.dart';
import 'core/widgets/pawlex_loading.dart';
import 'core/widgets/pawlex_feedback.dart';
import 'core/data/mock_db.dart';
import 'core/constants/app_init.dart';
import 'features/auth/models/user_model.dart';
import 'features/auth/bloc/auth_bloc.dart';
import 'features/auth/bloc/auth_event.dart';
import 'features/auth/bloc/auth_state.dart';
import 'features/auth/screens/splash_screen.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/auth/screens/otp_screen.dart';
import 'features/auth/screens/register_screen.dart';
import 'features/parent/bloc/parent_bloc.dart';
import 'features/parent/bloc/parent_event.dart';
import 'features/parent/screens/parent_home.dart';
import 'features/parent/screens/parent_history.dart';
import 'features/parent/screens/parent_pets.dart';
import 'features/parent/screens/parent_book_visit.dart';
import 'features/caretaker/bloc/caretaker_bloc.dart';
import 'features/caretaker/bloc/caretaker_event.dart';
import 'features/caretaker/screens/caretaker_today.dart';
import 'features/caretaker/screens/caretaker_earnings.dart';
import 'features/caretaker/screens/caretaker_map.dart';
import 'features/caretaker/screens/caretaker_jobs.dart';
import 'features/admin/bloc/admin_bloc.dart';
import 'features/admin/screens/admin_dashboard.dart';
import 'features/admin/screens/admin_clients.dart';
import 'features/admin/screens/admin_team.dart';
import 'features/admin/screens/admin_add_visit.dart';
import 'features/admin/screens/admin_assign.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppInit.init();
  runApp(const PawlexApp());
}

class PawlexApp extends StatelessWidget {
  final AuthBloc? authBloc;
  final ParentBloc? parentBloc;
  final CaretakerBloc? caretakerBloc;
  final AdminBloc? adminBloc;

  const PawlexApp({
    super.key,
    this.authBloc,
    this.parentBloc,
    this.caretakerBloc,
    this.adminBloc,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (_) => authBloc ?? AuthBloc()),
        BlocProvider<ParentBloc>(create: (_) => parentBloc ?? ParentBloc()),
        BlocProvider<CaretakerBloc>(create: (_) => caretakerBloc ?? CaretakerBloc()),
        BlocProvider<AdminBloc>(create: (_) => adminBloc ?? AdminBloc()),
      ],
      child: MaterialApp(
        title: 'Pawlex Petcare',
        theme: PawlexTheme.lightTheme,
        debugShowCheckedModeBanner: false,
        home: const AppRouterShell(),
      ),
    );
  }
}

class AppRouterShell extends StatelessWidget {
  const AppRouterShell({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        debugPrint('[AppRouterShell] BUILD → state=${state.runtimeType}');
        if (state is AuthInitial) {
          return const SplashScreen();
        }
        if (state is AuthUnauthenticated) {
          return const LoginScreen();
        }
        if (state is AuthCodeSent) {
          return OtpScreen(phoneNumber: state.phone);
        }
        if (state is AuthNeedsRegistration) {
          return RegisterScreen(phoneNumber: state.phone);
        }
        if (state is AuthAuthenticated) {
          return MainRoleShell(authState: state);
        }

        // Loading fallback
        return const Scaffold(
          backgroundColor: PawlexColors.bgApp,
          body: Center(
            child: CircularProgressIndicator(color: PawlexColors.brand),
          ),
        );
      },
    );
  }
}

class MainRoleShell extends StatefulWidget {
  final AuthAuthenticated authState;

  const MainRoleShell({super.key, required this.authState});

  @override
  State<MainRoleShell> createState() => _MainRoleShellState();
}

class _MainRoleShellState extends State<MainRoleShell> {
  // Local state for bottom nav selection per role
  String _parentTab = 'home';
  String _caretakerTab = 'today';
  String _adminTab = 'dash';

  @override
  Widget build(BuildContext context) {
    final role = widget.authState.activeRole;
    
    debugPrint('[MainRoleShell] BUILD → role=$role, parentTab=$_parentTab');

    List<_PawlexTabPage> tabs;
    String activeId;
    String roleStr;

    if (role == PawlexRole.caretaker) {
      roleStr = 'caretaker';
      activeId = _caretakerTab;
      tabs = _buildCaretakerTabs();
    } else if (role == PawlexRole.admin) {
      roleStr = 'admin';
      activeId = _adminTab;
      tabs = _buildAdminTabs();
    } else {
      roleStr = 'parent';
      activeId = _parentTab;
      tabs = _buildParentTabs();
    }

    return Scaffold(
      backgroundColor: PawlexColors.bgApp,
      resizeToAvoidBottomInset: true,
      extendBody: true,
      body: _AnimatedTabDeck(
        key: ValueKey(roleStr),
        activeId: activeId,
        tabs: tabs,
      ),
      bottomNavigationBar: BottomNavBar(
        role: roleStr,
        activeId: activeId,
        onTap: (tabId) {
          setState(() {
            if (role == PawlexRole.caretaker) {
              _caretakerTab = tabId;
            } else if (role == PawlexRole.admin) {
              _adminTab = tabId;
            } else {
              _parentTab = tabId;
            }
          });
        },
      ),
      floatingActionButton: FloatingDevHelper(
        currentRole: role,
        onRoleChanged: (newRole) {
          context.read<AuthBloc>().add(AuthSwitchRole(newRole));
        },
        onLogout: () {
          context.read<AuthBloc>().add(AuthLogout());
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  // --- TAB SUB-WIDGET GENERATORS ---

  List<_PawlexTabPage> _buildParentTabs() {
    return [
      _PawlexTabPage(
        id: 'home',
        child: ParentHome(
          onViewHistory: () {
            setState(() {
              _parentTab = 'history';
            });
          },
          onViewPets: () {
            setState(() {
              _parentTab = 'pets';
            });
          },
          onBookVisit: () {
            setState(() {
              _parentTab = 'book';
            });
          },
        ),
      ),
      const _PawlexTabPage(id: 'history', child: ParentHistory()),
      const _PawlexTabPage(id: 'pets', child: ParentPets()),
      _PawlexTabPage(id: 'profile', child: _buildProfileTab()),
      _PawlexTabPage(
        id: 'book',
        child: ParentBookVisit(
          onBooked: () {
            setState(() {
              _parentTab = 'history';
            });
          },
        ),
      ),
    ];
  }

  List<_PawlexTabPage> _buildCaretakerTabs() {
    return [
      const _PawlexTabPage(id: 'today', child: CaretakerToday()),
      const _PawlexTabPage(id: 'earn', child: CaretakerEarnings()),
      const _PawlexTabPage(id: 'map', child: CaretakerMap()),
      const _PawlexTabPage(id: 'jobs', child: CaretakerJobs()),
      _PawlexTabPage(id: 'profile', child: _buildProfileTab()),
    ];
  }

  List<_PawlexTabPage> _buildAdminTabs() {
    return [
      const _PawlexTabPage(id: 'dash', child: AdminDashboard()),
      const _PawlexTabPage(id: 'clients', child: AdminClients()),
      _PawlexTabPage(
        id: 'assign',
        child: AdminAssign(
          embedded: true,
          onClose: () {
            setState(() {
              _adminTab = 'dash';
            });
          },
        ),
      ),
      const _PawlexTabPage(id: 'team', child: AdminTeam()),
      _PawlexTabPage(
        id: 'add',
        child: AdminAddVisit(
          onSaved: () {
            setState(() {
              _adminTab = 'dash';
            });
          },
        ),
      ),
    ];
  }


  Widget _buildProfileTab() {
    final authState = context.read<AuthBloc>().state;
    UserProfile? user;
    String activeRoleStr = '';
    if (authState is AuthAuthenticated) {
      user = authState.user;
      activeRoleStr = authState.activeRole.name.toUpperCase();
    }

    return Container(
      color: PawlexColors.bgApp,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.sizeOf(context).height - 48,
            ),
          child: Column(
            children: [
              const SizedBox(height: 20),
              Avatar(label: user?.name.isNotEmpty == true ? user!.name[0] : 'U', size: 84),
              const SizedBox(height: 16),
              Text(
                user?.name ?? 'Maya R.',
                style: PawlexTheme.displayFont.copyWith(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: PawlexColors.textStrong,
                ),
              ),
              Text(
                user?.email ?? 'maya@example.com',
                style: PawlexTheme.sansFont.copyWith(
                  fontSize: 14,
                  color: PawlexColors.textSecondary,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: PawlexColors.brandSubtle,
                  borderRadius: BorderRadius.circular(PawlexTheme.radiusXS),
                ),
                child: Text(
                  'Active Role: $activeRoleStr',
                  style: PawlexTheme.sansFont.copyWith(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: PawlexColors.brandText,
                  ),
                ),
              ),
              const SizedBox(height: 120),
              ElevatedButton(
                onPressed: () {
                  context.read<AuthBloc>().add(AuthLogout());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: PawlexColors.danger500,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 0),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Sign Out'),
              ),
              const SizedBox(height: 12),
            ],
          ),
          ),
        ),
      ),
    );
  }
}

class _PawlexTabPage {
  final String id;
  final Widget child;

  const _PawlexTabPage({
    required this.id,
    required this.child,
  });
}

class _AnimatedTabDeck extends StatefulWidget {
  final String activeId;
  final List<_PawlexTabPage> tabs;

  const _AnimatedTabDeck({
    super.key,
    required this.activeId,
    required this.tabs,
  });

  @override
  State<_AnimatedTabDeck> createState() => _AnimatedTabDeckState();
}

class _AnimatedTabDeckState extends State<_AnimatedTabDeck> {
  String? _previousId;
  int _direction = 1;

  @override
  void didUpdateWidget(covariant _AnimatedTabDeck oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.activeId == widget.activeId) return;

    final oldIndex = _indexFor(oldWidget.activeId, oldWidget.tabs);
    final newIndex = _indexFor(widget.activeId, widget.tabs);
    _previousId = oldWidget.activeId;
    _direction = newIndex >= oldIndex ? 1 : -1;
  }

  int _indexFor(String id, List<_PawlexTabPage> tabs) {
    final index = tabs.indexWhere((tab) => tab.id == id);
    return index < 0 ? 0 : index;
  }

  @override
  Widget build(BuildContext context) {
    final activeIndex = _indexFor(widget.activeId, widget.tabs);

    return Stack(
      children: List.generate(widget.tabs.length, (index) {
        final tab = widget.tabs[index];
        final isActive = tab.id == widget.activeId;
        final wasPrevious = tab.id == _previousId;
        final restingOffset = index < activeIndex ? -0.03 : 0.03;
        final hiddenOffset = wasPrevious ? -0.04 * _direction : restingOffset;

        return IgnorePointer(
          ignoring: !isActive,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            opacity: isActive ? 1.0 : 0.0,
            child: AnimatedSlide(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              offset: Offset(isActive ? 0.0 : hiddenOffset, 0),
              child: TickerMode(
                enabled: isActive,
                child: KeyedSubtree(
                  key: ValueKey(tab.id),
                  child: tab.child,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}

/// Floating Developer Toggle helper for swapping active roles dynamically
class FloatingDevHelper extends StatefulWidget {
  final PawlexRole currentRole;
  final ValueChanged<PawlexRole> onRoleChanged;
  final VoidCallback onLogout;

  const FloatingDevHelper({
    super.key,
    required this.currentRole,
    required this.onRoleChanged,
    required this.onLogout,
  });

  @override
  State<FloatingDevHelper> createState() => _FloatingDevHelperState();
}

class _FloatingDevHelperState extends State<FloatingDevHelper> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    if (!_expanded) {
      return GestureDetector(
        onTap: () {
          setState(() {
            _expanded = true;
          });
        },
        child: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: PawlexColors.brand,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: PawlexColors.brand.withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              )
            ],
          ),
          alignment: Alignment.center,
          child: const Icon(
            LucideIcons.sliders,
            color: Colors.white,
            size: 22,
          ),
        ),
      );
    }

    return Container(
      width: 290,
      decoration: BoxDecoration(
        color: PawlexColors.bgElevated,
        borderRadius: BorderRadius.circular(PawlexTheme.radiusLG),
        boxShadow: PawlexTheme.shadowMD,
        border: Border.all(color: PawlexColors.borderStrong, width: 1.5),
      ),
      padding: const EdgeInsets.all(12.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'PAWLEX SANDBOX',
                style: PawlexTheme.eyebrowLabel.copyWith(
                  fontSize: 10,
                  color: PawlexColors.brandText,
                  fontWeight: FontWeight.w900,
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _expanded = false;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: PawlexColors.warm100,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(LucideIcons.x, size: 14, color: PawlexColors.textMuted),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          
          // Role Swapping
          Text('ACTIVE PREVIEW ROLE', style: PawlexTheme.eyebrowLabel.copyWith(fontSize: 8.5)),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(child: _buildRoleTabButton('Parent', PawlexRole.parent)),
              const SizedBox(width: 4),
              Expanded(child: _buildRoleTabButton('Sitter', PawlexRole.caretaker)),
              const SizedBox(width: 4),
              Expanded(child: _buildRoleTabButton('Admin', PawlexRole.admin)),
            ],
          ),
          const Divider(color: PawlexColors.divider, height: 16.0),

          // API simulation options
          Text('SIMULATE DUMMY API BEHAVIORS', style: PawlexTheme.eyebrowLabel.copyWith(fontSize: 8.5)),
          const SizedBox(height: 4),
          _buildSimToggle(
            label: 'Simulate API Errors',
            sub: 'Throws 500 exceptions',
            value: MockDb.simulateErrors,
            onChanged: (val) {
              setState(() {
                MockDb.simulateErrors = val;
                if (val) MockDb.simulateEmptyStates = false; // Mutually exclusive for better testing
              });
              PawlexFeedback.showToast(
                context, 
                val ? 'API error simulation enabled.' : 'API error simulation disabled.',
                type: val ? 'error' : 'info',
              );
            },
          ),
          _buildSimToggle(
            label: 'Simulate Empty Roster/History',
            sub: 'Returns empty list results',
            value: MockDb.simulateEmptyStates,
            onChanged: (val) {
              setState(() {
                MockDb.simulateEmptyStates = val;
                if (val) MockDb.simulateErrors = false;
              });
              PawlexFeedback.showToast(
                context, 
                val ? 'API empty state simulation enabled.' : 'API empty state simulation disabled.',
                type: 'info',
              );
            },
          ),
          const Divider(color: PawlexColors.divider, height: 16.0),

          // Trigger feedback toasts / notifications
          Text('FEEDBACK & TOAST ALERTS', style: PawlexTheme.eyebrowLabel.copyWith(fontSize: 8.5)),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              _buildFeedbackTriggerBtn(
                label: 'Success Toast',
                icon: LucideIcons.checkCircle,
                color: PawlexColors.success700,
                bgColor: PawlexColors.success50,
                onPressed: () => PawlexFeedback.showToast(
                  context,
                  'Bella is checked in successfully!',
                  type: 'success',
                ),
              ),
              _buildFeedbackTriggerBtn(
                label: 'Error Toast',
                icon: LucideIcons.alertTriangle,
                color: PawlexColors.danger700,
                bgColor: PawlexColors.danger50,
                onPressed: () => PawlexFeedback.showToast(
                  context,
                  'Failed to update walk checklist.',
                  type: 'error',
                ),
              ),
              _buildFeedbackTriggerBtn(
                label: 'Warning Toast',
                icon: LucideIcons.info,
                color: PawlexColors.warning700,
                bgColor: PawlexColors.warning50,
                onPressed: () => PawlexFeedback.showToast(
                  context,
                  'Check-in is required in 10 minutes.',
                  type: 'info',
                ),
              ),
              _buildFeedbackTriggerBtn(
                label: 'Push Dropdown',
                icon: LucideIcons.bell,
                color: PawlexColors.brandText,
                bgColor: PawlexColors.brandSubtle,
                onPressed: () => PawlexFeedback.showPushNotification(
                  context,
                  'Caretaker Update',
                  'Jordan P. updated Milo\'s checklist: Fresh water given.',
                ),
              ),
            ],
          ),
          const Divider(color: PawlexColors.divider, height: 16.0),

          // Trigger simulated loading
          Text('TRIGGER SIMULATED API REQUESTS', style: PawlexTheme.eyebrowLabel.copyWith(fontSize: 8.5)),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: _buildApiCallBtn(
                  label: 'Load History',
                  onPressed: () {
                    context.read<ParentBloc>().add(LoadParentHistory());
                    PawlexFeedback.showToast(context, 'Dispatching API Request...', type: 'info');
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildApiCallBtn(
                  label: 'Load Sitter',
                  onPressed: () {
                    context.read<CaretakerBloc>().add(LoadCaretakerSchedule());
                    PawlexFeedback.showToast(context, 'Syncing Sitter Data...', type: 'info');
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const SizedBox(
                width: 24,
                height: 24,
                child: PawlexLoadingSpinner(size: 20, label: ''),
              ),
              const SizedBox(width: 10),
              Text(
                'Rotating Custom Paw Spinner',
                style: PawlexTheme.sansFont.copyWith(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: PawlexColors.textSecondary,
                ),
              ),
            ],
          ),
          const Divider(color: PawlexColors.divider, height: 16.0),
          GestureDetector(
            onTap: () {
              setState(() {
                _expanded = false;
              });
              widget.onLogout();
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(LucideIcons.logOut, size: 14, color: PawlexColors.danger500),
                const SizedBox(width: 6),
                Text(
                  'LOGOUT PREVIEW',
                  style: PawlexTheme.sansFont.copyWith(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w900,
                    color: PawlexColors.danger500,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildRoleTabButton(String label, PawlexRole role) {
    bool isActive = widget.currentRole == role;
    return InkWell(
      onTap: () {
        widget.onRoleChanged(role);
        // Automatically trigger data loads when changing roles to make preview feel seamless
        if (role == PawlexRole.parent) {
          context.read<ParentBloc>().add(LoadParentHistory());
        } else if (role == PawlexRole.caretaker) {
          context.read<CaretakerBloc>().add(LoadCaretakerSchedule());
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isActive ? PawlexColors.brand : PawlexColors.warm100,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: PawlexTheme.sansFont.copyWith(
            fontSize: 11.5,
            fontWeight: FontWeight.bold,
            color: isActive ? Colors.white : PawlexColors.textSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildSimToggle({
    required String label,
    required String sub,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: PawlexTheme.sansFont.copyWith(
                    fontSize: 12.5,
                    fontWeight: FontWeight.bold,
                    color: PawlexColors.textStrong,
                  ),
                ),
                Text(
                  sub,
                  style: PawlexTheme.sansFont.copyWith(
                    fontSize: 10,
                    color: PawlexColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            activeColor: PawlexColors.brand,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildFeedbackTriggerBtn({
    required String label,
    required IconData icon,
    required Color color,
    required Color bgColor,
    required VoidCallback onPressed,
  }) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 12, color: color),
            const SizedBox(width: 4),
            Text(
              label,
              style: PawlexTheme.sansFont.copyWith(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildApiCallBtn({
    required String label,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 8),
        minimumSize: Size.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }
}
