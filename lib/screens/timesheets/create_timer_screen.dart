import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../theme/design_system.dart';
import 'widgets/timer_form.dart';

class CreateTimerScreen extends StatelessWidget {
  const CreateTimerScreen({super.key});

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
                        'Create Timer',
                        style: DesignSystem.headlineLarge.copyWith(
                          color: DesignSystem.textPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    // Empty space to center the title
                    const SizedBox(width: 40),
                  ],
                ),
              ),
              
              // Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(DesignSystem.spacing16),
                  child: const TimerForm(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
} 