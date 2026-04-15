import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../services/mock_data_service.dart';
import '../models/models.dart';

class ScoreScreen extends StatelessWidget {
  const ScoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final score = MockDataService.getReadinessScore();
    final paths = MockDataService.getCareerPaths();
    final projects = MockDataService.getProjects();

    return Scaffold(
      appBar: AppBar(title: const Text('Career Readiness')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _OverallScoreCard(score: score),
            const SizedBox(height: 20),
            _ScoreBreakdown(score: score),
            const SizedBox(height: 24),
            const SectionHeader(title: 'Career Path Matches', subtitle: 'Based on your current skills'),
            const SizedBox(height: 12),
            ...paths.map((p) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _CareerPathCard(path: p),
            )),
            const SizedBox(height: 24),
            const SectionHeader(title: 'Recommended Projects', subtitle: 'Build these to boost your score'),
            const SizedBox(height: 12),
            ...projects.map((p) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _ProjectCard(project: p),
            )),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

class _OverallScoreCard extends StatelessWidget {
  final ReadinessScore score;
  const _OverallScoreCard({required this.score});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A2660), Color(0xFF0F1535)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.accent.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Overall Score', style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 13)),
                const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      score.overall.toStringAsFixed(1),
                      style: GoogleFonts.spaceGrotesk(
                        color: AppTheme.textPrimary,
                        fontSize: 52,
                        fontWeight: FontWeight.w700,
                        height: 1,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(' /10', style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 18)),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.warning.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppTheme.warning.withOpacity(0.3)),
                  ),
                  child: Text(
                    '🚀 Intermediate Level',
                    style: GoogleFonts.spaceGrotesk(
                      color: AppTheme.warning,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'You need 7.5+ to confidently apply to top companies.',
                  style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 12),
                ),
              ],
            ),
          ),
          ScoreRing(
            score: score.overall,
            maxScore: 10,
            label: 'Readiness',
            size: 100,
            color: AppTheme.accent,
          ),
        ],
      ),
    );
  }
}

class _ScoreBreakdown extends StatelessWidget {
  final ReadinessScore score;
  const _ScoreBreakdown({required this.score});

  @override
  Widget build(BuildContext context) {
    final breakdown = [
      ('💻 Coding Skills', score.coding, AppTheme.accent),
      ('🚀 Projects', score.projects, AppTheme.purple),
      ('🌐 Open Source', score.openSource, AppTheme.success),
      ('🏗️ System Design', score.systemDesign, AppTheme.error),
      ('🗣️ Communication', score.communication, AppTheme.warning),
    ];

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Score Breakdown'),
          const SizedBox(height: 16),
          ...breakdown.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(item.$1, style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 13)),
                    Text(
                      '${item.$2}/10',
                      style: GoogleFonts.spaceGrotesk(
                        color: item.$3,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: item.$2 / 10,
                    backgroundColor: item.$3.withOpacity(0.1),
                    valueColor: AlwaysStoppedAnimation<Color>(item.$3),
                    minHeight: 7,
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }
}

class _CareerPathCard extends StatelessWidget {
  final CareerPath path;
  const _CareerPathCard({required this.path});

  @override
  Widget build(BuildContext context) {
    final matchPercent = (path.matchScore * 100).round();
    final matchColor = path.matchScore >= 0.75
        ? AppTheme.success
        : path.matchScore >= 0.5
            ? AppTheme.warning
            : AppTheme.error;

    return GlassCard(
      onTap: () => _showPathDetail(context, path),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(path.emoji, style: const TextStyle(fontSize: 28)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(path.title, style: GoogleFonts.spaceGrotesk(
                      color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.w600,
                    )),
                    Text(path.salaryRange, style: GoogleFonts.inter(color: AppTheme.success, fontSize: 13)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '$matchPercent%',
                    style: GoogleFonts.spaceGrotesk(
                      color: matchColor, fontSize: 20, fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text('match', style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 11)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: path.matchScore,
              backgroundColor: matchColor.withOpacity(0.1),
              valueColor: AlwaysStoppedAnimation<Color>(matchColor),
              minHeight: 5,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              DifficultyBadge(difficulty: path.difficulty),
              const SizedBox(width: 8),
              TrendBadge(trend: path.demandTrend),
              const Spacer(),
              const Icon(Icons.arrow_forward_ios_rounded, color: AppTheme.textSecondary, size: 12),
            ],
          ),
        ],
      ),
    );
  }

  void _showPathDetail(BuildContext context, CareerPath path) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(children: [
              Text(path.emoji, style: const TextStyle(fontSize: 32)),
              const SizedBox(width: 12),
              Text(path.title, style: GoogleFonts.spaceGrotesk(
                color: AppTheme.textPrimary, fontSize: 20, fontWeight: FontWeight.w700,
              )),
            ]),
            const SizedBox(height: 12),
            Text(path.description, style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 14)),
            const SizedBox(height: 16),
            Text('Required Skills', style: GoogleFonts.spaceGrotesk(
              color: AppTheme.textPrimary, fontSize: 14, fontWeight: FontWeight.w600,
            )),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: path.requiredSkills.map(
              (s) => SkillChip(label: s, owned: false, compact: true),
            ).toList()),
            const SizedBox(height: 16),
            Text('Top Companies', style: GoogleFonts.spaceGrotesk(
              color: AppTheme.textPrimary, fontSize: 14, fontWeight: FontWeight.w600,
            )),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: path.topCompanies.map((c) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.accent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(c, style: GoogleFonts.inter(color: AppTheme.accent, fontSize: 13)),
            )).toList()),
            const SizedBox(height: 20),
            GradientButton(label: 'Set as Target Role', isFullWidth: true, onTap: () => Navigator.pop(context)),
          ],
        ),
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  final Project project;
  const _ProjectCard({required this.project});

  @override
  Widget build(BuildContext context) {
    final diffColor = project.difficulty == ProjectDifficulty.beginner
        ? AppTheme.success
        : project.difficulty == ProjectDifficulty.intermediate
            ? AppTheme.warning
            : AppTheme.error;

    final diffLabel = project.difficulty == ProjectDifficulty.beginner
        ? 'Beginner'
        : project.difficulty == ProjectDifficulty.intermediate
            ? 'Intermediate'
            : 'Advanced';

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (project.isRecommended)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text('⭐ Recommended', style: GoogleFonts.spaceGrotesk(
                  color: Colors.white, fontSize: 10, fontWeight: FontWeight.w600,
                )),
              ),
            ),
          Text(project.title, style: GoogleFonts.spaceGrotesk(
            color: AppTheme.textPrimary, fontSize: 15, fontWeight: FontWeight.w600,
          )),
          const SizedBox(height: 4),
          Text(project.description, style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 13)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: project.techStack.map((t) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppTheme.surfaceLight,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(t, style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 11)),
            )).toList(),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              DifficultyBadge(difficulty: diffLabel),
              const SizedBox(width: 8),
              Icon(Icons.timer_outlined, color: AppTheme.textSecondary, size: 13),
              const SizedBox(width: 4),
              Text(project.estimatedTime, style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 11)),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppTheme.success.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text('Impact: ${project.impactScore}', style: GoogleFonts.spaceGrotesk(
                  color: AppTheme.success, fontSize: 11, fontWeight: FontWeight.w600,
                )),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
