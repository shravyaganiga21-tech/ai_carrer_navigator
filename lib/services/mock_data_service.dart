import '../models/models.dart';

/// Mock data service — replace with real API calls (FastAPI backend)
class MockDataService {
  static UserProfile getProfile() => UserProfile(
        id: 'u1',
        name: 'Arjun Sharma',
        email: 'arjun@example.com',
        targetRole: 'AI Engineer',
        readinessScore: 5.4,
        streak: 12,
        joinedAt: DateTime.now(),
        skills: [], // ✅ ADD THIS LINE
      );

  static List<SkillCategory> getSkillGap() => [
        const SkillCategory(
          name: 'Programming',
          emoji: '💻',
          skills: [
            Skill(
                name: 'Python',
                category: 'Programming',
                level: SkillLevel.intermediate,
                isRequired: true,
                hasUser: true,
                importance: 1.0),
            Skill(
                name: 'JavaScript',
                category: 'Programming',
                level: SkillLevel.beginner,
                isRequired: true,
                hasUser: true,
                importance: 0.8),
            Skill(
                name: 'System Design',
                category: 'Programming',
                level: SkillLevel.advanced,
                isRequired: true,
                hasUser: false,
                importance: 0.9),
            Skill(
                name: 'Algorithms & DS',
                category: 'Programming',
                level: SkillLevel.advanced,
                isRequired: true,
                hasUser: false,
                importance: 1.0),
          ],
        ),
        const SkillCategory(
          name: 'AI / ML',
          emoji: '🤖',
          skills: [
            Skill(
                name: 'ML Fundamentals',
                category: 'AI / ML',
                level: SkillLevel.beginner,
                isRequired: true,
                hasUser: true,
                importance: 1.0),
            Skill(
                name: 'Deep Learning',
                category: 'AI / ML',
                level: SkillLevel.intermediate,
                isRequired: true,
                hasUser: false,
                importance: 0.95),
            Skill(
                name: 'NLP',
                category: 'AI / ML',
                level: SkillLevel.intermediate,
                isRequired: true,
                hasUser: false,
                importance: 0.85),
            Skill(
                name: 'MLOps',
                category: 'AI / ML',
                level: SkillLevel.advanced,
                isRequired: true,
                hasUser: false,
                importance: 0.8),
            Skill(
                name: 'LLMs & Prompting',
                category: 'AI / ML',
                level: SkillLevel.intermediate,
                isRequired: true,
                hasUser: false,
                importance: 0.9),
          ],
        ),
        const SkillCategory(
          name: 'Cloud & DevOps',
          emoji: '☁️',
          skills: [
            Skill(
                name: 'Docker',
                category: 'Cloud & DevOps',
                level: SkillLevel.intermediate,
                isRequired: true,
                hasUser: false,
                importance: 0.85),
            Skill(
                name: 'AWS / GCP',
                category: 'Cloud & DevOps',
                level: SkillLevel.intermediate,
                isRequired: true,
                hasUser: false,
                importance: 0.8),
            Skill(
                name: 'CI/CD',
                category: 'Cloud & DevOps',
                level: SkillLevel.intermediate,
                isRequired: true,
                hasUser: false,
                importance: 0.75),
          ],
        ),
        const SkillCategory(
          name: 'Databases',
          emoji: '🗄️',
          skills: [
            Skill(
                name: 'SQL',
                category: 'Databases',
                level: SkillLevel.beginner,
                isRequired: true,
                hasUser: true,
                importance: 0.8),
            Skill(
                name: 'Vector Databases',
                category: 'Databases',
                level: SkillLevel.advanced,
                isRequired: true,
                hasUser: false,
                importance: 0.85),
            Skill(
                name: 'MongoDB',
                category: 'Databases',
                level: SkillLevel.intermediate,
                isRequired: false,
                hasUser: false,
                importance: 0.6),
          ],
        ),
      ];

  static List<CareerPath> getCareerPaths() => [
        const CareerPath(
          id: 'cp1',
          title: 'AI Engineer',
          emoji: '🤖',
          description:
              'Build and deploy AI/ML models at scale. Work on LLMs, pipelines, and production AI systems.',
          matchScore: 0.72,
          salaryRange: '₹18L – ₹45L',
          difficulty: 'High',
          topCompanies: [
            'Google',
            'OpenAI',
            'Microsoft',
            'NVIDIA',
            'Anthropic'
          ],
          requiredSkills: ['Python', 'Deep Learning', 'MLOps', 'Cloud', 'LLMs'],
          demandTrend: 'high',
        ),
        const CareerPath(
          id: 'cp2',
          title: 'Software Engineer',
          emoji: '👨‍💻',
          description:
              'Design and build scalable software systems. Covers full-stack, backend, and distributed systems.',
          matchScore: 0.85,
          salaryRange: '₹12L – ₹35L',
          difficulty: 'Medium',
          topCompanies: ['Amazon', 'Flipkart', 'Razorpay', 'Swiggy', 'Meta'],
          requiredSkills: [
            'Data Structures',
            'System Design',
            'Backend',
            'Databases'
          ],
          demandTrend: 'high',
        ),
        const CareerPath(
          id: 'cp3',
          title: 'Data Scientist',
          emoji: '📊',
          description:
              'Extract insights from data, build predictive models and drive business decisions.',
          matchScore: 0.65,
          salaryRange: '₹10L – ₹28L',
          difficulty: 'Medium',
          topCompanies: ['Walmart', 'Uber', 'Myntra', 'Zomato', 'PayTM'],
          requiredSkills: [
            'Python',
            'Statistics',
            'ML',
            'SQL',
            'Visualization'
          ],
          demandTrend: 'medium',
        ),
        const CareerPath(
          id: 'cp4',
          title: 'DevOps Engineer',
          emoji: '⚙️',
          description:
              'Build CI/CD pipelines, manage cloud infrastructure, and ensure system reliability.',
          matchScore: 0.40,
          salaryRange: '₹10L – ₹25L',
          difficulty: 'Medium',
          topCompanies: ['Infosys', 'TCS', 'Atlassian', 'HashiCorp', 'Datadog'],
          requiredSkills: ['Docker', 'Kubernetes', 'AWS', 'Linux', 'Terraform'],
          demandTrend: 'high',
        ),
      ];

  static List<RoadmapItem> getRoadmap() => [
        const RoadmapItem(
          id: 'r1',
          title: 'Python Advanced & DSA',
          description:
              'Master Python internals, OOP, and data structures & algorithms for coding interviews.',
          month: 1,
          week: 1,
          status: RoadmapStatus.completed,
          resources: ['LeetCode', 'Python Docs', 'CS50P'],
          skills: ['Python', 'Algorithms'],
          estimatedHours: '40 hrs',
          projectIdea: 'Build a CLI task manager with Python',
        ),
        const RoadmapItem(
          id: 'r2',
          title: 'Machine Learning Fundamentals',
          description:
              'Supervised/unsupervised learning, model evaluation, scikit-learn, pandas & numpy.',
          month: 2,
          week: 1,
          status: RoadmapStatus.inProgress,
          resources: ['fast.ai', 'Kaggle Learn', 'Coursera ML by Andrew Ng'],
          skills: ['ML', 'Python', 'Statistics'],
          estimatedHours: '60 hrs',
          projectIdea: 'Spam email classifier',
        ),
        const RoadmapItem(
          id: 'r3',
          title: 'Deep Learning & Neural Networks',
          description: 'CNNs, RNNs, Transformers, PyTorch / TensorFlow.',
          month: 3,
          week: 1,
          status: RoadmapStatus.locked,
          resources: ['fast.ai Part 2', 'PyTorch docs', "d2l.ai"],
          skills: ['Deep Learning', 'PyTorch'],
          estimatedHours: '80 hrs',
          projectIdea: 'Image classification model',
        ),
        const RoadmapItem(
          id: 'r4',
          title: 'LLMs & Prompt Engineering',
          description:
              'LangChain, RAG, vector databases, fine-tuning, deploying LLM apps.',
          month: 4,
          week: 1,
          status: RoadmapStatus.locked,
          resources: ['LangChain docs', 'OpenAI Cookbook', 'Chroma DB'],
          skills: ['LLMs', 'Vector DBs', 'RAG'],
          estimatedHours: '60 hrs',
          projectIdea: 'AI career assistant chatbot',
        ),
        const RoadmapItem(
          id: 'r5',
          title: 'MLOps & Model Deployment',
          description:
              'Docker, FastAPI, cloud deployment, monitoring, CI/CD for ML.',
          month: 5,
          week: 1,
          status: RoadmapStatus.locked,
          resources: ['MLflow', 'FastAPI docs', 'AWS SageMaker'],
          skills: ['Docker', 'Cloud', 'MLOps'],
          estimatedHours: '50 hrs',
          projectIdea: 'Deploy ML model as REST API',
        ),
        const RoadmapItem(
          id: 'r6',
          title: 'Interview Preparation & System Design',
          description:
              'Crack FAANG interviews: coding, behavioral, system design rounds.',
          month: 6,
          week: 1,
          status: RoadmapStatus.locked,
          resources: ['System Design Primer', 'NeetCode', 'Blind 75'],
          skills: ['System Design', 'DSA', 'Behavioral'],
          estimatedHours: '80 hrs',
        ),
      ];

  static List<Project> getProjects() => [
        const Project(
          id: 'p1',
          title: 'AI Resume Analyzer',
          description:
              'Build an app that parses resumes and extracts skills using NLP.',
          difficulty: ProjectDifficulty.beginner,
          techStack: ['Python', 'spaCy', 'FastAPI', 'React'],
          skills: ['NLP', 'Python', 'API Design'],
          estimatedTime: '2 weeks',
          impactScore: '8.5/10',
          isRecommended: true,
          githubTemplate: 'https://github.com',
          steps: [
            'Set up FastAPI backend',
            'Integrate spaCy for skill extraction',
            'Build React upload UI',
            'Deploy on Railway or Render',
          ],
        ),
        const Project(
          id: 'p2',
          title: 'AI Interview Coach',
          description:
              'A chatbot that conducts mock interviews and evaluates answers in real-time.',
          difficulty: ProjectDifficulty.intermediate,
          techStack: ['LangChain', 'OpenAI', 'Flutter', 'FastAPI'],
          skills: ['LLMs', 'Prompt Engineering', 'Flutter'],
          estimatedTime: '4 weeks',
          impactScore: '9.2/10',
          isRecommended: true,
          steps: [
            'Design question generation prompts',
            'Integrate OpenAI API',
            'Build conversation UI in Flutter',
            'Add answer evaluation & feedback',
            'Add score tracking',
          ],
        ),
        const Project(
          id: 'p3',
          title: 'Distributed Recommendation Engine',
          description:
              'Build a scalable content recommendation system with collaborative filtering.',
          difficulty: ProjectDifficulty.advanced,
          techStack: ['Python', 'Redis', 'Kafka', 'Docker', 'PostgreSQL'],
          skills: ['Distributed Systems', 'ML', 'System Design'],
          estimatedTime: '8 weeks',
          impactScore: '9.8/10',
          isRecommended: false,
          steps: [
            'Design system architecture',
            'Implement collaborative filtering',
            'Set up Kafka for event streaming',
            'Add Redis caching layer',
            'Containerize with Docker',
            'Write comprehensive tests',
          ],
        ),
      ];

  static ReadinessScore getReadinessScore() => ReadinessScore(
        coding: 7.0,
        projects: 6.0,
        openSource: 3.0,
        systemDesign: 2.0,
        communication: 6.5,
        overall: 5.4,
        lastUpdated: DateTime.now(),
      );

  static List<InterviewQuestion> getInterviewQuestions() => [
        const InterviewQuestion(
          id: 'iq1',
          question:
              'Explain the difference between supervised and unsupervised learning with examples.',
          type: QuestionType.behavioral,
          difficulty: 'Easy',
          category: 'Machine Learning',
          hint: 'Think about labeled vs unlabeled data',
          sampleAnswer:
              'Supervised learning uses labeled training data (e.g., email spam detection). Unsupervised learning finds patterns in unlabeled data (e.g., customer segmentation using K-Means).',
        ),
        const InterviewQuestion(
          id: 'iq2',
          question:
              'Design a URL shortening service like bit.ly. Walk me through your architecture.',
          type: QuestionType.systemDesign,
          difficulty: 'Medium',
          category: 'System Design',
          hint: 'Consider: hashing strategy, DB choice, caching, scale',
        ),
        const InterviewQuestion(
          id: 'iq3',
          question:
              'Given an array of integers, find the two numbers that add up to a target sum. Return their indices.',
          type: QuestionType.coding,
          difficulty: 'Easy',
          category: 'Arrays & Hashing',
          hint: 'Use a HashMap for O(n) solution',
          sampleAnswer:
              'Use a dictionary to store seen numbers and their indices. For each number, check if (target - num) exists in the dict.',
        ),
        const InterviewQuestion(
          id: 'iq4',
          question:
              'Tell me about a time you had to learn a new technology quickly under a deadline.',
          type: QuestionType.behavioral,
          difficulty: 'Medium',
          category: 'Behavioral',
          hint: 'Use the STAR method: Situation, Task, Action, Result',
        ),
        const InterviewQuestion(
          id: 'iq5',
          question:
              'What is backpropagation and how does gradient descent work in neural networks?',
          type: QuestionType.behavioral,
          difficulty: 'Medium',
          category: 'Deep Learning',
          hint: 'Explain chain rule and weight updates',
        ),
      ];

  static Map<String, dynamic> getGithubAnalysis() => {
        'username': 'arjun-sharma',
        'totalRepos': 12,
        'stars': 47,
        'followers': 23,
        'commitStreak': 12,
        'topLanguages': {'Python': 65, 'JavaScript': 25, 'Dart': 10},
        'score': 6.2,
        'strengths': [
          'Consistent commit history',
          'Good Python project variety',
          'Clean repo naming conventions',
        ],
        'improvements': [
          'Projects lack READMEs and documentation',
          'No backend API projects found',
          'Missing open source contributions',
          'No deployed/live projects',
        ],
        'repos': [
          {
            'name': 'ml-experiments',
            'stars': 12,
            'language': 'Python',
            'description': 'Various ML experiments'
          },
          {
            'name': 'portfolio-site',
            'stars': 8,
            'language': 'JavaScript',
            'description': 'Personal portfolio'
          },
          {
            'name': 'data-viz-projects',
            'stars': 15,
            'language': 'Python',
            'description': 'Data visualization'
          },
        ],
      };
}
