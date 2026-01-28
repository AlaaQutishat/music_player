import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../bloc/player_bloc.dart';

class PlayerControls extends StatelessWidget {
  const PlayerControls({super.key});

  String _formatDuration(double seconds) {
    final duration = Duration(seconds: seconds.toInt());
    final minutes = duration.inMinutes;
    final remainingSeconds = duration.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlayerBloc, PlayerState>(
      builder: (context, state) {
        return Column(
          children: [
            // Slider
            Column(
              children: [
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 4,
                    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                    overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
                    activeTrackColor: AppColors.primary,
                    inactiveTrackColor: AppColors.grey.withOpacity(0.3),
                    thumbColor: AppColors.white,
                    overlayColor: AppColors.primary.withOpacity(0.2),
                  ),
                  child: Slider(
                    value: state.position.clamp(0.0, state.duration),
                    min: 0.0,
                    max: state.duration,
                    onChanged: (value) {
                      context.read<PlayerBloc>().add(SeekTo(value));
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _formatDuration(state.position),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.grey),
                      ),
                      Text(
                        _formatDuration(state.duration),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
            // Controls
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.shuffle, color: AppColors.grey),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.skip_previous_rounded, size: 40, color: AppColors.white),
                ),
                GestureDetector(
                  onTap: () {
                    context.read<PlayerBloc>().add(TogglePlayPause());
                  },
                  child: Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: AppColors.primaryGradient,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.4),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Icon(
                      state.status == PlayerStatus.playing
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                      size: 40,
                      color: AppColors.white,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.skip_next_rounded, size: 40, color: AppColors.white),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.repeat, color: AppColors.grey),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
