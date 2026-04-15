# 🚀 AI Career Navigator

> Your complete AI-powered career development platform — from resume to job offer.

## Features

| Screen | Feature |
|---|---|
| 🏠 Home | Dashboard, score overview, streak tracker, quick actions |
| 📄 Resume | PDF/DOCX upload, AI skill extraction, ATS scoring, suggestions |
| 🔍 Skill Gap | Role-based gap analysis, category progress, skill chips |
| 🗺️ Roadmap | Month-by-month learning path, expandable steps, resources |
| 📊 Score | Career readiness score, career path matches, project recommendations |
| 🎤 Interview | AI mock interview, coding/behavioral/system design questions |
| 🐙 GitHub | Username analysis, language chart, AI feedback on repos |

---

## Tech Stack

- **Frontend**: Flutter (Dart)
- **Backend** (you build): FastAPI + Python
- **AI**: OpenAI API / Local LLMs
- **DB**: PostgreSQL + Chroma (vector DB)
- **Auth**: JWT tokens
- **File parsing**: pdfminer / python-docx

---

## Setup

### 1. Prerequisites
```bash
flutter --version   # Needs Flutter 3.10+
dart --version      # Needs Dart 3.0+
```

### 2. Clone & Install
```bash
git clone https://github.com/your-username/ai-career-navigator
cd ai-career-navigator
flutter pub get
```

### 3. Run
```bash
# Android
flutter run

# iOS
flutter run -d ios

# Web (for demo)
flutter run -d chrome

# Build release APK
flutter build apk --release
```

---

## Project Structure

```
lib/
├── main.dart                    # App entry + navigation
├── theme/
│   └── app_theme.dart           # Colors, fonts, theme
├── models/
│   └── models.dart              # All data models
├── services/
│   ├── api_service.dart         # Backend API calls
│   └── mock_data_service.dart   # Demo data (replace with API)
├── widgets/
│   └── common_widgets.dart      # Reusable UI components
└── screens/
    ├── home_screen.dart          # Dashboard
    ├── resume_screen.dart        # Resume upload & analysis
    ├── skill_gap_screen.dart     # Skill gap analyzer
    ├── roadmap_screen.dart       # Learning roadmap
    ├── github_screen.dart        # GitHub analyzer
    ├── score_screen.dart         # Readiness score + career paths
    └── interview_screen.dart     # AI interview prep
```

---

## Backend Integration

Replace `MockDataService` calls with `ApiService` calls:

```dart
// Before (demo mode)
final profile = MockDataService.getProfile();

// After (real backend)
final data = await ApiService.getProfile();
final profile = UserProfile.fromJson(data);
```

### Backend Endpoints Needed

```
POST /api/v1/auth/login
POST /api/v1/auth/register
POST /api/v1/resume/analyze       ← PDF upload → AI skill extraction
GET  /api/v1/resume/score
GET  /api/v1/skills/gap?role=...
GET  /api/v1/careers/paths
GET  /api/v1/roadmap?role=...
PATCH /api/v1/roadmap/steps/:id
POST /api/v1/github/analyze
GET  /api/v1/score
GET  /api/v1/projects/recommended
GET  /api/v1/interview/questions
POST /api/v1/interview/evaluate
```

---

## Suggested FastAPI Backend Stack

```python
# main requirements
fastapi
uvicorn
pdfminer.six        # PDF parsing
python-docx         # DOCX parsing
spacy               # NLP skill extraction
openai              # GPT-4 for analysis
chromadb            # Vector DB for skill matching
sqlalchemy          # ORM
psycopg2            # PostgreSQL
python-jose         # JWT auth
```

---

## Monetization Ideas (Startup)

| Tier | Price | Features |
|---|---|---|
| Free | ₹0 | Resume analysis, basic roadmap |
| Pro | ₹299/mo | GitHub analyzer, AI interviews, full roadmap |
| Team | ₹999/mo | Multiple users, analytics dashboard |

---

## Roadmap (Product)

- [ ] Add Supabase auth
- [ ] Integrate OpenAI for real resume analysis
- [ ] Add real job scraping (LinkedIn/Naukri)
- [ ] Add voice-based AI interview
- [ ] Add community features
- [ ] Launch on Play Store & App Store

---

## Contributing

1. Fork the repo
2. Create a feature branch
3. Submit a PR

---

**Built with Flutter + AI for the next generation of engineers. 🚀**
