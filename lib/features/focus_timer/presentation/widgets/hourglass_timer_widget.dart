import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/timer/timer_settings.dart';

class HourglassTimerWidget extends StatefulWidget {
  const HourglassTimerWidget({
    super.key,
    required this.remainingSeconds,
    required this.totalSeconds,
    required this.isRunning,
    required this.style,
  });

  final int remainingSeconds;
  final int totalSeconds;
  final bool isRunning;
  final HourglassVisualStyle style;

  @override
  State<HourglassTimerWidget> createState() => _HourglassTimerWidgetState();
}

class _HourglassTimerWidgetState extends State<HourglassTimerWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _flowController;

  @override
  void initState() {
    super.initState();
    _flowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    if (widget.isRunning) {
      _flowController.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant HourglassTimerWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isRunning && !_flowController.isAnimating) {
      _flowController.value = 0;
      _flowController.repeat();
    } else if (!widget.isRunning && _flowController.isAnimating) {
      _flowController.stop();
      _flowController.value = 0;
    }
  }

  @override
  void dispose() {
    _flowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final targetRatio = widget.totalSeconds <= 0
        ? 0.0
        : (widget.remainingSeconds / widget.totalSeconds).clamp(0.0, 1.0);
    final smoothRatio = widget.totalSeconds <= 0
        ? 0.0
        : ((widget.remainingSeconds -
                      (widget.isRunning ? _flowController.value : 0.0)) /
                  widget.totalSeconds)
              .clamp(0.0, 1.0);

    return LayoutBuilder(
      builder: (context, constraints) {
        final size = math.min(constraints.maxWidth, constraints.maxHeight);
        return Center(
          child: AnimatedBuilder(
            animation: _flowController,
            builder: (context, child) {
              return CustomPaint(
                size: Size.square(size),
                painter: _HourglassPainter(
                  ratioRemaining: widget.isRunning ? smoothRatio : targetRatio,
                  flowPhase: widget.isRunning ? _flowController.value : 0.0,
                  isFlowing: widget.isRunning && widget.remainingSeconds > 0,
                  style: widget.style,
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _HourglassPainter extends CustomPainter {
  const _HourglassPainter({
    required this.ratioRemaining,
    required this.flowPhase,
    required this.isFlowing,
    required this.style,
  });

  final double ratioRemaining;
  final double flowPhase;
  final bool isFlowing;
  final HourglassVisualStyle style;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;
    final isClassic = style == HourglassVisualStyle.classic;

    final framePaint = Paint()
      ..color = isClassic ? const Color(0xFF8B5A2B) : const Color(0xFF6F879E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.045
      ..strokeCap = StrokeCap.round;

    final accentPaint = Paint()
      ..color = isClassic ? const Color(0xFFB57A3B) : const Color(0xFFB0BEC5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.015
      ..strokeCap = StrokeCap.round;

    final glassPaint = Paint()
      ..color = isClassic ? const Color(0x559FD6EE) : const Color(0x668FD1F4)
      ..style = PaintingStyle.fill;

    final sandPaint = Paint()
      ..color = const Color(0xFFF2B16E)
      ..style = PaintingStyle.fill;

    final glassStrokePaint = Paint()
      ..color = isClassic
          ? const Color(0xAAE2F4FF)
          : const Color(0x99CFE6FA)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.015;

    final topY = h * 0.1;
    final neckY = h * 0.5;
    final bottomY = h * 0.9;
    final topHalf = w * 0.255;
    final neckHalf = w * 0.04;
    final ctrlYOffset = h * 0.07;
    final topShoulderY = topY + h * 0.02;
    final bottomShoulderY = bottomY - h * 0.02;
    // フレームをガラス外形の端に合わせる
    final sideX = cx - topHalf;
    final rimLeft = sideX;
    final rimRight = w - sideX;

    // ふくらみのあるガラス形状をベジェ曲線で作り、砂時計らしい輪郭にする
    final topGlass = Path()
      ..moveTo(cx - topHalf, topShoulderY)
      ..quadraticBezierTo(cx - topHalf * 0.96, topY, cx - topHalf * 0.74, topY)
      ..lineTo(cx + topHalf * 0.74, topY)
      ..quadraticBezierTo(cx + topHalf * 0.96, topY, cx + topHalf, topShoulderY)
      ..quadraticBezierTo(cx + topHalf * 0.78, neckY - ctrlYOffset, cx + neckHalf, neckY)
      ..lineTo(cx - neckHalf, neckY)
      ..quadraticBezierTo(cx - topHalf * 0.78, neckY - ctrlYOffset, cx - topHalf, topShoulderY)
      ..close();
    final bottomGlass = Path()
      ..moveTo(cx - neckHalf, neckY)
      ..lineTo(cx + neckHalf, neckY)
      ..quadraticBezierTo(
        cx + topHalf * 0.78,
        neckY + ctrlYOffset,
        cx + topHalf,
        bottomShoulderY,
      )
      ..quadraticBezierTo(cx + topHalf * 0.96, bottomY, cx + topHalf * 0.74, bottomY)
      ..lineTo(cx - topHalf * 0.74, bottomY)
      ..quadraticBezierTo(cx - topHalf * 0.96, bottomY, cx - topHalf, bottomShoulderY)
      ..quadraticBezierTo(
        cx - topHalf * 0.78,
        neckY + ctrlYOffset,
        cx - neckHalf,
        neckY,
      )
      ..close();

    canvas.drawPath(topGlass, glassPaint);
    canvas.drawPath(bottomGlass, glassPaint);
    canvas.drawPath(topGlass, glassStrokePaint);
    canvas.drawPath(bottomGlass, glassStrokePaint);

    // 上部の砂は「ガラス全幅を先に満たしてから」上面だけを整え、側面に沿わせる
    final topFillRatio = ratioRemaining;
    final topSandHeight = (neckY - topY) * topFillRatio;
    if (topSandHeight > 0) {
      final y = topY + (neckY - topY - topSandHeight);
      canvas.save();
      canvas.clipPath(topGlass);
      canvas.drawRect(Rect.fromLTRB(0, y, w, neckY), sandPaint);
      final topSurfaceMask = Path()
        ..moveTo(0, y)
        ..quadraticBezierTo(cx, y - h * 0.03, w, y)
        ..lineTo(w, topY - h * 0.08)
        ..lineTo(0, topY - h * 0.08)
        ..close();
      canvas.drawPath(
        topSurfaceMask,
        Paint()
          ..color = glassPaint.color
          ..style = PaintingStyle.fill,
      );
      canvas.restore();
    }

    // 下部の砂はガラス全幅に沿って広げ、上面のみ中央が高い砂山にする
    final bottomFillRatio = 1 - ratioRemaining;
    final bottomSandHeight = (bottomY - neckY) * bottomFillRatio;
    if (bottomSandHeight > 0) {
      final topYOfSand = bottomY - bottomSandHeight;
      canvas.save();
      canvas.clipPath(bottomGlass);
      canvas.drawRect(Rect.fromLTRB(0, topYOfSand, w, bottomY + h * 0.05), sandPaint);
      final moundMask = Path()
        ..moveTo(0, topYOfSand)
        ..quadraticBezierTo(cx, topYOfSand - h * 0.04, w, topYOfSand)
        ..lineTo(w, neckY - h * 0.06)
        ..lineTo(0, neckY - h * 0.06)
        ..close();
      canvas.drawPath(
        moundMask,
        Paint()
          ..color = glassPaint.color
          ..style = PaintingStyle.fill,
      );
      canvas.restore();
    }

    // falling sand stream（粒で落ちる見た目）
    if (isFlowing && ratioRemaining > 0.0) {
      final grainPaint = Paint()
        ..color = const Color(0xFFF2B16E)
        ..style = PaintingStyle.fill;

      final streamTop = neckY - w * 0.01;
      // 下部の砂山まで粒が届くように、落下終点を下側へ延長する
      final streamBottom = bottomY - h * 0.06;
      final streamHeight = streamBottom - streamTop;
      const grains = 10;

      for (var i = 0; i < grains; i++) {
        // 粒ごとに固定オフセットを持たせ、全粒が常に下向きに流れるようにする
        final offset = ((i + 0.5) / grains) % 1.0;
        final t = (flowPhase + offset) % 1.0;
        final y = streamTop + streamHeight * t;
        final xJitter = ((i.isEven ? -1 : 1) * w * 0.0025);
        final radius = w * 0.0065;
        canvas.drawCircle(Offset(cx + xJitter, y), radius, grainPaint);
      }

      final splashY = neckY + h * 0.13;
      final splashRadius = w * (0.006 + 0.002 * (1 - ratioRemaining));
      canvas.drawCircle(Offset(cx, splashY), splashRadius, grainPaint);
    }

    // frame
    canvas.drawLine(Offset(sideX, topY), Offset(sideX, bottomY), framePaint);
    canvas.drawLine(
      Offset(w - sideX, topY),
      Offset(w - sideX, bottomY),
      framePaint,
    );
    canvas.drawLine(
      Offset(rimLeft, topY - h * 0.02),
      Offset(rimRight, topY - h * 0.02),
      framePaint,
    );
    canvas.drawLine(
      Offset(rimLeft, bottomY + h * 0.02),
      Offset(rimRight, bottomY + h * 0.02),
      framePaint,
    );
    if (isClassic) {
      // 木枠らしい層を薄く重ねてクラシック感を強める
      canvas.drawLine(
        Offset(sideX + w * 0.014, topY + h * 0.01),
        Offset(sideX + w * 0.014, bottomY - h * 0.01),
        accentPaint,
      );
      canvas.drawLine(
        Offset(w - sideX - w * 0.014, topY + h * 0.01),
        Offset(w - sideX - w * 0.014, bottomY - h * 0.01),
        accentPaint,
      );
    } else {
      // 金属フレーム風のハイライト
      canvas.drawLine(
        Offset(rimLeft + w * 0.02, topY - h * 0.024),
        Offset(rimRight - w * 0.02, topY - h * 0.024),
        accentPaint,
      );
      canvas.drawLine(
        Offset(rimLeft + w * 0.02, bottomY + h * 0.024),
        Offset(rimRight - w * 0.02, bottomY + h * 0.024),
        accentPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _HourglassPainter oldDelegate) {
    return oldDelegate.ratioRemaining != ratioRemaining ||
        oldDelegate.flowPhase != flowPhase ||
        oldDelegate.isFlowing != isFlowing;
  }
}
