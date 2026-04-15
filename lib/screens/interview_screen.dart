import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../services/mock_data_service.dart';
import '../models/models.dart';

class InterviewScreen extends StatefulWidget {
  const InterviewScreen({super.key});

  @override
  State<InterviewScreen> createState() => _InterviewScreenState();
}

class _InterviewScreenState extends State<InterviewScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _types = ['All', 'Coding', 'System Design', 'Behavioral'];
  String _selected = 'All';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _types.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<InterviewQuestion> get _filtered {
    final all = MockDataService.getInterviewQuestions();
    if (_selected == 'All') return all;
    return all.where((q) {
      switch (_selected) {
        case 'Coding': return q.type == QuestionType.coding;
        case 'System Design': return q.type == QuestionType.systemDesign;
        case 'Behavioral': return q.type == QuestionType.behavioral;
        default: return true;
      }
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Interview Prep')),
      body: Column(
        children: [
          _FilterBar(
            types: _types,
            selected: _selected,
            onSelect: (t) => setState(() => _selected = t),
          ),
          _MockInterviewBanner(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
              itemCount: _filtered.length,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _QuestionCard(question: _filtered[index]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterBar extends StatelessWidget {
  final List<String> types;
  final String selected;
  final ValueChanged<String> onSelect;

  const _FilterBar({required this.types, required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      margin: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: types.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final isSelected = types[index] == selected;
          return GestureDetector(
            onTap: () => onSelect(types[index]),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                gradient: isSelected ? AppTheme.primaryGradient : null,
                color: isSelected ? null : AppTheme.surface,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isSelected ? Colors.transparent : Colors.white.withOpacity(0.05),
                ),
              ),
              child: Center(
                child: Text(
                  types[index],
                  style: GoogleFonts.spaceGrotesk(
                    color: isSelected ? Colors.white : AppTheme.textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _MockInterviewBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 14, 20, 0),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A1040), Color(0xFF0F1535)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.purple.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppTheme.purple.withOpacity(0.2),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.mic_rounded, color: AppTheme.purple, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Start AI Mock Interview', style: GoogleFonts.spaceGrotesk(
                  color: AppTheme.textPrimary, fontSize: 14, fontWeight: FontWeight.w600,
                )),
                Text('Real-time evaluation & feedback', style: GoogleFonts.inter(
                  color: AppTheme.textSecondary, fontSize: 12,
                )),
              ],
            ),
          ),
          GestureDetector(
            onTap: () => _showMockInterview(context),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: AppTheme.purple.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppTheme.purple.withOpacity(0.4)),
              ),
              child: Text('Start', style: GoogleFonts.spaceGrotesk(
                color: AppTheme.purple, fontSize: 13, fontWeight: FontWeight.w600,
              )),
            ),
          ),
        ],
      ),
    );
  }

  void _showMockInterview(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: AppTheme.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.mic_rounded, color: AppTheme.purple, size: 48),
              const SizedBox(height: 16),
              Text('AI Mock Interview', style: GoogleFonts.spaceGrotesk(
                color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.w700,
              )),
              const SizedBox(height: 8),
              Text(
                'Connect your OpenAI API key in settings to unlock real-time AI interviews with voice & text evaluation.',
                style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 13),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              GradientButton(
                label: 'Configure API Key',
                isFullWidth: true,
                gradient: const LinearGradient(
                  colors: [AppTheme.purple, Color(0xFF6D28D9)],
                ),
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuestionCard extends StatefulWidget {
  final InterviewQuestion question;
  const _QuestionCard({required this.question});

  @override
  State<_QuestionCard> createState() => _QuestionCardState();
}

class _QuestionCardState extends State<_QuestionCard> {
  bool _showAnswer = false;
  bool _showHint = false;

  Color get _typeColor {
    switch (widget.question.type) {
      case QuestionType.coding: return AppTheme.accent;
      case QuestionType.systemDesign: return AppTheme.purple;
      case QuestionType.behavioral: return AppTheme.warning;
    }
  }

  String get _typeLabel {
    switch (widget.question.type) {
      case QuestionType.coding: return '💻 Coding';
      case QuestionType.systemDesign: return '🏗️ System Design';
      case QuestionType.behavioral: return '🗣️ Behavioral';
    }
  }

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: _typeColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(_typeLabel, style: GoogleFonts.spaceGrotesk(
                  color: _typeColor, fontSize: 11, fontWeight: FontWeight.w600,
                )),
              ),
              const SizedBox(width: 8),
              DifficultyBadge(difficulty: widget.question.difficulty),
              const Spacer(),
              Text(widget.question.category, style: GoogleFonts.inter(
                color: AppTheme.textSecondary, fontSize: 11,
              )),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            widget.question.question,
            style: GoogleFonts.spaceGrotesk(
              color: AppTheme.textPrimary, fontSize: 14, fontWeight: FontWeight.w600, height: 1.5,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              if (widget.question.hint != null)
                GestureDetector(
                  onTap: () => setState(() => _showHint = !_showHint),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                    decoration: BoxDecoration(
                      color: AppTheme.warning.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppTheme.warning.withOpacity(0.2)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.lightbulb_outline, color: AppTheme.warning, size: 14),
                        const SizedBox(width: 6),
                        Text(_showHint ? 'Hide Hint' : 'Show Hint', style: GoogleFonts.inter(
                          color: AppTheme.warning, fontSize: 12,
                        )),
                      ],
                    ),
                  ),
                ),
              const Spacer(),
              if (widget.question.sampleAnswer != null)
                GestureDetector(
                  onTap: () => setState(() => _showAnswer = !_showAnswer),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                    decoration: BoxDecoration(
                      color: AppTheme.success.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppTheme.success.withOpacity(0.2)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.visibility_outlined, color: AppTheme.success, size: 14),
                        const SizedBox(width: 6),
                        Text(_showAnswer ? 'Hide' : 'Sample Answer', style: GoogleFonts.inter(
                          color: AppTheme.success, fontSize: 12,
                        )),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          if (_showHint && widget.question.hint != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.warning.withOpacity(0.08),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppTheme.warning.withOpacity(0.2)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('💡 ', style: TextStyle(fontSize: 14)),
                  Expanded(child: Text(widget.question.hint!, style: GoogleFonts.inter(
                    color: AppTheme.warning, fontSize: 13,
                  ))),
                ],
              ),
            ),
          ],
          if (_showAnswer && widget.question.sampleAnswer != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.success.withOpacity(0.08),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppTheme.success.withOpacity(0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Sample Answer', style: GoogleFonts.spaceGrotesk(
                    color: AppTheme.success, fontSize: 12, fontWeight: FontWeight.w600,
                  )),
                  const SizedBox(height: 6),
                  Text(widget.question.sampleAnswer!, style: GoogleFonts.inter(
                    color: AppTheme.textSecondary, fontSize: 13, height: 1.5,
                  )),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
