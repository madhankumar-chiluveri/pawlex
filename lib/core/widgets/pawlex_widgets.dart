import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/pawlex_colors.dart';
import '../theme/pawlex_theme.dart';

/// Reusable Lucide Icon Wrapper
class PawlexIcon extends StatelessWidget {
  final IconData icon;
  final double size;
  final Color? color;
  final double strokeWidth;

  const PawlexIcon(
    this.icon, {
    super.key,
    this.size = 20,
    this.color,
    this.strokeWidth = 2.25,
  });

  @override
  Widget build(BuildContext context) {
    return Icon(
      icon,
      size: size,
      color: color ?? PawlexColors.text,
      // Note: standard Icon does not easily let us set custom strokeWidth without CustomPainter,
      // but standard material IconData rendering fits Lucide very well.
    );
  }
}

/// Avatar Widget
/// [kind] can be '' (teal), 'gold', 'ink'
class Avatar extends StatelessWidget {
  final String label;
  final String kind;
  final double size;
  final bool sq;

  const Avatar({
    super.key,
    required this.label,
    this.kind = '',
    this.size = 44,
    this.sq = false,
  });

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;

    if (kind == 'gold') {
      bg = PawlexColors.gold200;
      fg = PawlexColors.gold950;
    } else if (kind == 'ink') {
      bg = PawlexColors.warm950;
      fg = PawlexColors.warm50;
    } else {
      bg = PawlexColors.brandSubtle;
      fg = PawlexColors.brandText;
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(sq ? PawlexTheme.radiusSM : size / 2),
        border: Border.all(
          color: kind == 'ink' ? Colors.transparent : PawlexColors.border,
          width: 1.0,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        label.toUpperCase(),
        style: PawlexTheme.displayFont.copyWith(
          fontSize: size * 0.42,
          fontWeight: FontWeight.w900,
          color: fg,
        ),
      ),
    );
  }
}

/// PetPhoto Widget
/// Loads a pet image from network, or defaults to hatch placeholder
class PetPhoto extends StatelessWidget {
  final double size;
  final double radius;
  final String? url;

  const PetPhoto({
    super.key,
    this.size = 56,
    this.radius = 14,
    this.url,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        color: PawlexColors.warm100,
        border: Border.all(color: PawlexColors.border, width: 1.0),
      ),
      clipBehavior: Clip.antiAlias,
      child: url != null && url!.isNotEmpty
          ? Image.network(
              url!,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(
                  child: SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: PawlexColors.brand.withOpacity(0.5),
                    ),
                  ),
                );
              },
            )
          : _buildPlaceholder(),
    );
  }

  Widget _buildPlaceholder() {
    return CustomPaint(
      painter: HatchPainter(),
      child: Center(
        child: PawlexIcon(
          LucideIcons.image,
          size: math.max(14.0, size * 0.35),
          color: PawlexColors.warm400,
        ),
      ),
    );
  }
}

/// Accessible, animated tap wrapper for card-like custom controls.
class PawlexTapSurface extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final BorderRadius borderRadius;
  final String? semanticLabel;
  final bool selected;
  final EdgeInsetsGeometry padding;
  final bool enableScale;

  const PawlexTapSurface({
    super.key,
    required this.child,
    required this.onTap,
    required this.borderRadius,
    this.semanticLabel,
    this.selected = false,
    this.padding = EdgeInsets.zero,
    this.enableScale = true,
  });

  @override
  State<PawlexTapSurface> createState() => _PawlexTapSurfaceState();
}

class _PawlexTapSurfaceState extends State<PawlexTapSurface> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (widget.onTap == null || _pressed == value) return;
    setState(() {
      _pressed = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: widget.onTap != null,
      selected: widget.selected,
      label: widget.semanticLabel,
      child: AnimatedScale(
        scale: widget.enableScale && _pressed ? 0.985 : 1.0,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOutCubic,
        child: Material(
          color: Colors.transparent,
          borderRadius: widget.borderRadius,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: widget.onTap,
            onTapDown: (_) => _setPressed(true),
            onTapUp: (_) => _setPressed(false),
            onTapCancel: () => _setPressed(false),
            borderRadius: widget.borderRadius,
            splashColor: PawlexColors.brand.withOpacity(0.08),
            highlightColor: PawlexColors.brand.withOpacity(0.04),
            child: Padding(
              padding: widget.padding,
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}

/// Consistent 44x44 icon action with optional unread dot.
class PawlexIconAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final bool hasBadge;
  final Color backgroundColor;
  final Color foregroundColor;

  const PawlexIconAction({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.hasBadge = false,
    this.backgroundColor = PawlexColors.bgSurface,
    this.foregroundColor = PawlexColors.text,
  });

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(PawlexTheme.radiusMD);

    return SizedBox(
      width: 44,
      height: 44,
      child: Tooltip(
        message: label,
        child: PawlexTapSurface(
          onTap: onPressed,
          borderRadius: borderRadius,
          semanticLabel: label,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: borderRadius,
              border: Border.all(color: PawlexColors.border, width: 1.0),
              boxShadow: PawlexTheme.shadowXS,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(icon, size: 20, color: foregroundColor),
                if (hasBadge)
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: PawlexColors.danger500,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Hatch Line Painter for Placeholder
class HatchPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = PawlexColors.warm200.withOpacity(0.5)
      ..strokeWidth = 1.5;

    // Draw simple diagonal hatch lines
    double spacing = 8.0;
    for (double i = -size.height; i < size.width; i += spacing) {
      canvas.drawLine(
        Offset(i, 0),
        Offset(i + size.height, size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// StatusBadge Widget
/// Represents 'requested', 'assigned', 'progress', 'completed', 'cancelled'
class StatusBadge extends StatefulWidget {
  final String status;

  const StatusBadge({
    super.key,
    required this.status,
  });

  @override
  State<StatusBadge> createState() => _StatusBadgeState();
}

class _StatusBadgeState extends State<StatusBadge> with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    Color dotColor;
    String text;
    bool shouldPulse = false;

    switch (widget.status) {
      case 'assigned':
        bg = PawlexColors.teal50;
        fg = PawlexColors.teal700;
        dotColor = PawlexColors.teal600;
        text = 'Assigned';
        break;
      case 'progress':
        bg = PawlexColors.gold100;
        fg = PawlexColors.gold800;
        dotColor = PawlexColors.gold600;
        text = 'In progress';
        shouldPulse = true;
        break;
      case 'completed':
        bg = PawlexColors.success50;
        fg = PawlexColors.success700;
        dotColor = PawlexColors.success600;
        text = 'Completed';
        break;
      case 'cancelled':
        bg = PawlexColors.danger50;
        fg = PawlexColors.danger700;
        dotColor = PawlexColors.danger600;
        text = 'Cancelled';
        break;
      case 'requested':
      default:
        bg = PawlexColors.warm100;
        fg = PawlexColors.warm600;
        dotColor = PawlexColors.warm400;
        text = 'Requested';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(PawlexTheme.radiusSM),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          shouldPulse
              ? ScaleTransition(
                  scale: Tween<double>(begin: 0.8, end: 1.25).animate(
                    CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
                  ),
                  child: Container(
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: dotColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                )
              : Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: dotColor,
                    shape: BoxShape.circle,
                  ),
                ),
          const SizedBox(width: 6),
          Text(
            text,
            style: PawlexTheme.sansFont.copyWith(
              fontSize: 12.0,
              fontWeight: FontWeight.bold,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}

/// Clickable Star Rating Widget
class StarsRating extends StatelessWidget {
  final double value;
  final double size;
  final ValueChanged<int>? onRatingChanged;

  const StarsRating({
    super.key,
    this.value = 5,
    this.size = 14,
    this.onRatingChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        final starIndex = index + 1;
        final isFilled = starIndex <= value.round();
        return GestureDetector(
          onTap: onRatingChanged != null ? () => onRatingChanged!(starIndex) : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 1.0),
            child: Icon(
              isFilled ? LucideIcons.star : LucideIcons.star,
              size: size,
              color: isFilled ? PawlexColors.gold500 : PawlexColors.warm300,
            ),
          ),
        );
      }),
    );
  }
}

/// Animated Map Route Widget using CustomPainter
class AnimatedMapRoute extends StatefulWidget {
  final double progress;

  const AnimatedMapRoute({
    super.key,
    required this.progress,
  });

  @override
  State<AnimatedMapRoute> createState() => _AnimatedMapRouteState();
}

class _AnimatedMapRouteState extends State<AnimatedMapRoute> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _animation = Tween<double>(begin: 0.0, end: widget.progress).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutQuint),
    );
    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant AnimatedMapRoute oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.progress != widget.progress) {
      _animation = Tween<double>(begin: _animation.value, end: widget.progress).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOutQuint),
      );
      _controller.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return CustomPaint(
          painter: MapPainter(_animation.value),
          child: Container(),
        );
      },
    );
  }
}

class MapPainter extends CustomPainter {
  final double progress;

  MapPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    // 1. Draw Grid Background (sleek grid lines)
    final gridPaint = Paint()
      ..color = PawlexColors.teal100.withOpacity(0.4)
      ..strokeWidth = 1.0;

    double gridSpacing = 40.0;
    for (double x = 0; x < size.width; x += gridSpacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += gridSpacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // 2. Draw Walk Route Path (Cubic Bezier curve matching JSX)
    final path = Path();
    // Anchor coordinates adjusted to size
    final p0 = Offset(size.width * 0.1, size.height * 0.85);
    final p1 = Offset(size.width * 0.25, size.height * 0.6);
    final p2 = Offset(size.width * 0.2, size.height * 0.45);
    final p3 = Offset(size.width * 0.38, size.height * 0.4);
    final p4 = Offset(size.width * 0.65, size.height * 0.5);
    final p5 = Offset(size.width * 0.72, size.height * 0.3);
    final p6 = Offset(size.width * 0.88, size.height * 0.22);
    final p7 = Offset(size.width * 0.92, size.height * 0.16);

    path.moveTo(p0.dx, p0.dy);
    path.cubicTo(p1.dx, p1.dy, p2.dx, p2.dy, p3.dx, p3.dy);
    path.cubicTo(p4.dx, p4.dy, p5.dx, p5.dy, p6.dx, p6.dy);
    path.lineTo(p7.dx, p7.dy);

    // Dotted base path (planned route)
    final dottedPaint = Paint()
      ..color = PawlexColors.warm300
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.5
      ..strokeCap = StrokeCap.round;

    _drawDashedPath(canvas, path, dottedPaint, 4.0, 10.0);

    // Active walked path (Teal line representing progress)
    if (progress > 0.0) {
      final walkedPaint = Paint()
        ..color = PawlexColors.teal600
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5.0
        ..strokeCap = StrokeCap.round;

      _drawSolidProgressPath(canvas, path, walkedPaint, progress);
    }
  }

  // Draw dashed line effect
  void _drawDashedPath(Canvas canvas, Path path, Paint paint, double dashWidth, double dashSpace) {
    final PathMetrics pathMetrics = path.computeMetrics();
    for (PathMetric metric in pathMetrics) {
      double distance = 0.0;
      while (distance < metric.length) {
        final double length = math.min(dashWidth, metric.length - distance);
        canvas.drawPath(metric.extractPath(distance, distance + length), paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  // Extract part of path based on progress
  void _drawSolidProgressPath(Canvas canvas, Path path, Paint paint, double progress) {
    final PathMetrics pathMetrics = path.computeMetrics();
    for (PathMetric metric in pathMetrics) {
      final double extractLength = metric.length * progress;
      canvas.drawPath(metric.extractPath(0.0, extractLength), paint);
    }
  }

  @override
  bool shouldRepaint(covariant MapPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

class _BottomNavItemData {
  final String id;
  final IconData icon;
  final String label;
  final bool isPrimary;

  const _BottomNavItemData({
    required this.id,
    required this.icon,
    required this.label,
    this.isPrimary = false,
  });
}

/// Premium floating bottom navigation with animated icon feedback.
class BottomNavBar extends StatelessWidget {
  final String role;
  final String activeId;
  final ValueChanged<String> onTap;

  const BottomNavBar({
    super.key,
    required this.role,
    required this.activeId,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final items = _getItems();

    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(12, 0, 12, 10),
      child: SizedBox(
        height: 76,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(PawlexTheme.radius2XL),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: PawlexColors.bgSurface.withOpacity(0.94),
                borderRadius: BorderRadius.circular(PawlexTheme.radius2XL),
                border: Border.all(color: PawlexColors.borderStrong, width: 1.0),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF382A1C).withOpacity(0.13),
                    blurRadius: 28,
                    offset: const Offset(0, 10),
                    spreadRadius: -10,
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
                child: Row(
                  children: items.map((item) {
                    final isSelected = activeId == item.id;
                    return Expanded(
                      child: item.isPrimary
                          ? _BottomNavPrimaryItem(
                              item: item,
                              isSelected: isSelected,
                              onTap: () => onTap(item.id),
                            )
                          : _BottomNavItem(
                              item: item,
                              isSelected: isSelected,
                              onTap: () => onTap(item.id),
                            ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<_BottomNavItemData> _getItems() {
    switch (role) {
      case 'caretaker':
        return const [
          _BottomNavItemData(id: 'today', icon: LucideIcons.calendarCheck, label: 'Today'),
          _BottomNavItemData(id: 'map', icon: LucideIcons.mapPin, label: 'Map'),
          _BottomNavItemData(id: 'jobs', icon: LucideIcons.listTodo, label: 'Jobs'),
          _BottomNavItemData(id: 'earn', icon: LucideIcons.wallet, label: 'Earnings'),
          _BottomNavItemData(id: 'profile', icon: LucideIcons.user, label: 'Me'),
        ];
      case 'admin':
        return const [
          _BottomNavItemData(id: 'dash', icon: LucideIcons.layoutDashboard, label: 'Dash'),
          _BottomNavItemData(id: 'assign', icon: LucideIcons.userCheck, label: 'Assign'),
          _BottomNavItemData(id: 'add', icon: LucideIcons.plus, label: 'Add', isPrimary: true),
          _BottomNavItemData(id: 'clients', icon: LucideIcons.users, label: 'Clients'),
          _BottomNavItemData(id: 'team', icon: LucideIcons.briefcase, label: 'Team'),
        ];
      case 'parent':
      default:
        return const [
          _BottomNavItemData(id: 'home', icon: LucideIcons.home, label: 'Home'),
          _BottomNavItemData(id: 'pets', icon: LucideIcons.footprints, label: 'Pets'),
          _BottomNavItemData(id: 'book', icon: LucideIcons.plus, label: 'Book', isPrimary: true),
          _BottomNavItemData(id: 'history', icon: LucideIcons.clock, label: 'History'),
          _BottomNavItemData(id: 'profile', icon: LucideIcons.user, label: 'Account'),
        ];
    }
  }
}

class _BottomNavItem extends StatelessWidget {
  final _BottomNavItemData item;
  final bool isSelected;
  final VoidCallback onTap;

  const _BottomNavItem({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(22);

    return PawlexTapSurface(
      onTap: onTap,
      selected: isSelected,
      borderRadius: borderRadius,
      semanticLabel: item.label,
      enableScale: false,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
        height: 56,
        margin: const EdgeInsets.symmetric(horizontal: 2),
        padding: const EdgeInsets.symmetric(horizontal: 3),
        decoration: BoxDecoration(
          color: isSelected ? PawlexColors.brandSubtle : Colors.transparent,
          borderRadius: borderRadius,
          border: Border.all(
            color: isSelected ? PawlexColors.teal200 : Colors.transparent,
            width: 1.0,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedScale(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutBack,
              scale: isSelected ? 1.08 : 1.0,
              child: Icon(
                item.icon,
                size: 21,
                color: isSelected ? PawlexColors.brand : PawlexColors.textMuted,
              ),
            ),
            const SizedBox(height: 3),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              style: PawlexTheme.sansFont.copyWith(
                fontSize: 10.5,
                height: 1.0,
                fontWeight: isSelected ? FontWeight.w900 : FontWeight.w700,
                color: isSelected ? PawlexColors.brandText : PawlexColors.textMuted,
              ),
              child: Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomNavPrimaryItem extends StatelessWidget {
  final _BottomNavItemData item;
  final bool isSelected;
  final VoidCallback onTap;

  const _BottomNavPrimaryItem({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Tooltip(
        message: item.label,
        child: Semantics(
          button: true,
          selected: isSelected,
          label: item.label,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onTap,
            child: AnimatedScale(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutBack,
              scale: isSelected ? 1.08 : 1.0,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 240),
                curve: Curves.easeOutCubic,
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: isSelected ? PawlexColors.accent : PawlexColors.brand,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: (isSelected ? PawlexColors.accent : PawlexColors.brand).withOpacity(0.28),
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: AnimatedRotation(
                  turns: isSelected ? 0.125 : 0.0,
                  duration: const Duration(milliseconds: 240),
                  curve: Curves.easeOutCubic,
                  child: Icon(
                    item.icon,
                    color: isSelected ? PawlexColors.textOnAccent : Colors.white,
                    size: 25,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
