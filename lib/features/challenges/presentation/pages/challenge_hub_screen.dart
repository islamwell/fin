import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/themes/app_colors.dart';
import '../../../../core/themes/app_spacing.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../domain/entities/challenge.dart';
import '../bloc/challenge_bloc.dart';
import '../bloc/challenge_event.dart';
import '../bloc/challenge_state.dart';

/// Challenge Hub screen - Browse and start challenges
class ChallengeHubScreen extends StatefulWidget {
  final String userId;

  const ChallengeHubScreen({
    super.key,
    required this.userId,
  });

  @override
  State<ChallengeHubScreen> createState() => _ChallengeHubScreenState();
}

class _ChallengeHubScreenState extends State<ChallengeHubScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ChallengeBloc>().add(LoadChallenges(userId: widget.userId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Challenges'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              _showChallengeInfo(context);
            },
          ),
        ],
      ),
      body: BlocConsumer<ChallengeBloc, ChallengeState>(
        listener: (context, state) {
          if (state is ChallengeStarted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Challenge "${state.challenge.title}" started!'),
                backgroundColor: AppColors.success,
              ),
            );
            // Reload challenges
            context
                .read<ChallengeBloc>()
                .add(RefreshChallenges(widget.userId));
          } else if (state is ChallengeError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is ChallengeLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ChallengesLoaded) {
            return RefreshIndicator(
              onRefresh: () async {
                context
                    .read<ChallengeBloc>()
                    .add(RefreshChallenges(widget.userId));
              },
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.md),
                children: [
                  // Active Challenges Section
                  if (state.activeChallenges.isNotEmpty) ...[
                    Text(
                      'Active Challenges',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ...state.activeChallenges.map((challenge) {
                      return _buildActiveChallengeCard(context, challenge);
                    }).toList(),
                    const SizedBox(height: AppSpacing.lg),
                  ],

                  // Available Challenges Section
                  Text(
                    'Start New Challenge',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ..._getAvailableChallenges().map((challengeTemplate) {
                    return _buildChallengeTemplateCard(
                        context, challengeTemplate);
                  }).toList(),
                ],
              ),
            );
          }

          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.emoji_events_outlined,
                  size: 64,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(height: 16),
                Text(
                  'No Challenges Yet',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  'Start your first challenge to improve your spending habits!',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildActiveChallengeCard(BuildContext context, Challenge challenge) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: AppColors.successLight,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                ),
                child: Icon(
                  Icons.emoji_events,
                  color: AppColors.success,
                  size: 24,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      challenge.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    Text(
                      '${challenge.daysRemaining} days remaining',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),

          // Progress Bar
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Progress',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  Text(
                    '${challenge.progressPercentage.toStringAsFixed(0)}%',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.success,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              ClipRRect(
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                child: LinearProgressIndicator(
                  value: challenge.progressPercentage / 100,
                  minHeight: 8,
                  backgroundColor: AppColors.border,
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(AppColors.success),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChallengeTemplateCard(
      BuildContext context, Map<String, dynamic> template) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: (template['color'] as Color).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                ),
                child: Icon(
                  template['icon'] as IconData,
                  color: template['color'] as Color,
                  size: 24,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      template['title'] as String,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    Text(
                      template['duration'] as String,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            template['description'] as String,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                _startChallenge(context, template);
              },
              child: const Text('Start Challenge'),
            ),
          ),
        ],
      ),
    );
  }

  void _startChallenge(BuildContext context, Map<String, dynamic> template) {
    final uuid = const Uuid();
    final now = DateTime.now();
    final durationDays = template['durationDays'] as int;

    final challenge = Challenge(
      id: uuid.v4(),
      userId: widget.userId,
      title: template['title'] as String,
      description: template['description'] as String,
      type: template['type'] as String,
      category: template['category'] as String,
      durationDays: durationDays,
      startDate: now,
      endDate: now.add(Duration(days: durationDays)),
      status: ChallengeStatus.active,
      targetProgress: template['targetProgress'] as double,
      iconName: template['iconName'] as String,
      createdAt: now,
    );

    context.read<ChallengeBloc>().add(StartChallengeEvent(challenge));
  }

  List<Map<String, dynamic>> _getAvailableChallenges() {
    return [
      {
        'title': 'No-Spend Weekend',
        'description':
            'Avoid all non-essential spending this weekend. Perfect for building self-control!',
        'duration': '2 days',
        'durationDays': 2,
        'type': AppConstants.challengeTypeNoSpend,
        'category': 'All',
        'targetProgress': 2.0,
        'icon': Icons.block,
        'color': AppColors.error,
        'iconName': 'block',
      },
      {
        'title': 'Coffee Shop Challenge',
        'description':
            'Skip the daily coffee shop visit for a week. Save money and see the difference!',
        'duration': '7 days',
        'durationDays': 7,
        'type': AppConstants.challengeTypeNoSpend,
        'category': 'Food & Dining',
        'targetProgress': 7.0,
        'icon': Icons.local_cafe_outlined,
        'color': AppColors.accent,
        'iconName': 'coffee',
      },
      {
        'title': 'Round-Up Savings',
        'description':
            'Round up every purchase to the nearest dollar and save the difference.',
        'duration': '30 days',
        'durationDays': 30,
        'type': AppConstants.challengeTypeRoundUp,
        'category': 'All',
        'targetProgress': 30.0,
        'icon': Icons.savings_outlined,
        'color': AppColors.success,
        'iconName': 'savings',
      },
      {
        'title': 'Grocery Budget Master',
        'description':
            'Stay under \$200 for groceries this month. Plan meals and stick to your list!',
        'duration': '30 days',
        'durationDays': 30,
        'type': AppConstants.challengeTypeBudget,
        'category': 'Groceries',
        'targetProgress': 200.0,
        'icon': Icons.shopping_cart_outlined,
        'color': AppColors.primary,
        'iconName': 'cart',
      },
    ];
  }

  void _showChallengeInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('About Challenges'),
        content: const Text(
          'Challenges help you build better financial habits through gamification. '
          'Complete challenges to earn badges, track your progress, and improve your spending behavior!\n\n'
          'Free users can have 1 active challenge, while Premium users can run unlimited challenges.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }
}
