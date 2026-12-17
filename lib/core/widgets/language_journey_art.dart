import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Original programmatic art for this app's language-journey identity:
/// a globe inside a speech bubble, dashed travel routes, sound waves,
/// writing lines and band-score rings. No official logos or artwork.
class SpeechGlobe extends StatelessWidget {
  const SpeechGlobe({super.key, this.size = 150, this.dark = false});
  final double size;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size * 0.92,
      child: CustomPaint(painter: _SpeechGlobePainter(dark: dark)),
    );
  }
}

class _SpeechGlobePainter extends CustomPainter {
  _SpeechGlobePainter({required this.dark});
  final bool dark;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    // Speech bubble with a tail at the lower start side.
    final bubble = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.04, h * 0.03, w * 0.92, h * 0.78),
      Radius.circular(w * 0.24),
    );
    canvas.drawRRect(
      bubble,
      Paint()..color = dark ? Colors.white : AppColors.paleSky,
    );
    final tail = Path()
      ..moveTo(w * 0.24, h * 0.78)
      ..lineTo(w * 0.20, h * 0.98)
      ..lineTo(w * 0.44, h * 0.79)
      ..close();
    canvas.drawPath(
      tail,
      Paint()..color = dark ? Colors.white : AppColors.paleSky,
    );

    final center = Offset(w * 0.50, h * 0.42);
    final r = w * 0.30;
    canvas.drawCircle(center, r, Paint()..color = AppColors.sky);
    canvas.drawCircle(
      center,
      r,
      Paint()
        ..color = AppColors.ocean
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.022,
    );
    final line = Paint()
      ..color = Colors.white.withValues(alpha: 0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.016;
    // Meridians and parallels.
    for (final f in [-0.62, 0.0, 0.62]) {
      canvas.drawOval(
        Rect.fromCenter(
          center: center,
          width: r * 2 * (1 - f.abs() * 0.72),
          height: r * 2,
        ),
        line,
      );
    }
    for (final f in [-0.52, 0.0, 0.52]) {
      final y = center.dy + r * f;
      final half = r * math.sqrt(1 - f * f);
      canvas.drawLine(Offset(center.dx - half, y), Offset(center.dx + half, y), line);
    }
    // Dashed brick travel route over the globe with two stops.
    final route = Path()
      ..moveTo(w * 0.27, h * 0.58)
      ..quadraticBezierTo(w * 0.48, h * 0.12, w * 0.74, h * 0.34);
    _dashed(canvas, route, AppColors.brick, w * 0.026);
    for (final p in [Offset(w * 0.27, h * 0.58), Offset(w * 0.74, h * 0.34)]) {
      canvas.drawCircle(p, w * 0.045, Paint()..color = AppColors.brick);
      canvas.drawCircle(p, w * 0.020, Paint()..color = Colors.white);
    }
    // Sound bars in the corner of the bubble.
    final bar = Paint()
      ..color = AppColors.ocean
      ..strokeCap = StrokeCap.round
      ..strokeWidth = w * 0.030;
    for (var i = 0; i < 4; i++) {
      final x = w * (0.70 + i * 0.065);
      final len = h * (0.07 + (i.isEven ? 0.05 : 0.11));
      canvas.drawLine(Offset(x, h * 0.68 - len / 2), Offset(x, h * 0.68 + len / 2), bar);
    }
  }

  @override
  bool shouldRepaint(covariant _SpeechGlobePainter old) => old.dark != dark;
}

void _dashed(Canvas canvas, Path path, Color color, double width) {
  final paint = Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..strokeCap = StrokeCap.round;
  for (final metric in path.computeMetrics()) {
    var d = 0.0;
    while (d < metric.length) {
      canvas.drawPath(metric.extractPath(d, math.min(d + 9, metric.length)), paint);
      d += 17;
    }
  }
}

/// A dashed route line with stops, used across headers and the skill route.
class RouteLine extends StatelessWidget {
  const RouteLine({super.key, this.stops = 4, this.color});
  final int stops;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 26,
      child: CustomPaint(
        painter: _RouteLinePainter(
          stops: stops,
          color: color ?? AppColors.brick,
          rtl: Directionality.of(context) == TextDirection.rtl,
        ),
        size: Size.infinite,
      ),
    );
  }
}

class _RouteLinePainter extends CustomPainter {
  _RouteLinePainter({required this.stops, required this.color, required this.rtl});
  final int stops;
  final Color color;
  final bool rtl;

  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height / 2;
    final path = Path()
      ..moveTo(10, y + 5)
      ..quadraticBezierTo(size.width * 0.3, y - 12, size.width * 0.55, y + 3)
      ..quadraticBezierTo(size.width * 0.8, y + 14, size.width - 10, y - 5);
    _dashed(canvas, path, color.withValues(alpha: 0.75), 3);
    for (var i = 0; i < stops; i++) {
      final t = stops == 1 ? 0.5 : i / (stops - 1);
      final x = 14 + (size.width - 28) * (rtl ? 1 - t : t);
      canvas.drawCircle(Offset(x, y), 6, Paint()..color = color);
      canvas.drawCircle(Offset(x, y), 2.6, Paint()..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(covariant _RouteLinePainter old) =>
      old.stops != stops || old.color != color || old.rtl != rtl;
}

enum SkillMotif { waves, passage, writing, speech, words, grammar }

/// Small motif painted on each skill station so the four skills and the
/// two base sections never look like copies of one another.
class SkillMotifArt extends StatelessWidget {
  const SkillMotifArt({super.key, required this.motif, required this.color});
  final SkillMotif motif;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 86,
      height: 54,
      child: CustomPaint(painter: _MotifPainter(motif: motif, color: color)),
    );
  }
}

class _MotifPainter extends CustomPainter {
  _MotifPainter({required this.motif, required this.color});
  final SkillMotif motif;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    switch (motif) {
      case SkillMotif.waves:
        for (var i = 0; i < 7; i++) {
          final x = 8 + i * 12.0;
          final len = [16.0, 30.0, 44.0, 26.0, 40.0, 22.0, 14.0][i];
          canvas.drawLine(
            Offset(x, size.height / 2 - len / 2),
            Offset(x, size.height / 2 + len / 2),
            stroke,
          );
        }
      case SkillMotif.passage:
        for (var i = 0; i < 4; i++) {
          final y = 10 + i * 12.0;
          canvas.drawLine(Offset(6, y), Offset(i == 3 ? 52 : 80, y), stroke);
        }
        canvas.drawCircle(const Offset(70, 44), 7, Paint()..color = AppColors.brick);
      case SkillMotif.writing:
        for (var i = 0; i < 3; i++) {
          final y = 12 + i * 15.0;
          canvas.drawLine(
            Offset(6, y),
            Offset(80, y),
            Paint()
              ..color = color.withValues(alpha: 0.35)
              ..strokeWidth = 3
              ..strokeCap = StrokeCap.round,
          );
        }
        final scribble = Path()
          ..moveTo(8, 40)
          ..quadraticBezierTo(24, 24, 38, 38)
          ..quadraticBezierTo(52, 50, 66, 30);
        canvas.drawPath(scribble, stroke..color = AppColors.brick);
      case SkillMotif.speech:
        final bubble = RRect.fromRectAndRadius(
          const Rect.fromLTWH(4, 6, 54, 34),
          const Radius.circular(14),
        );
        canvas.drawRRect(bubble, Paint()..color = color.withValues(alpha: 0.18));
        canvas.drawRRect(bubble, stroke..strokeWidth = 3);
        final tail = Path()
          ..moveTo(18, 40)
          ..lineTo(14, 52)
          ..lineTo(32, 41)
          ..close();
        canvas.drawPath(tail, Paint()..color = color.withValues(alpha: 0.18));
        for (var i = 0; i < 3; i++) {
          canvas.drawCircle(Offset(18 + i * 13, 23), 3.4, Paint()..color = color);
        }
        canvas.drawCircle(const Offset(72, 18), 10, Paint()..color = AppColors.sky);
        canvas.drawCircle(
          const Offset(72, 18),
          10,
          Paint()
            ..color = AppColors.ocean
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
      case SkillMotif.words:
        for (final (x, y, r) in [(20.0, 18.0, 13.0), (48.0, 34.0, 16.0), (72.0, 15.0, 10.0)]) {
          canvas.drawCircle(Offset(x, y), r, Paint()..color = color.withValues(alpha: 0.20));
          canvas.drawCircle(Offset(x, y), r, stroke..strokeWidth = 3);
        }
      case SkillMotif.grammar:
        final path = Path()
          ..moveTo(8, 42)
          ..lineTo(30, 14)
          ..lineTo(48, 36)
          ..lineTo(64, 12)
          ..lineTo(80, 34);
        canvas.drawPath(path, stroke);
        for (final p in [const Offset(30, 14), const Offset(64, 12)]) {
          canvas.drawCircle(p, 5, Paint()..color = AppColors.brick);
        }
    }
  }

  @override
  bool shouldRepaint(covariant _MotifPainter old) =>
      old.motif != motif || old.color != color;
}

/// Concentric band-score rings. [fraction] fills the outer ring.
class BandRings extends StatelessWidget {
  const BandRings({
    super.key,
    required this.fraction,
    required this.label,
    this.size = 118,
    this.labelColor,
  });
  final double fraction;
  final String label;
  final double size;
  final Color? labelColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(size, size),
            painter: _BandRingsPainter(
              fraction: fraction.clamp(0, 1),
              track: theme.colorScheme.primaryContainer,
            ),
          ),
          Text(
            label,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleLarge?.copyWith(
              color: labelColor ?? theme.colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _BandRingsPainter extends CustomPainter {
  _BandRingsPainter({required this.fraction, required this.track});
  final double fraction;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radii = [size.width * 0.46, size.width * 0.35, size.width * 0.24];
    final colors = [AppColors.ocean, AppColors.sky, AppColors.brick];
    for (var i = 0; i < radii.length; i++) {
      final rect = Rect.fromCircle(center: center, radius: radii[i]);
      canvas.drawArc(
        rect,
        0,
        math.pi * 2,
        false,
        Paint()
          ..color = track
          ..style = PaintingStyle.stroke
          ..strokeWidth = size.width * 0.055
          ..strokeCap = StrokeCap.round,
      );
      final fill = i == 0 ? fraction : (fraction * (1 - i * 0.18)).clamp(0, 1);
      if (fill > 0) {
        canvas.drawArc(
          rect,
          -math.pi / 2,
          math.pi * 2 * fill,
          false,
          Paint()
            ..color = colors[i]
            ..style = PaintingStyle.stroke
            ..strokeWidth = size.width * 0.055
            ..strokeCap = StrokeCap.round,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _BandRingsPainter old) =>
      old.fraction != fraction || old.track != track;
}
