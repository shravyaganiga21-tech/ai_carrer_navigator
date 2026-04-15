import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../services/mock_data_service.dart';

class GitHubScreen extends StatefulWidget {
  const GitHubScreen({super.key});

  @override
  State<GitHubScreen> createState() => _GitHubScreenState();
}

class _GitHubScreenState extends State<GitHubScreen> {
  bool _connected = false;
  bool _loading = false;
  final _controller = TextEditingController();

  Future<void> _connect() async {
    if (_controller.text.isEmpty) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(seconds: 2));
    setState(() { _loading = false; _connected = true; });
  }

  @override
  Widget build(BuildContext context) {
    final data = MockDataService.getGithubAnalysis();

    return Scaffold(
      appBar: AppBar(title: const Text('GitHub Analyzer')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            if (!_connected) ...[
              _ConnectGitHub(
                controller: _controller,
                loading: _loading,
                onConnect: _connect,
              ),
            ] else ...[
              _GitHubProfile(data: data),
              const SizedBox(height: 16),
              _LanguageChart(data: data),
              const SizedBox(height: 16),
              _AIFeedback(data: data),
              const SizedBox(height: 16),
              _ReposList(data: data),
            ],
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

class _ConnectGitHub extends StatelessWidget {
  final TextEditingController controller;
  final bool loading;
  final VoidCallback onConnect;

  const _ConnectGitHub({
    required this.controller,
    required this.loading,
    required this.onConnect,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.06)),
          ),
          child: Column(
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: AppTheme.surfaceLight,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(Icons.code_rounded, color: AppTheme.success, size: 36),
              ),
              const SizedBox(height: 20),
              Text(
                'Connect Your GitHub',
                style: GoogleFonts.spaceGrotesk(
                  color: AppTheme.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Get AI-powered insights on your repositories, code quality, and portfolio strength.',
                style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 14),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              TextField(
                controller: controller,
                decoration: const InputDecoration(
                  hintText: 'Enter GitHub username',
                  prefixIcon: Icon(Icons.alternate_email, color: AppTheme.textSecondary),
                ),
                style: const TextStyle(color: AppTheme.textPrimary),
              ),
              const SizedBox(height: 16),
              loading
                  ? const Center(child: CircularProgressIndicator(color: AppTheme.success))
                  : GradientButton(
                      label: 'Analyze GitHub Profile',
                      icon: Icons.search_rounded,
                      isFullWidth: true,
                      gradient: AppTheme.successGradient,
                      onTap: onConnect,
                    ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('What we analyze', style: GoogleFonts.spaceGrotesk(
                color: AppTheme.textPrimary, fontSize: 14, fontWeight: FontWeight.w600,
              )),
              const SizedBox(height: 12),
              ...['📁 Repository complexity & quality', '💬 Commit frequency & patterns',
                  '🗣️ Languages & frameworks used', '📖 Documentation quality',
                  '🌐 Open source contributions'].map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(item, style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 13)),
              )),
            ],
          ),
        ),
      ],
    );
  }
}

class _GitHubProfile extends StatelessWidget {
  final Map<String, dynamic> data;
  const _GitHubProfile({required this.data});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              gradient: AppTheme.successGradient,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Text(
                (data['username'] as String)[0].toUpperCase(),
                style: GoogleFonts.spaceGrotesk(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '@${data['username']}',
                  style: GoogleFonts.spaceGrotesk(
                    color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.w600,
                  ),
                ),
                Row(
                  children: [
                    _statPill('${data['totalRepos']} repos'),
                    const SizedBox(width: 6),
                    _statPill('⭐ ${data['stars']}'),
                    const SizedBox(width: 6),
                    _statPill('👥 ${data['followers']}'),
                  ],
                ),
              ],
            ),
          ),
          ScoreRing(
            score: (data['score'] as num).toDouble(),
            maxScore: 10,
            label: 'Score',
            size: 64,
            color: AppTheme.success,
          ),
        ],
      ),
    );
  }

  Widget _statPill(String text) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: AppTheme.surfaceLight,
      borderRadius: BorderRadius.circular(6),
    ),
    child: Text(text, style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 11)),
  );
}

class _LanguageChart extends StatelessWidget {
  final Map<String, dynamic> data;
  const _LanguageChart({required this.data});

  @override
  Widget build(BuildContext context) {
    final langs = data['topLanguages'] as Map<String, int>;
    final colors = [AppTheme.accent, AppTheme.purple, AppTheme.success];

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Languages'),
          const SizedBox(height: 14),
          ...langs.entries.toList().asMap().entries.map((e) {
            final color = colors[e.key % colors.length];
            final val = e.value.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  SizedBox(
                    width: 90,
                    child: Text(e.value.key, style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 13)),
                  ),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: val / 100,
                        backgroundColor: AppTheme.surfaceLight,
                        valueColor: AlwaysStoppedAnimation<Color>(color),
                        minHeight: 8,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text('$val%', style: GoogleFonts.spaceGrotesk(
                    color: color, fontSize: 12, fontWeight: FontWeight.w600,
                  )),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _AIFeedback extends StatelessWidget {
  final Map<String, dynamic> data;
  const _AIFeedback({required this.data});

  @override
  Widget build(BuildContext context) {
    final strengths = data['strengths'] as List<String>;
    final improvements = data['improvements'] as List<String>;

    return Column(
      children: [
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                const Icon(Icons.thumb_up_outlined, color: AppTheme.success, size: 18),
                const SizedBox(width: 8),
                Text('Strengths', style: GoogleFonts.spaceGrotesk(
                  color: AppTheme.success, fontSize: 14, fontWeight: FontWeight.w600,
                )),
              ]),
              const SizedBox(height: 10),
              ...strengths.map((s) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('✓ ', style: TextStyle(color: AppTheme.success)),
                    Expanded(child: Text(s, style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 13))),
                  ],
                ),
              )),
            ],
          ),
        ),
        const SizedBox(height: 12),
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                const Icon(Icons.tips_and_updates_outlined, color: AppTheme.warning, size: 18),
                const SizedBox(width: 8),
                Text('AI Suggestions', style: GoogleFonts.spaceGrotesk(
                  color: AppTheme.warning, fontSize: 14, fontWeight: FontWeight.w600,
                )),
              ]),
              const SizedBox(height: 10),
              ...improvements.map((s) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('→ ', style: TextStyle(color: AppTheme.warning)),
                    Expanded(child: Text(s, style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 13))),
                  ],
                ),
              )),
            ],
          ),
        ),
      ],
    );
  }
}

class _ReposList extends StatelessWidget {
  final Map<String, dynamic> data;
  const _ReposList({required this.data});

  @override
  Widget build(BuildContext context) {
    final repos = data['repos'] as List<Map<String, dynamic>>;
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Top Repositories'),
          const SizedBox(height: 14),
          ...repos.map((repo) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.folder_rounded, color: AppTheme.accent, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(repo['name'], style: GoogleFonts.spaceGrotesk(
                        color: AppTheme.textPrimary, fontSize: 13, fontWeight: FontWeight.w600,
                      )),
                      Text(repo['description'], style: GoogleFonts.inter(
                        color: AppTheme.textSecondary, fontSize: 11,
                      )),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(children: [
                      const Icon(Icons.star_rounded, color: AppTheme.warning, size: 13),
                      const SizedBox(width: 3),
                      Text('${repo['stars']}', style: GoogleFonts.inter(
                        color: AppTheme.warning, fontSize: 12, fontWeight: FontWeight.w600,
                      )),
                    ]),
                    Text(repo['language'], style: GoogleFonts.inter(color: AppTheme.textSecondary, fontSize: 11)),
                  ],
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }
}
