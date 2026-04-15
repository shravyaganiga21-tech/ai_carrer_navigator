import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../services/mock_data_service.dart';
import '../models/models.dart';

class RoadmapScreen extends StatefulWidget {
  const RoadmapScreen({super.key});

  @override
  State<RoadmapScreen> createState() => _RoadmapScreenState();
}

class _RoadmapScreenState extends State<RoadmapScreen> {
  late List<RoadmapItem> _roadmap;

  @override
  void initState() {
    super.initState();
    _roadmap = MockDataService.getRoadmap();
  }

  void _markComplete(String id) {
    setState(() {
      _roadmap = _roadmap.map((item) {
        if (item.id == id && item.status == RoadmapStatus.inProgress) {
          return item.copyWith(status: RoadmapStatus.completed);
        }
        return item;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final completed = _roadmap.where((r) => r.status == RoadmapStatus.completed).length;
    final total = _roadmap.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Learning Roadmap'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                '$completed/$total',
                style: GoogleFonts.spaceGrotesk(
                  color: AppTheme.accent,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          _ProgressHeader(completed: completed, total: total),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
              itemCount: _roadmap.length,
              itemBuilder: (context, index) {
                return _RoadmapCard(
                  item: _roadmap[index],
                  isLast: index == _roadmap.length - 1,
                  onMarkComplete: () => _markComplete(_roadmap[index].id),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressHeader extends StatelessWidget {
  final int completed;
  final int total;

  const _ProgressHeader({required this.completed, required this.total});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A2660), Color(0xFF0F1535)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.accent.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'AI Engineer Path',
                style: GoogleFonts.spaceGrotesk(
                  color: AppTheme.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '${((completed / total) * 100).round()}% Complete',
                style: GoogleFonts.spaceGrotesk(
                  color: AppTheme.accent,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: completed / total,
              backgroundColor: AppTheme.accent.withOpacity(0.15),
              valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.accent),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$completed steps completed',
                style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 12),
              ),
              Text(
                '${total - completed} remaining',
                style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RoadmapCard extends StatefulWidget {
  final RoadmapItem item;
  final bool isLast;
  final VoidCallback onMarkComplete;

  const _RoadmapCard({
    required this.item,
    required this.isLast,
    required this.onMarkComplete,
  });

  @override
  State<_RoadmapCard> createState() => _RoadmapCardState();
}

class _RoadmapCardState extends State<_RoadmapCard> {
  bool _expanded = false;

  Color get _color {
    switch (widget.item.status) {
      case RoadmapStatus.completed: return AppTheme.success;
      case RoadmapStatus.inProgress: return AppTheme.accent;
      case RoadmapStatus.locked: return AppTheme.textSecondary.withOpacity(0.3);
    }
  }

  IconData get _icon {
    switch (widget.item.status) {
      case RoadmapStatus.completed: return Icons.check_rounded;
      case RoadmapStatus.inProgress: return Icons.play_arrow_rounded;
      case RoadmapStatus.locked: return Icons.lock_outline_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLocked = widget.item.status == RoadmapStatus.locked;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Timeline
        Column(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _color.withOpacity(0.15),
                shape: BoxShape.circle,
                border: Border.all(color: _color, width: 2),
              ),
              child: Icon(_icon, color: _color, size: 18),
            ),
            if (!widget.isLast)
              Container(
                width: 2,
                height: 80,
                margin: const EdgeInsets.symmetric(vertical: 4),
                color: _color.withOpacity(0.2),
              ),
          ],
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: GestureDetector(
              onTap: isLocked ? null : () => setState(() => _expanded = !_expanded),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: widget.item.status == RoadmapStatus.inProgress
                        ? AppTheme.accent.withOpacity(0.4)
                        : Colors.white.withOpacity(0.05),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppTheme.surfaceLight,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            'Month ${widget.item.month}',
                            style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 10),
                          ),
                        ),
                        const Spacer(),
                        Text(
                          widget.item.estimatedHours,
                          style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 11),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.item.title,
                      style: GoogleFonts.spaceGrotesk(
                        color: isLocked ? AppTheme.textSecondary : AppTheme.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      widget.item.description,
                      style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 12),
                      maxLines: _expanded ? null : 2,
                      overflow: _expanded ? null : TextOverflow.ellipsis,
                    ),
                    if (_expanded) ...[
                      const SizedBox(height: 14),
                      // Skills
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: widget.item.skills.map((s) => Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppTheme.accent.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(s, style: GoogleFonts.inter(color: AppTheme.accent, fontSize: 11)),
                        )).toList(),
                      ),
                      const SizedBox(height: 12),
                      // Resources
                      Text(
                        'Resources',
                        style: GoogleFonts.spaceGrotesk(
                          color: AppTheme.textPrimary,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      ...widget.item.resources.map((r) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          children: [
                            const Icon(Icons.link_rounded, color: AppTheme.accent, size: 14),
                            const SizedBox(width: 6),
                            Text(r, style: GoogleFonts.inter(color: AppTheme.accent, fontSize: 12)),
                          ],
                        ),
                      )),
                      if (widget.item.projectIdea != null) ...[
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppTheme.purple.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppTheme.purple.withOpacity(0.2)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.lightbulb_outline, color: AppTheme.purple, size: 14),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  '💡 ${widget.item.projectIdea}',
                                  style: GoogleFonts.inter(color: AppTheme.purple, fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      if (widget.item.status == RoadmapStatus.inProgress) ...[
                        const SizedBox(height: 14),
                        GradientButton(
                          label: 'Mark as Complete ✓',
                          isFullWidth: true,
                          onTap: widget.onMarkComplete,
                        ),
                      ],
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
