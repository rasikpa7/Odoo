import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../models/timer.dart';
import '../providers/timer_provider.dart';
import '../providers/data_provider.dart';
import '../theme/design_system.dart';

class TimerCard extends StatelessWidget {
  final Timer timer;

  const TimerCard({super.key, required this.timer});

  @override
  Widget build(BuildContext context) {
    final totalTime = timer.totalTime + timer.currentSessionTime;
    final isRunning = timer.status == TimerStatus.running;
    final isPaused = timer.status == TimerStatus.paused;

    return Consumer2<TimerProvider, DataProvider>(
      builder: (context, timerProvider, dataProvider, child) {
        final project = dataProvider.getProjectById(timer.projectId);
        final task = dataProvider.getTaskById(timer.taskId);
        
        return GestureDetector(
          onTap: () => context.go('/task/${timer.taskId}'),
          child: Container(
            margin: const EdgeInsets.only(bottom: DesignSystem.spacing12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.08),
              borderRadius: BorderRadius.circular(DesignSystem.radius12),
              border: Border.all(
                color: DesignSystem.surfaceLight.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                // Yellow vertical line indicator
                SizedBox(width: 15),
                Container(
                  width: 3,
                  height: 75,
                  decoration: BoxDecoration(
                    color: DesignSystem.projectYellowLight,
                    borderRadius: BorderRadius.circular(
                      DesignSystem.radius12,
                    ),
                  ),
                ),
                
                // Main content
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(DesignSystem.spacing16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // First row: Star icon and title
                        Row(
                          children: [
                            Icon(
                              timer.isFavorite ? Icons.star : Icons.star_border,
                              color: timer.isFavorite ? Colors.white : DesignSystem.textPrimary,
                              size: 16,
                            ),
                            const SizedBox(width: DesignSystem.spacing8),
                            Expanded(
                              child: Text(
                                timer.description,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: DesignSystem.bodyLarge.copyWith(
                                  color: DesignSystem.textPrimary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: DesignSystem.spacing8),
                        
                        // Second row: Project/Task info
                        Row(
                          children: [
                            Icon(
                              Icons.work_outline,
                              color: DesignSystem.textPrimary,
                              size: 16,
                            ),
                            const SizedBox(width: DesignSystem.spacing8),
                            Expanded(
                              child: Text(
                                project != null && task != null 
                                    ? '${project.name} - ${task.name}'
                                    : 'Unknown Project - Unknown Task',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: DesignSystem.bodyMedium.copyWith(
                                  color: DesignSystem.textPrimary,
                                ),
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: DesignSystem.spacing8),
                        
                        // Third row: Deadline info
                        Row(
                          children: [
                            Icon(
                              Icons.schedule,
                              color: DesignSystem.textPrimary,
                              size: 16,
                            ),
                            const SizedBox(width: DesignSystem.spacing8),
                            Text(
                              'Deadline 07/20/2023',
                              style: DesignSystem.bodyMedium.copyWith(
                                color: DesignSystem.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                
                // Timer control button
                Container(
                  margin: const EdgeInsets.only(right: DesignSystem.spacing16),
                  child: GestureDetector(
                    onTap: () {
                      if (isRunning) {
                        timerProvider.pauseTimer(timer.id);
                      } else if (isPaused) {
                        timerProvider.startTimer(timer.id);
                      } else {
                        timerProvider.startTimer(timer.id);
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: DesignSystem.spacing8,
                        vertical: DesignSystem.spacing12,
                      ),
                      decoration: BoxDecoration(
                        color: isRunning ? Colors.white : Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(DesignSystem.radius32),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _formatDuration(totalTime),
                            style: DesignSystem.bodyMedium.copyWith(
                              color:isRunning? Colors.black : DesignSystem.textPrimary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(width: DesignSystem.spacing8),
                          Icon(
                            isRunning ? Icons.pause : Icons.play_arrow,
                            color: isRunning ? Colors.black : DesignSystem.textPrimary,
                            size: 25,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
} 