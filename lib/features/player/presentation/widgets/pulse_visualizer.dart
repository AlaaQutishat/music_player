import 'dart:math';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class PulseVisualizer extends StatefulWidget {
  final bool isPlaying;
  final Color color;
  final Widget child;

  const PulseVisualizer({
    super.key,
    required this.isPlaying,
    required this.color,
    required this.child,
  });

  @override
  State<PulseVisualizer> createState() => _PulseVisualizerState();
}

class _PulseVisualizerState extends State<PulseVisualizer> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    if (widget.isPlaying) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(PulseVisualizer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying != oldWidget.isPlaying) {
      if (widget.isPlaying) {
        _controller.repeat();
      } else {
        _controller.stop();
        _controller.reset();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return CustomPaint(
              painter: WavePainter(
                animationValue: _controller.value,
                color: widget.color,
                isPlaying: widget.isPlaying,
              ),
              child: const SizedBox(width: 500, height: 500),
            );
          },
        ),
        widget.child,
      ],
    );
  }
}

class WavePainter extends CustomPainter {
  final double animationValue;
  final Color color;
  final bool isPlaying;

  WavePainter({
    required this.animationValue,
    required this.color,
    required this.isPlaying,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (!isPlaying) return;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 60; // Base radius
    final paint = Paint()
      ..style = PaintingStyle.fill;

    // Draw 3 overlapping filled waves (blobs)
    for (int i = 0; i < 3; i++) {
      final path = Path();
      final waveOffset = i * (2 * pi / 3);
      // Vary opacity for depth: outer layers more transparent
      final opacity = 0.6 - (i * 0.15);

      // Use different colors or shades if desired, here we use the main color with opacity
      // To match the reference which has multiple colors, we could shift the hue slightly if we had HSL
      // For now, let's stick to the theme color but maybe vary it slightly if possible,
      // or just rely on opacity to create the "overlapping" look.
      paint.color = color.withOpacity(opacity);

      for (double angle = 0; angle <= 2 * pi + 0.1; angle += 0.05) {
        final double waveFrequency = 3.0 + i; // Lower frequency for "blob" look
        final double waveAmplitude = 20.0 + (i * 10);

        // Complex wave function for organic shape
        final double currentWave = sin(angle * waveFrequency + animationValue * 2 * pi + waveOffset) +
            0.5 * cos(angle * (waveFrequency + 1) - animationValue * pi);

        final double currentRadius = radius + (currentWave * waveAmplitude);

        final x = center.dx + currentRadius * cos(angle);
        final y = center.dy + currentRadius * sin(angle);

        if (angle == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      path.close();
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(WavePainter oldDelegate) {
    return oldDelegate.animationValue != animationValue ||
        oldDelegate.isPlaying != isPlaying;
  }
}
