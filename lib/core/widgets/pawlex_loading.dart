import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/pawlex_colors.dart';

class PawlexLoadingSpinner extends StatefulWidget {
  final double size;
  final String label;

  const PawlexLoadingSpinner({
    super.key,
    this.size = 64,
    this.label = 'Loading...',
  });

  @override
  State<PawlexLoadingSpinner> createState() => _PawlexLoadingSpinnerState();
}

class _PawlexLoadingSpinnerState extends State<PawlexLoadingSpinner>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        RotationTransition(
          turns: _controller,
          child: CustomPaint(
            size: Size(widget.size, widget.size),
            painter: _PawLoadingPainter(),
          ),
        ),
        if (widget.label.isNotEmpty) ...[
          const SizedBox(height: 14),
          Text(
            widget.label,
            style: TextStyle(
              fontFamily: 'Nunito Sans',
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: PawlexColors.textSecondary,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ],
    );
  }
}

class _PawLoadingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // 1. Draw Outer Spinner Arc
    final arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        colors: [
          PawlexColors.brand.withOpacity(0.0),
          PawlexColors.brand,
        ],
        stops: const [0.2, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: radius));

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - 3),
      -math.pi / 2,
      math.pi * 1.5,
      false,
      arcPaint,
    );

    // 2. Draw Paw Icon inside (static or rotating with sweep)
    // Adjust layout for center
    final pawScale = size.width / 48.0; // scale reference
    final pawPaint = Paint()..color = PawlexColors.brand;
    final pawCenter = center + Offset(0, 4.75 * pawScale);

    // Draw 4 circular toe pads
    // Toe 1 (Left-most)
    canvas.drawOval(
      Rect.fromCenter(
        center: pawCenter + Offset(-9 * pawScale, -8 * pawScale),
        width: 6 * pawScale,
        height: 8 * pawScale,
      ),
      pawPaint,
    );
    // Toe 2 (Middle-left)
    canvas.drawOval(
      Rect.fromCenter(
        center: pawCenter + Offset(-3.5 * pawScale, -13 * pawScale),
        width: 6.5 * pawScale,
        height: 9 * pawScale,
      ),
      pawPaint,
    );
    // Toe 3 (Middle-right)
    canvas.drawOval(
      Rect.fromCenter(
        center: pawCenter + Offset(3.5 * pawScale, -13 * pawScale),
        width: 6.5 * pawScale,
        height: 9 * pawScale,
      ),
      pawPaint,
    );
    // Toe 4 (Right-most)
    canvas.drawOval(
      Rect.fromCenter(
        center: pawCenter + Offset(9 * pawScale, -8 * pawScale),
        width: 6 * pawScale,
        height: 8 * pawScale,
      ),
      pawPaint,
    );

    // Draw Main Center Pad (curved bean shape)
    final padPath = Path();
    final padCenter = pawCenter + Offset(0, 3 * pawScale);
    padPath.moveTo(padCenter.dx - 8 * pawScale, padCenter.dy + 3 * pawScale);
    padPath.quadraticBezierTo(
      padCenter.dx - 12 * pawScale,
      padCenter.dy - 3 * pawScale,
      padCenter.dx - 6 * pawScale,
      padCenter.dy - 5 * pawScale,
    );
    padPath.quadraticBezierTo(
      padCenter.dx,
      padCenter.dy - 8 * pawScale,
      padCenter.dx + 6 * pawScale,
      padCenter.dy - 5 * pawScale,
    );
    padPath.quadraticBezierTo(
      padCenter.dx + 12 * pawScale,
      padCenter.dy - 3 * pawScale,
      padCenter.dx + 8 * pawScale,
      padCenter.dy + 3 * pawScale,
    );
    padPath.quadraticBezierTo(
      padCenter.dx,
      padCenter.dy + 7 * pawScale,
      padCenter.dx - 8 * pawScale,
      padCenter.dy + 3 * pawScale,
    );
    canvas.drawPath(padPath, pawPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
