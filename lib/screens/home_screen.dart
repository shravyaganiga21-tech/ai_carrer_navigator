import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../services/mock_data_service.dart';
import '../models/models.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = MockDataService.getProfile();
    final score = MockDataService.getReadinessScore();
    final roadmap = MockDataService.getRoadmap();
    final completedSteps = roadmap.where((r) => r.status == RoadmapStatus.completed).length;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ── App Bar
          SliverAppBar(
            expandedHeight: 0,
            floating: true,
            title: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    gradient: AppTheme.primaryGradient,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.bolt_rounded, color: Colors.white, size: 20),
                ),
                const SizedBox(width: 10),
                Text(
                  'CareerAI',
                  style: GoogleFonts.spaceGrotesk(
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined),
                color: AppTheme.textSecondary,
                onPressed: () {},
              ),
              const SizedBox(width: 4),
            ],
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([

                // ── Hero welcome card
                _WelcomeCard(profile: profile, score: score),
                const SizedBox(height: 20),

                // ── Score grid
                _ScoreGrid(score: score),
                const SizedBox(height: 24),

                // ── Current roadmap progress
                SectionHeader(
                  title: 'Your Roadmap',
                  subtitle: '$completedSteps of ${roadmap.length} steps done',
                  trailing: TextButton(
                    onPressed: () {},
                    child: Text('View all', style: TextStyle(color: AppTheme.accent)),
                  ),
                ),
                const SizedBox(height: 12),
                _RoadmapProgress(roadmap: roadmap),
                const SizedBox(height: 24),

                // ── Quick actions
                const SectionHeader(title: 'Quick Actions'),
                const SizedBox(height: 12),
                _QuickActions(),
                const SizedBox(height: 24),

                // ── GitHub streak
                _GitHubStreakCard(profile: profile),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _WelcomeCard extends StatelessWidget {
  final UserProfile profile;
  final ReadinessScore score;

  const _WelcomeCard({required this.profile, required this.score});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A2660), Color(0xFF0F1535)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.accent.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: AppTheme.accent.withOpacity(0.2),
                child: Text(
                  profile.name[0],
                  style: GoogleFonts.spaceGrotesk(
                    color: AppTheme.accent,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome back, ${profile.name.split(' ')[0]}! 👋',
                      style: GoogleFonts.spaceGrotesk(
                        color: AppTheme.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'Target: ${profile.targetRole ?? "Not set"}',
                      style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 13),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppTheme.warning.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppTheme.warning.withOpacity(0.4)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.local_fire_department, color: AppTheme.warning, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      '${profile.streak}d',
                      style: GoogleFonts.spaceGrotesk(
                        color: AppTheme.warning,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Career Readiness',
                      style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 12),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          score.overall.toStringAsFixed(1),
                          style: GoogleFonts.spaceGrotesk(
                            color: AppTheme.textPrimary,
                            fontSize: 32,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Text(
                            ' / 10',
                            style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 80,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: score.overall / 10,
                    backgroundColor: AppTheme.accent.withOpacity(0.15),
                    valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.accent),
                    minHeight: 8,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ScoreGrid extends StatelessWidget {
  final ReadinessScore score;
  const _ScoreGrid({required this.score});

  @override
  Widget build(BuildContext context) {
    final items = [
      ('Coding', score.coding, AppTheme.accent),
      ('Projects', score.projects, AppTheme.purple),
      ('Open Source', score.openSource, AppTheme.success),
      ('Sys Design', score.systemDesign, AppTheme.warning),
    ];

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 2.2,
      children: items.map((item) {
        return GlassCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              ScoreRing(
                score: item.$2,
                maxScore: 10,
                label: '',
                size: 44,
                color: item.$3,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item.$1,
                      style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 11),
                    ),
                    Text(
                      '${item.$2}/10',
                      style: GoogleFonts.spaceGrotesk(
                        color: AppTheme.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _RoadmapProgress extends StatelessWidget {
  final List<RoadmapItem> roadmap;
  const _RoadmapProgress({required this.roadmap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: roadmap.take(3).map((item) {
        final isCompleted = item.status == RoadmapStatus.completed;
        final isInProgress = item.status == RoadmapStatus.inProgress;
        final color = isCompleted
            ? AppTheme.success
            : isInProgress
                ? AppTheme.accent
                : AppTheme.textSecondary.withOpacity(0.3);

        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: GlassCard(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: color.withOpacity(0.4)),
                  ),
                  child: Icon(
                    isCompleted
                        ? Icons.check_rounded
                        : isInProgress
                            ? Icons.play_arrow_rounded
                            : Icons.lock_outline_rounded,
                    color: color,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: GoogleFonts.spaceGrotesk(
                          color: isCompleted || isInProgress
                              ? AppTheme.textPrimary
                              : AppTheme.textSecondary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'Month ${item.month} • ${item.estimatedHours}',
                        style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 11),
                      ),
                    ],
                  ),
                ),
                if (isInProgress)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppTheme.accent.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Active',
                      style: GoogleFonts.spaceGrotesk(
                        color: AppTheme.accent,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _QuickActions extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final actions = [
      ('📄', 'Analyze Resume', AppTheme.accent),
      ('🔍', 'Skill Gap', AppTheme.purple),
      ('🐙', 'GitHub', AppTheme.success),
      ('🎤', 'Mock Interview', AppTheme.warning),
    ];

    return Row(
      children: actions.map((a) {
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: a != actions.last ? 10 : 0),
            child: GlassCard(
              padding: const EdgeInsets.symmetric(vertical: 14),
              onTap: () {},
              child: Column(
                children: [
                  Text(a.$1, style: const TextStyle(fontSize: 22)),
                  const SizedBox(height: 6),
                  Text(
                    a.$2,
                    style: GoogleFonts.inter(
                      color: AppTheme.textSecondary,
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _GitHubStreakCard extends StatelessWidget {
  final UserProfile profile;
  const _GitHubStreakCard({required this.profile});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppTheme.success.withOpacity(0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.code_rounded, color: AppTheme.success, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${profile.streak}-Day Coding Streak! 🔥',
                  style: GoogleFonts.spaceGrotesk(
                    color: AppTheme.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Keep it up — consistency is your superpower',
                  style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
