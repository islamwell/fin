import 'package:flutter/material.dart';

import '../../../../core/themes/app_colors.dart';
import '../../../../core/themes/app_spacing.dart';
import '../../../../core/widgets/primary_button.dart';
import 'category_selection_screen.dart';

/// Goal selection screen - Second screen in onboarding flow
class GoalSelectionScreen extends StatefulWidget {
  const GoalSelectionScreen({super.key});

  @override
  State<GoalSelectionScreen> createState() => _GoalSelectionScreenState();
}

class _GoalSelectionScreenState extends State<GoalSelectionScreen> {
  final List<String> _availableGoals = [
    'Reduce Debt',
    'Build Emergency Fund',
    'Save for Big Purchase',
    'Improve Spending Habits',
    'Increase Savings Rate',
    'Track Spending Better',
    'Reduce Impulse Buying',
    'Budget More Effectively',
  ];

  final Set<String> _selectedGoals = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Financial Goals'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Progress Indicator
              LinearProgressIndicator(
                value: 0.33, // Step 1 of 3
                backgroundColor: AppColors.border,
                valueColor:
                    const AlwaysStoppedAnimation<Color>(AppColors.primary),
              ),

              const SizedBox(height: AppSpacing.xl),

              // Title
              Text(
                'What are your financial goals?',
                style: Theme.of(context).textTheme.displayMedium,
              ),

              const SizedBox(height: AppSpacing.sm),

              // Subtitle
              Text(
                'Select all that apply. We\'ll personalize your experience based on your goals.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),

              const SizedBox(height: AppSpacing.lg),

              // Goals Grid
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: AppSpacing.md,
                    mainAxisSpacing: AppSpacing.md,
                    childAspectRatio: 1.5,
                  ),
                  itemCount: _availableGoals.length,
                  itemBuilder: (context, index) {
                    final goal = _availableGoals[index];
                    final isSelected = _selectedGoals.contains(goal);

                    return _buildGoalCard(goal, isSelected);
                  },
                ),
              ),

              const SizedBox(height: AppSpacing.lg),

              // Continue Button
              PrimaryButton(
                text: 'Continue',
                onPressed: _selectedGoals.isEmpty
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CategorySelectionScreen(
                              selectedGoals: _selectedGoals.toList(),
                            ),
                          ),
                        );
                      },
                icon: Icons.arrow_forward,
              ),

              const SizedBox(height: AppSpacing.sm),

              // Selected count
              Text(
                '${_selectedGoals.length} goal${_selectedGoals.length == 1 ? '' : 's'} selected',
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGoalCard(String goal, bool isSelected) {
    return InkWell(
      onTap: () {
        setState(() {
          if (isSelected) {
            _selectedGoals.remove(goal);
          } else {
            _selectedGoals.add(goal);
          }
        });
      },
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surface,
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isSelected ? Icons.check_circle : Icons.circle_outlined,
              color: isSelected ? Colors.white : AppColors.textSecondary,
              size: 32,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              goal,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isSelected ? Colors.white : AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
