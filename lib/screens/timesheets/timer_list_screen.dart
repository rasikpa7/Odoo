import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../providers/timer_provider.dart';

import '../../theme/design_system.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/timer_card.dart';


class TimerListScreen extends StatelessWidget {
  const TimerListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: DesignSystem.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: DesignSystem.spacing16,
                  vertical: DesignSystem.spacing12,
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.arrow_back,
                        color: DesignSystem.textPrimary,
                      ),
                      onPressed: () => context.go('/'),
                      constraints: const BoxConstraints(
                        minWidth: 40,
                        minHeight: 40,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Timesheets',
                        style: DesignSystem.headlineLarge.copyWith(
                          color: DesignSystem.textPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
              ),
              
              // Content
              Expanded(
                child: Consumer<TimerProvider>(
                  builder: (context, timerProvider, child) {
                    final timers = timerProvider.timers;
                    
                    if (timers.isEmpty) {
                      return EmptyState(
                        tabIndex: 1,
                        isProjectsScreen: false,
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: DesignSystem.spacing16,
                        vertical: DesignSystem.spacing8,
                      ),
                      itemCount: timers.length,
                      itemBuilder: (context, index) {
                        final timer = timers[index];
                        return GestureDetector(
                          onTap: () => context.go('/task/${timer.taskId}'),
                          child: TimerCard(timer: timer),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
} 