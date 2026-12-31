# AGENTS.md

## Repo state (read this first)
- This is a Flutter implementation of **AskBack** — a local-first comment analyzer that turns repeat questions in post comments into ranked content ideas (hooks, timed scripts, multi-language captions, plan/schedule, teleprompter, shareable story cards).
- The spec is primarily in `AskBack_Flutter_Implementation_Prompt.txt` and UI flows in `AskBack_Tom_Violet_Flows.html` (both at the repo root).
- This Flutter project was bootstrapped from the spec; see `pubspec.yaml` for dependencies.

## Architecture & conventions (from spec)
- **Local-first** (Phase 1): all data on device using Hive + `SharedPreferences` for theme/onboarding/session. Repository interfaces are designed so Firebase can replace implementations later — **do not implement Firebase in Phase 1**.
- **Persona**: Tom (`tom.creates`), India-focused, food/travel/fitness only. **Do not use mic/camera/gear examples.**
- **Language**: EN + Hindi + Hinglish. Naive language detection: Devanagari → hi; mixed Latin+Hindi → hinglish; else en.
- **Seed data**: 3 required topics (15-min weeknight dinner, Goa 3-day itinerary, Beginner home workout) with sample comments, hooks, scripts, captions.
- **Stack**: Flutter 3.24+, Material 3, null-safety, `freezed` + `json_serializable`, Riverpod (or Bloc), `go_router`, `google_fonts` (Bricolage Grotesque + Inter).
- **Tab shell**: Today | Ideas | Plan | Insights | Me.
- **Theme**: Tom Violet dark (default) + light mode. Persisted locally.

## Commands (verified working)
- `flutter pub get` — resolve dependencies
- `flutter pub run build_runner build` — generate freezed/json code
- `flutter run` — run the app (currently web/chrome-dependent)
- `flutter create ask_back_app` — already done; project is at `/root/projects/ask_back_app/`

## Key directories (structured per spec)
- `lib/core/theme/app_theme.dart` — Tom Violet theming
- `lib/core/routing/app_router.dart` — go_router config with shell tabs
- `lib/domain/models/` — freezed models (UserProfile, RawComment, TopicIdea, PlanItem, AnalysisRun, PostRef, ShareCardConfig, CollabLink)
- `lib/domain/services/analysis_service.dart` — parse → filter spam → detect lang → cluster → generate hooks/scripts/captions → save AnalysisRun
- `lib/data/repositories/` — repository interfaces + Local* implementations (Hive abstraction for Firebase swapping)
- `lib/features/onboarding/` — OnboardingScreen (3 slides → Connect)
- `lib/features/connect/` — ConnectScreen (toggle IG/YT/TikTok, paste comments, trigger analyse)
- `lib/features/today/` — TodayScreen (empty state / ranked cards by askCTA)
- `lib/features/ideas/` — IdeasScreen (list sorted by askCount, filter chips, hook chips, script open, add to plan)
- `lib/features/plan/` — PlanScreen (week Mon–Sun, best-time heuristic, day chips, mark posted)
- `lib/features/insights/` — InsightsScreen (range chips 7/30d, language mix bars, history of analysis runs)
- `lib/features/collab/` — CollabScreen (editor brief, share link, output languages, reply templates)
- `lib/features/account/` — AccountScreen (profile, Go PRO ₹499/₹4999, edit, theme, help, erase data)

## Implementation order (per spec acceptance checklist)
1. ✅ Theme + shell + routing + local profile  
2. ✅ Models + Hive + seed (in progress)  
3. Onboarding + sign-in guest  
4. Add comments + analyse service + Today/Ideas  
5. Script, prompter, share card  
6. Plan + notifications flags  
7. Insights + history  
8. Collab screens  
9. Account, Pro, erase  
10. Polish empty states + edge cases  

## Exclusions (honouring spec constraints)
- Do **not** implement real Instagram/YouTube/TikTok OAuth in Phase 1
- Do **not** call Firebase in Phase 1
- Do **not** use mic, camera, lighting, or gear-related sample content
- Do **not** scrape the web; only pasted text and seeded data
