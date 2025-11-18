import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/injection_container.dart' as di;
import '../../../../core/themes/app_colors.dart';
import '../../../../core/themes/app_spacing.dart';
import '../../../../core/widgets/primary_button.dart';
import '../bloc/onboarding_bloc.dart';
import '../bloc/onboarding_event.dart';
import '../bloc/onboarding_state.dart';
import 'user_info_screen.dart';

/// Category selection screen - Third screen in onboarding flow
class CategorySelectionScreen extends StatefulWidget {
  final List<String> selectedGoals;

  const CategorySelectionScreen({
    super.key,
    required this.selectedGoals,
  });

  @override
  State<CategorySelectionScreen> createState() =>
      _CategorySelectionScreenState();
}

class _CategorySelectionScreenState extends State<CategorySelectionScreen> {
  final Set<String> _selectedCategories = {};

  @override
  void initState() {
    super.initState();
    // Pre-select a few default categories
    _selectedCategories.addAll([
      'Food & Dining',
      'Shopping',
      'Transportation',
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.sl<OnboardingBloc>(),
      child: BlocListener<OnboardingBloc, OnboardingState>(
        listener: (context, state) {
          if (state is OnboardingError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Spending Categories'),
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Progress Indicator
                  LinearProgressIndicator(
                    value: 0.66, // Step 2 of 3
                    backgroundColor: AppColors.border,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.primary),
                  ),

                  const SizedBox(height: AppSpacing.xl),

                  // Title
                  Text(
                    'What do you spend on?',
                    style: Theme.of(context).textTheme.displayMedium,
                  ),

                  const SizedBox(height: AppSpacing.sm),

                  // Subtitle
                  Text(
                    'Select the categories you typically spend money on. You can always add more later.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // Categories List
                  Expanded(
                    child: ListView.builder(
                      itemCount: AppConstants.defaultCategories.length,
                      itemBuilder: (context, index) {
                        final category = AppConstants.defaultCategories[index];
                        final isSelected = _selectedCategories.contains(category);
                        final color = AppColors
                            .categoryColors[index % AppColors.categoryColors.length];

                        return _buildCategoryItem(category, isSelected, color);
                      },
                    ),
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // Continue Button
                  PrimaryButton(
                    text: 'Continue',
                    onPressed: _selectedCategories.isEmpty
                        ? null
                        : () {
                            // Save categories to BLoC
                            context
                                .read<OnboardingBloc>()
                                .add(CategoriesSelected(_selectedCategories.toList()));

                            // Navigate to user info screen
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => UserInfoScreen(
                                  selectedGoals: widget.selectedGoals,
                                  selectedCategories: _selectedCategories.toList(),
                                ),
                              ),
                            );
                          },
                    icon: Icons.arrow_forward,
                  ),

                  const SizedBox(height: AppSpacing.sm),

                  // Selected count
                  Text(
                    '${_selectedCategories.length} categor${_selectedCategories.length == 1 ? 'y' : 'ies'} selected',
                    style: Theme.of(context).textTheme.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryItem(String category, bool isSelected, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: InkWell(
        onTap: () {
          setState(() {
            if (isSelected) {
              _selectedCategories.remove(category);
            } else {
              _selectedCategories.add(category);
            }
          });
        },
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? color.withOpacity(0.1) : AppColors.surface,
            border: Border.all(
              color: isSelected ? color : AppColors.border,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.md,
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                ),
                child: Icon(
                  _getCategoryIcon(category),
                  color: color,
                  size: 24,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  category,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
              if (isSelected)
                Icon(
                  Icons.check_circle,
                  color: color,
                  size: 24,
                )
              else
                Icon(
                  Icons.circle_outlined,
                  color: AppColors.textSecondary,
                  size: 24,
                ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Food & Dining':
        return Icons.restaurant;
      case 'Shopping':
        return Icons.shopping_bag;
      case 'Transportation':
        return Icons.directions_car;
      case 'Entertainment':
        return Icons.movie;
      case 'Bills & Utilities':
        return Icons.receipt_long;
      case 'Healthcare':
        return Icons.local_hospital;
      case 'Education':
        return Icons.school;
      case 'Travel':
        return Icons.flight;
      case 'Groceries':
        return Icons.shopping_cart;
      case 'Personal Care':
        return Icons.spa;
      default:
        return Icons.category;
    }
  }
}
