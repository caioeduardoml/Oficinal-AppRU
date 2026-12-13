import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

abstract final class AppColors {
  static const Color background = Color(0xFF1A1A1A);
  static const Color surface = Color(0xFF222222);
  static const Color surfaceVariant = Color(0xFF2C2C2C);
  static const Color utfprYellow = Color(0xFFF4C744);
  static const Color utfprYellowDark = Color(0xFFE5B63E);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B0B0);
  static const Color textOnYellow = Color(0xFF1A1A1A);
  static const Color statusBlue = Color(0xFF29B6F6);
  static const Color badgeBrown = Color(0xFF4A3B1C);
}

abstract final class AppTheme {
  static ThemeData get darkTheme {
    const baseTextTheme = Typography.whiteMountainView;

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.utfprYellow,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.utfprYellow,
        secondary: AppColors.utfprYellowDark,
        surface: AppColors.surface,
        onPrimary: AppColors.textOnYellow,
        onSecondary: AppColors.textOnYellow,
        onSurface: AppColors.textPrimary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.textPrimary),
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          systemNavigationBarColor: AppColors.surface,
          systemNavigationBarIconBrightness: Brightness.light,
        ),
      ),
      textTheme: baseTextTheme.copyWith(
        headlineMedium: const TextStyle(
          fontFamily: 'Roboto',
          fontSize: 22,
          fontWeight: FontWeight.w800,
          color: AppColors.textPrimary,
          letterSpacing: 0.4,
        ),
        titleLarge: const TextStyle(
          fontFamily: 'Roboto',
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
          letterSpacing: 0.2,
        ),
        titleMedium: const TextStyle(
          fontFamily: 'Roboto',
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
        bodyLarge: const TextStyle(
          fontFamily: 'Roboto',
          fontSize: 15,
          fontWeight: FontWeight.w400,
          color: AppColors.textPrimary,
        ),
        bodyMedium: const TextStyle(
          fontFamily: 'Roboto',
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.textSecondary,
        ),
        labelLarge: const TextStyle(
          fontFamily: 'Roboto',
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.utfprYellow,
        foregroundColor: AppColors.textOnYellow,
        elevation: 4,
      ),
    );
  }
}

class UtfprAppBar extends StatelessWidget implements PreferredSizeWidget {
  const UtfprAppBar({
    super.key,
    this.showBackButton = false,
    this.actions,
  });

  final bool showBackButton;
  final List<Widget>? actions;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: showBackButton,
      title: const UtfprLogoTitle(),
      actions: actions,
    );
  }
}

class UtfprLogoTitle extends StatelessWidget {
  const UtfprLogoTitle({super.key});

  @override
  Widget build(BuildContext context) {
    const baseStyle = TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w900,
      letterSpacing: 1.5,
      height: 1.0,
    );

    return RichText(
      text: const TextSpan(
        style: baseStyle,
        children: [
          TextSpan(
            text: 'UT',
            style: TextStyle(color: AppColors.textPrimary),
          ),
          TextSpan(
            text: 'F',
            style: TextStyle(color: AppColors.utfprYellow),
          ),
          TextSpan(
            text: 'PR',
            style: TextStyle(color: AppColors.textPrimary),
          ),
        ],
      ),
    );
  }
}

class UtfprPatternBackground extends StatelessWidget {
  const UtfprPatternBackground({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.background,
      child: CustomPaint(
        painter: const EducationalPatternPainter(),
        child: child,
      ),
    );
  }
}

class EducationalPatternPainter extends CustomPainter {
  const EducationalPatternPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final strokePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.035)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    const double step = 88.0;
    int row = 0;

    for (double y = 24; y < size.height + step; y += step) {
      int col = 0;
      final double xOffset = (row.isOdd) ? step / 2 : 0;

      for (double x = 24 + xOffset; x < size.width + step; x += step) {
        final int iconType = (row + col) % 3;
        canvas.save();
        canvas.translate(x, y);
        canvas.rotate(-math.pi / 14);

        switch (iconType) {
          case 0:
            _drawPencil(canvas, strokePaint);
          case 1:
            _drawGlobe(canvas, strokePaint);
          default:
            _drawRuler(canvas, strokePaint);
        }

        canvas.restore();
        col++;
      }
      row++;
    }
  }

  void _drawPencil(Canvas canvas, Paint paint) {
    final body = Rect.fromCenter(center: Offset.zero, width: 8, height: 22);
    canvas.drawRect(body, paint);

    final tip = Path()
      ..moveTo(-4, 11)
      ..lineTo(0, 17)
      ..lineTo(4, 11);
    canvas.drawPath(tip, paint);

    canvas.drawLine(const Offset(-4, -7), const Offset(4, -7), paint);
  }

  void _drawGlobe(Canvas canvas, Paint paint) {
    const double radius = 11.0;
    canvas.drawCircle(Offset.zero, radius, paint);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset.zero,
        width: radius * 1.1,
        height: radius * 2,
      ),
      paint,
    );
    canvas.drawLine(
      const Offset(-radius, 0),
      const Offset(radius, 0),
      paint,
    );
    canvas.drawLine(
      const Offset(-radius * 0.85, -radius * 0.5),
      const Offset(radius * 0.85, -radius * 0.5),
      paint,
    );
    canvas.drawLine(
      const Offset(-radius * 0.85, radius * 0.5),
      const Offset(radius * 0.85, radius * 0.5),
      paint,
    );
  }

  void _drawRuler(Canvas canvas, Paint paint) {
    final rect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset.zero, width: 26, height: 10),
      const Radius.circular(2),
    );
    canvas.drawRRect(rect, paint);

    for (double tickX = -9; tickX <= 9; tickX += 4.5) {
      final double tickHeight = (tickX == 0) ? 5.0 : 3.0;
      canvas.drawLine(
        Offset(tickX, -5),
        Offset(tickX, -5 + tickHeight),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
