import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class MusicVisualizer extends StatefulWidget {
  final bool isPlaying;
  const MusicVisualizer({super.key, required this.isPlaying});

  @override
  State<MusicVisualizer> createState() => _MusicVisualizerState();
}

class _MusicVisualizerState extends State<MusicVisualizer> with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  final List<int> _durations = [900, 700, 600, 800, 500];
  final List<double> _heights = [0.2, 0.4, 0.6, 0.3, 0.5];

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      5,
      (index) => AnimationController(
        vsync: this,
        duration: Duration(milliseconds: _durations[index]),
      )..repeat(reverse: true),
    );
  }

  @override
  void didUpdateWidget(MusicVisualizer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying) {
      for (var controller in _controllers) {
        controller.repeat(reverse: true);
      }
    } else {
      for (var controller in _controllers) {
        controller.stop();
      }
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(5, (index) {
          return AnimatedBuilder(
            animation: _controllers[index],
            builder: (context, child) {
              return Container(
                width: 6,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                height: 50 * (widget.isPlaying ? _controllers[index].value : 0.1),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(10),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}
