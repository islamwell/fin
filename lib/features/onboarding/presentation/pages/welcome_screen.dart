import 'package:flutter/material.dart';

import '../../../../core/themes/app_colors.dart';
import '../../../../core/themes/app_spacing.dart';
import '../../../../core/widgets/primary_button.dart';
import 'goal_selection_screen.dart';

/// Welcome screen - First screen in onboarding flow
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),

              // App Logo/Icon (placeholder)
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                ),
                child: const Icon(
                  Icons.savings_outlined,
                  size: 64,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              // Welcome Title
              Text(
                'Welcome to\nMindful Spend',
                style: Theme.of(context).textTheme.displayLarge,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: AppSpacing.md),

              // Subtitle
              Text(
                'Your personal finance companion that helps you understand and improve your spending habits through behavioral science and AI.',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                textAlign: TextAlign.center,
              ),

              const Spacer(),

              // Key Features
              _buildFeatureItem(
                context,
                Icons.psychology_outlined,
                'Behavioral Insights',
                'Understand the why behind your spending',
              ),

              const SizedBox(height: AppSpacing.md),

              _buildFeatureItem(
                context,
                Icons.emoji_events_outlined,
                'Gamified Challenges',
                'Make saving money fun and engaging',
              ),

              const SizedBox(height: AppSpacing.md),

              _buildFeatureItem(
                context,
                Icons.auto_graph_outlined,
                'Smart Analytics',
                'AI-powered insights to improve habits',
              ),

              const Spacer(),

              // Get Started Button
              PrimaryButton(
                text: 'Get Started',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const GoalSelectionScreen(),
                    ),
                  );
                },
                icon: Icons.arrow_forward,
              ),

              const SizedBox(height: AppSpacing.sm),

              // Terms and Privacy
              Text(
                'By continuing, you agree to our Terms of Service and Privacy Policy',
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureItem(
    BuildContext context,
    IconData icon,
    String title,
    String description,
  ) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppColors.primaryLight,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          child: Icon(
            icon,
            color: AppColors.primary,
            size: 24,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              Text(
                description,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
