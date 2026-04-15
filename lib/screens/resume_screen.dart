import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../services/mock_data_service.dart';

class ResumeScreen extends StatefulWidget {
  const ResumeScreen({super.key});

  @override
  State<ResumeScreen> createState() => _ResumeScreenState();
}

class _ResumeScreenState extends State<ResumeScreen> {
  bool _isAnalyzing = false;
  bool _analyzed = false;
  double _progress = 0;

  final _skills = ['Python', 'React', 'Git', 'SQL', 'Machine Learning basics', 'REST APIs'];
  final _improvements = [
    'Add quantified achievements (e.g., "Improved API speed by 40%")',
    'Include a GitHub link and portfolio URL',
    'Move skills section above experience for tech roles',
    'Add a brief professional summary at the top',
    'Specify ML project outcomes and datasets used',
  ];

  Future<void> _analyzeResume() async {
    setState(() { _isAnalyzing = true; _progress = 0; });
    for (int i = 1; i <= 10; i++) {
      await Future.delayed(const Duration(milliseconds: 250));
      setState(() { _progress = i / 10; });
    }
    setState(() { _isAnalyzing = false; _analyzed = true; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resume Intelligence')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!_analyzed) ...[
              _UploadZone(
                isAnalyzing: _isAnalyzing,
                progress: _progress,
                onUpload: _analyzeResume,
              ),
              const SizedBox(height: 20),
              _SupportedFormats(),
            ] else ...[
              _AnalysisComplete(),
              const SizedBox(height: 20),
              _ExtractedSkills(skills: _skills),
              const SizedBox(height: 20),
              _ResumeScore(),
              const SizedBox(height: 20),
              _Improvements(improvements: _improvements),
              const SizedBox(height: 20),
              GradientButton(
                label: 'Re-upload Resume',
                icon: Icons.upload_file_rounded,
                isFullWidth: true,
                onTap: () => setState(() { _analyzed = false; }),
              ),
            ],
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

class _UploadZone extends StatelessWidget {
  final bool isAnalyzing;
  final double progress;
  final VoidCallback onUpload;

  const _UploadZone({
    required this.isAnalyzing,
    required this.progress,
    required this.onUpload,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isAnalyzing ? null : onUpload,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 40),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isAnalyzing
                ? AppTheme.accent.withOpacity(0.6)
                : AppTheme.accent.withOpacity(0.25),
            width: 2,
          ),
        ),
        child: Column(
          children: [
            if (isAnalyzing) ...[
              SizedBox(
                width: 60,
                height: 60,
                child: CircularProgressIndicator(
                  value: progress,
                  backgroundColor: AppTheme.accent.withOpacity(0.15),
                  valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.accent),
                  strokeWidth: 4,
                  strokeCap: StrokeCap.round,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Analyzing your resume...',
                style: GoogleFonts.spaceGrotesk(
                  color: AppTheme.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _getAnalysisStep(progress),
                style: GoogleFonts.inter(color: AppTheme.accent, fontSize: 13),
              ),
            ] else ...[
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(Icons.upload_file_rounded, color: Colors.white, size: 34),
              ),
              const SizedBox(height: 18),
              Text(
                'Upload Your Resume',
                style: GoogleFonts.spaceGrotesk(
                  color: AppTheme.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Drag & drop or tap to upload\nPDF or DOCX • Max 10MB',
                style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 14),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              GradientButton(
                label: 'Choose File',
                icon: Icons.folder_open_rounded,
                onTap: onUpload,
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _getAnalysisStep(double progress) {
    if (progress < 0.3) return 'Parsing document structure...';
    if (progress < 0.6) return 'Extracting skills & experience...';
    if (progress < 0.85) return 'Building skill graph...';
    return 'Generating recommendations...';
  }
}

class _SupportedFormats extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'What we analyze',
            style: GoogleFonts.spaceGrotesk(
              color: AppTheme.textPrimary,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 14),
          ...['🎯 Skills & Technologies', '💼 Work Experience', '🎓 Education & Certifications',
              '🚀 Projects & Impact', '📊 ATS Compatibility Score'].map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                Text(item.split(' ')[0], style: const TextStyle(fontSize: 16)),
                const SizedBox(width: 8),
                Text(
                  item.substring(item.indexOf(' ') + 1),
                  style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 13),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }
}

class _AnalysisComplete extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.success.withOpacity(0.1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.success.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle_rounded, color: AppTheme.success, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Resume analyzed successfully!',
                  style: GoogleFonts.spaceGrotesk(
                    color: AppTheme.success,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Found 6 skills • 3 projects • 2 years experience',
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

class _ExtractedSkills extends StatelessWidget {
  final List<String> skills;
  const _ExtractedSkills({required this.skills});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Extracted Skills', subtitle: '6 skills identified'),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: skills.map((s) => SkillChip(label: s, owned: true)).toList(),
          ),
        ],
      ),
    );
  }
}

class _ResumeScore extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final categories = [
      ('ATS Score', 0.72, AppTheme.accent),
      ('Impact', 0.55, AppTheme.purple),
      ('Clarity', 0.80, AppTheme.success),
      ('Keywords', 0.62, AppTheme.warning),
    ];

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Resume Score'),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: categories.map((c) => ScoreRing(
              score: c.$2 * 10,
              maxScore: 10,
              label: c.$1,
              size: 68,
              color: c.$3,
            )).toList(),
          ),
        ],
      ),
    );
  }
}

class _Improvements extends StatelessWidget {
  final List<String> improvements;
  const _Improvements({required this.improvements});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Suggestions', subtitle: 'AI-powered resume tips'),
          const SizedBox(height: 14),
          ...improvements.asMap().entries.map((e) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: AppTheme.accent.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Center(
                    child: Text(
                      '${e.key + 1}',
                      style: GoogleFonts.spaceGrotesk(
                        color: AppTheme.accent,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    e.value,
                    style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 13),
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
