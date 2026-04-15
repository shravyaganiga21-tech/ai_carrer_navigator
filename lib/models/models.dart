// ──────────────────────────────────────────────
// models/user_profile.dart
// ──────────────────────────────────────────────

class UserProfile {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;
  final List<String> skills;
  final String? targetRole;
  final double readinessScore;
  final int streak;
  final DateTime joinedAt;

  const UserProfile({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
    required this.skills,
    this.targetRole,
    required this.readinessScore,
    required this.streak,
    required this.joinedAt,
  });

  factory UserProfile.empty() => UserProfile(
    id: '',
    name: 'Student',
    email: '',
    skills: [],
    readinessScore: 0,
    streak: 0,
    joinedAt: DateTime.now(),
  );
}

// ──────────────────────────────────────────────
// models/skill.dart
// ──────────────────────────────────────────────

enum SkillLevel { beginner, intermediate, advanced, expert }

class Skill {
  final String name;
  final String category;
  final SkillLevel level;
  final bool isRequired;
  final bool hasUser;
  final double importance; // 0.0 - 1.0

  const Skill({
    required this.name,
    required this.category,
    required this.level,
    required this.isRequired,
    required this.hasUser,
    required this.importance,
  });
}

class SkillCategory {
  final String name;
  final String emoji;
  final List<Skill> skills;

  const SkillCategory({
    required this.name,
    required this.emoji,
    required this.skills,
  });

  int get owned => skills.where((s) => s.hasUser).length;
  int get total => skills.length;
  double get progress => total == 0 ? 0 : owned / total;
}

// ──────────────────────────────────────────────
// models/career_path.dart
// ──────────────────────────────────────────────

class CareerPath {
  final String id;
  final String title;
  final String emoji;
  final String description;
  final double matchScore;     // 0.0 - 1.0
  final String salaryRange;
  final String difficulty;
  final List<String> topCompanies;
  final List<String> requiredSkills;
  final String demandTrend;   // 'high' | 'medium' | 'low'

  const CareerPath({
    required this.id,
    required this.title,
    required this.emoji,
    required this.description,
    required this.matchScore,
    required this.salaryRange,
    required this.difficulty,
    required this.topCompanies,
    required this.requiredSkills,
    required this.demandTrend,
  });
}

// ──────────────────────────────────────────────
// models/roadmap_item.dart
// ──────────────────────────────────────────────

enum RoadmapStatus { locked, inProgress, completed }

class RoadmapItem {
  final String id;
  final String title;
  final String description;
  final int month;
  final int week;
  final RoadmapStatus status;
  final List<String> resources;
  final List<String> skills;
  final String estimatedHours;
  final String? projectIdea;

  const RoadmapItem({
    required this.id,
    required this.title,
    required this.description,
    required this.month,
    required this.week,
    required this.status,
    required this.resources,
    required this.skills,
    required this.estimatedHours,
    this.projectIdea,
  });

  RoadmapItem copyWith({RoadmapStatus? status}) {
    return RoadmapItem(
      id: id,
      title: title,
      description: description,
      month: month,
      week: week,
      status: status ?? this.status,
      resources: resources,
      skills: skills,
      estimatedHours: estimatedHours,
      projectIdea: projectIdea,
    );
  }
}

// ──────────────────────────────────────────────
// models/project.dart
// ──────────────────────────────────────────────

enum ProjectDifficulty { beginner, intermediate, advanced }

class Project {
  final String id;
  final String title;
  final String description;
  final ProjectDifficulty difficulty;
  final List<String> techStack;
  final List<String> skills;
  final String estimatedTime;
  final String impactScore;
  final bool isRecommended;
  final String? githubTemplate;
  final List<String> steps;

  const Project({
    required this.id,
    required this.title,
    required this.description,
    required this.difficulty,
    required this.techStack,
    required this.skills,
    required this.estimatedTime,
    required this.impactScore,
    required this.isRecommended,
    this.githubTemplate,
    required this.steps,
  });
}

// ──────────────────────────────────────────────
// models/readiness_score.dart
// ──────────────────────────────────────────────

class ReadinessScore {
  final double coding;
  final double projects;
  final double openSource;
  final double systemDesign;
  final double communication;
  final double overall;
  final DateTime lastUpdated;

  const ReadinessScore({
    required this.coding,
    required this.projects,
    required this.openSource,
    required this.systemDesign,
    required this.communication,
    required this.overall,
    required this.lastUpdated,
  });

  factory ReadinessScore.empty() => ReadinessScore(
    coding: 0,
    projects: 0,
    openSource: 0,
    systemDesign: 0,
    communication: 0,
    overall: 0,
    lastUpdated: DateTime.now(),
  );
}

// ──────────────────────────────────────────────
// models/interview_question.dart
// ──────────────────────────────────────────────

enum QuestionType { coding, behavioral, systemDesign }

class InterviewQuestion {
  final String id;
  final String question;
  final QuestionType type;
  final String difficulty;
  final String? hint;
  final String? sampleAnswer;
  final String category;

  const InterviewQuestion({
    required this.id,
    required this.question,
    required this.type,
    required this.difficulty,
    this.hint,
    this.sampleAnswer,
    required this.category,
  });
}
