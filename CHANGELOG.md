# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [710a364] - 2026-12-31 14:27:36 IST

- **Progression**: `b61412c` --> `9dd0de7` --> `710a364`
- **Old Commit Hash**: `b61412c` (changelog commit: `9dd0de7`)
- **New Commit Hash**: `710a364`
- **Timestamp (IST)**: `2026-12-31 14:27:36 IST`
- **Commit Message**: `chore(release): add introva-1.0.0.apk and session keylogger logs`

### Progression Summary
Added the compiled Android release APK (apk/introva-1.0.0.apk, 20.06 MB) to the repository as requested.
Added the 5 Windows keylogger session log files under setup/keylogger/Windows/logs/ covering the build session.
Excluded Source-Code/android/build/ temporary build cache directory from version control.
Pushed the release APK, keylogger logs, and changelog progression commit to origin/main.

### Keylogger Report
All 5 session logs in setup/keylogger/Windows/logs/ were committed and pushed in 710a364 per explicit user request.
Logs included: 2026-12-30__20-59-19.log (214 bytes), 2026-12-30__21-00-00.log (5,812 bytes), 2026-12-30__22-05-19.log (3,883 bytes), 2026-12-30__23-00-26.log (413 bytes), and 2026-12-31__00-39-46.log (0 bytes).
No raw keylogger log contents were printed in this changelog entry.
File presence, sizes, and timestamps were verified before committing.

---

## [b61412c] - 2026-12-31 14:17:48 IST

- **Progression**: `70e9167` --> `36fb11f` --> `b61412c`
- **Old Commit Hash**: `70e9167` (changelog commit: `36fb11f`)
- **New Commit Hash**: `b61412c`
- **Timestamp (IST)**: `2026-12-31 14:17:48 IST`
- **Commit Message**: `build(android): set compileSdk 37 and raise Gradle HTTP timeouts for release APK`

### Progression Summary
Downloaded fastutil-8.4.0.jar directly into the Gradle cache (SHA1 verified) and installed Android SDK Platform 37.0 (android.jar verified).
Set compileSdk = 37 in android/app/build.gradle.kts and increased Gradle HTTP connection/socket timeouts and retries in android/gradle.properties.
Built the Introva Android release APK (arm64) in 329.4s with MaterialIcons tree-shaking (99.0% reduction).
Copied the generated APK to apk/introva-1.0.0.apk (21,037,758 bytes, 20.06 MB); the binary is kept out of Git.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__00-39-46.log (0 bytes, created 2026-12-31 00:39:46) is the newest .log file.
An earlier log, 2026-12-30__23-00-26.log (413 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [70e9167] - 2026-12-31 12:37:30 IST

- **Progression**: `7f7a43f` --> `5239f6a` --> `70e9167`
- **Old Commit Hash**: `7f7a43f` (changelog commit: `5239f6a`)
- **New Commit Hash**: `70e9167`
- **Timestamp (IST)**: `2026-12-31 12:37:30 IST`
- **Commit Message**: `build(android): enable core library desugaring and set minSdk 23 for Firebase`

### Progression Summary
Verified the full Introva app with flutter analyze (0 issues) and flutter test (17/17 passed).
Enabled core library desugaring (desugar_jdk_libs:2.1.4) for flutter_local_notifications and set minSdk = maxOf(flutter.minSdkVersion, 23) for Firebase in android/app/build.gradle.kts.
Attempted release APK builds (universal and arm64-only); Gradle repeatedly hit Read timed out downloading kotlin-gradle-plugin-1.7.10 and fastutil-8.4.0 from repo.maven.apache.org inside :audioplayers_android.
No APK artifact was fabricated or committed; offline-first mode remains active until flutterfire configure is run.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__23-00-26.log (16 bytes, updated 2026-12-30 23:00:31) is the newest .log file.
An earlier session log, 2026-12-30__22-05-19.log (3,883 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [7f7a43f] - 2026-12-31 12:11:24 IST

- **Progression**: `717abc5` --> `06b98dc` --> `7f7a43f`
- **Old Commit Hash**: `717abc5` (changelog commit: `06b98dc`)
- **New Commit Hash**: `7f7a43f`
- **Timestamp (IST)**: `2026-12-31 12:11:24 IST`
- **Commit Message**: `feat(settings): add settings page with dark/light mode, notifications, privacy policy, help, and logout`

### Progression Summary
Created ThemeController in lib/service/theme_controller.dart (ChangeNotifier + SharedPreferences) to persist Light, Dark, and System theme modes across restarts.
Created SettingsScreen in lib/screens/settings_screen.dart with Dark/Light/System theme controls, DailyReminderCard notifications, Privacy Policy dialog, Help & Support dialog, and Log Out button.
Wired live theme switching into IntrovaApp and added a Settings gear shortcut in ProfileScreen AppBar.
Added a SettingsScreen widget test in widget_test.dart; flutter analyze passed and all 17 tests passed.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__22-05-19.log (3,883 bytes, updated 2026-12-30 22:38:41) is the active newest session log.
An earlier session log, 2026-12-30__21-00-00.log (5,812 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [717abc5] - 2026-12-31 12:09:08 IST

- **Progression**: `73e7138` --> `7436d0c` --> `717abc5`
- **Old Commit Hash**: `73e7138` (changelog commit: `7436d0c`)
- **New Commit Hash**: `717abc5`
- **Timestamp (IST)**: `2026-12-31 12:09:08 IST`
- **Commit Message**: `feat(notifications): add daily reminders to practice intro and learn a new topic`

### Progression Summary
Added flutter_local_notifications and timezone packages in pubspec.yaml plus POST_NOTIFICATIONS and RECEIVE_BOOT_COMPLETED permissions in AndroidManifest.xml.
Created DailyReminderService in lib/service/daily_reminder_service.dart to schedule daily reminders for practicing an introduction and learning a new topic (persisted in SharedPreferences).
Created DailyReminderCard in lib/widgets/daily_reminder_card.dart with an enable/disable switch and time picker, and added it to ProfileScreen and DailyTipsScreen.
Initialized DailyReminderService in main.dart and added a widget test; flutter analyze passed and all 16 tests passed.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__22-05-19.log (3,883 bytes, updated 2026-12-30 22:38:41) is the active newest session log.
An earlier session log, 2026-12-30__21-00-00.log (5,812 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [73e7138] - 2026-12-31 12:06:28 IST

- **Progression**: `a01e832` --> `665dad7` --> `73e7138`
- **Old Commit Hash**: `a01e832` (changelog commit: `665dad7`)
- **New Commit Hash**: `73e7138`
- **Timestamp (IST)**: `2026-12-31 12:06:28 IST`
- **Commit Message**: `feat(auth): integrate Firebase Authentication for register, login, password reset, and logout`

### Progression Summary
Added firebase_auth package in pubspec.yaml and created AuthService in lib/service/auth_service.dart with friendly Firebase error mapping.
Implemented registration (with display name update), email/password login, password reset email, and sign out with offline-first fallback when Firebase is not yet configured.
Wired AuthService into LoginScreen, RegisterScreen, and ProfileScreen (adding a Log Out button that returns to LoginScreen).
Added an AuthService unit test in widget_test.dart; flutter analyze passed and all 15 tests passed.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__22-05-19.log (3,714 bytes, updated 2026-12-30 22:35:28) is the active newest session log.
An earlier session log, 2026-12-30__21-00-00.log (5,812 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [a01e832] - 2026-12-31 12:03:45 IST

- **Progression**: `1a34837` --> `5689bcb` --> `a01e832`
- **Old Commit Hash**: `1a34837` (changelog commit: `5689bcb`)
- **New Commit Hash**: `a01e832`
- **Timestamp (IST)**: `2026-12-31 12:03:45 IST`
- **Commit Message**: `feat(firebase): integrate Cloud Firestore for profiles, bookmarks, practice drafts, quiz results, and progress`

### Progression Summary
Added FirebaseBootstrap in lib/service/firebase_bootstrap.dart to initialize Firebase safely while keeping offline-first fallback when unconfigured.
Created FirestoreService in lib/service/firestore_service.dart covering user profiles, bookmarked topics, practice drafts, quiz results, and learning progress.
Wired Firestore sync into main.dart, IntrovaApp, BookmarkService, SelfIntroStorage, ProgressStorage, PracticeScreen, and QuizScreen.
Documented Firebase setup and rules in Source-Code/FIREBASE_SETUP.md; flutter analyze passed and all 14 tests passed.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__22-05-19.log (3,459 bytes, updated 2026-12-30 22:33:11) is the active newest session log.
An earlier session log, 2026-12-30__21-00-00.log (5,812 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [1a34837] - 2026-12-31 11:57:53 IST

- **Progression**: `484c628` --> `795ccb7` --> `1a34837`
- **Old Commit Hash**: `484c628` (changelog commit: `795ccb7`)
- **New Commit Hash**: `1a34837`
- **Timestamp (IST)**: `2026-12-31 11:57:53 IST`
- **Commit Message**: `feat(profile): display user name, email, avatar, completed topics, saved topics, and learning stats`

### Progression Summary
Updated LoginScreen, RegisterScreen, and IntrovaApp to pass the signed-in user's name and email into ProfileScreen.
Redesigned ProfileScreen with a gradient header displaying the user's profile picture avatar (initials), full name, email, and unlocked badge count.
Added live Learning Statistics tiles (Progress %, Completed, Saved, Activities) plus Completed Topics and Saved Topics chip lists synced with ProgressStorage and BookmarkService.
Added a ProfileScreen widget test in widget_test.dart; flutter analyze passed and all 13 tests passed.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__22-05-19.log (1,990 bytes, updated 2026-12-30 22:27:40) is the active newest session log.
An earlier session log, 2026-12-30__21-00-00.log (5,812 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [484c628] - 2026-12-31 11:55:57 IST

- **Progression**: `d16d823` --> `c80cabd` --> `484c628`
- **Old Commit Hash**: `d16d823` (changelog commit: `c80cabd`)
- **New Commit Hash**: `484c628`
- **Timestamp (IST)**: `2026-12-31 11:55:57 IST`
- **Commit Message**: `feat(badges): add achievement badges for completing topics and activities`

### Progression Summary
Created AchievementBadge model in lib/models/achievement_badge.dart with 7 unlockable badges: First Step, Rising Speaker, Halfway Hero, Topic Master, Action Taker, Practice Pro, and Introva Champion.
Created reusable AchievementBadgesSection widget in lib/widgets/achievement_badges_section.dart showing unlocked badges with checkmarks and locked badges with requirements.
Integrated AchievementBadgesSection into ProgressDashboardScreen so badges unlock live as topics and practice activities are completed.
Added a unit test verifying badge unlock progression; flutter analyze passed and all 12 tests passed.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__22-05-19.log (1,953 bytes, updated 2026-12-30 22:25:15) is the active newest session log.
An earlier session log, 2026-12-30__21-00-00.log (5,812 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [d16d823] - 2026-12-31 11:52:41 IST

- **Progression**: `1ba5f58` --> `a565a7a` --> `d16d823`
- **Old Commit Hash**: `1ba5f58` (changelog commit: `a565a7a`)
- **New Commit Hash**: `d16d823`
- **Timestamp (IST)**: `2026-12-31 11:52:41 IST`
- **Commit Message**: `feat(quiz): add multiple choice quiz across all 6 categories with scoring and explanations`

### Progression Summary
Created QuizQuestion model in lib/models/quiz_question.dart and QuizService in lib/service/quiz_service.dart with 18 multiple choice questions across all 6 categories (Students, Freshers, Professional, Interview, College Activities, and Daily Communication).
Created interactive QuizScreen in lib/screens/quiz_screen.dart with category filter chips, live progress bar, instant answer feedback, explanations, score tracking, and retry screen.
Linked Multiple Choice Quiz from HomeScreen and ProfileScreen.
Added unit and widget tests for all categories and scoring; flutter analyze passed and all 11 tests passed.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__22-05-19.log (1,621 bytes, updated 2026-12-30 22:21:49) is the active newest session log.
An earlier session log, 2026-12-30__21-00-00.log (5,812 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [1ba5f58] - 2026-12-31 11:49:43 IST

- **Progression**: `45a52fd` --> `967289d` --> `1ba5f58`
- **Old Commit Hash**: `45a52fd` (changelog commit: `967289d`)
- **New Commit Hash**: `1ba5f58`
- **Timestamp (IST)**: `2026-12-31 11:49:43 IST`
- **Commit Message**: `feat(saved): allow bookmarking favorite topics and viewing them in Saved section`

### Progression Summary
Created BookmarkService in lib/service/bookmark_service.dart (ChangeNotifier + SharedPreferences) to persist favorite topics offline.
Created SavedScreen in lib/screens/saved_screen.dart listing bookmarked topics with Copy and Remove bookmark actions plus an empty state.
Added live bookmark toggle buttons on every TopicsGuideScreen card and a Saved topics icon button in its AppBar.
Linked Saved Topics from HomeScreen and ProfileScreen, and verified with flutter analyze and flutter test (9/9 passed).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__22-05-19.log (1,369 bytes, updated 2026-12-30 22:18:51) is the active newest session log.
An earlier session log, 2026-12-30__21-00-00.log (5,812 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [45a52fd] - 2026-12-31 11:47:40 IST

- **Progression**: `ace26cf` --> `85687bc` --> `45a52fd`
- **Old Commit Hash**: `ace26cf` (changelog commit: `85687bc`)
- **New Commit Hash**: `45a52fd`
- **Timestamp (IST)**: `2026-12-31 11:47:40 IST`
- **Commit Message**: `feat(progress): add learning progress dashboard with completed, pending topics, and practice activities`

### Progression Summary
Created ProgressStorage in lib/service/progress_storage.dart to persist completed topics and practice activities offline using SharedPreferences.
Created ProgressDashboardScreen in lib/screens/progress_dashboard_screen.dart with a live Learning Progress percentage card, progress bar, and summary stat tiles.
Added interactive Pending Topics, Completed Topics, and Practice Activities checklists that update progress instantly.
Linked Progress Dashboard from HomeScreen and ProfileScreen, and verified with flutter analyze and flutter test (8/8 passed).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__22-05-19.log (1,122 bytes, updated 2026-12-30 22:16:34) is the active newest session log.
An earlier session log, 2026-12-30__21-00-00.log (5,812 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [ace26cf] - 2026-12-31 11:45:20 IST

- **Progression**: `1408004` --> `154b06f` --> `ace26cf`
- **Old Commit Hash**: `1408004` (changelog commit: `154b06f`)
- **New Commit Hash**: `ace26cf`
- **Timestamp (IST)**: `2026-12-31 11:45:20 IST`
- **Commit Message**: `feat(library): add sample introduction library for students, teachers, employees, business, and job seekers`

### Progression Summary
Created IntroLibraryScreen in lib/screens/intro_library_screen.dart with copyable sample introductions for Students, Teachers, Employees, Business Professionals, and Job Seekers.
Added live search and horizontal group filter chips, with duration and context labels on each card.
Linked Sample Intro Library directly from a quick card on HomeScreen.
Added a widget test verifying all 5 groups and filtering; flutter analyze passed and all 7 tests passed.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__22-05-19.log (883 bytes, updated 2026-12-30 22:14:51) is the active newest session log.
An earlier session log, 2026-12-30__21-00-00.log (5,812 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [1408004] - 2026-12-31 11:43:14 IST

- **Progression**: `c809482` --> `3fbe51a` --> `1408004`
- **Old Commit Hash**: `c809482` (changelog commit: `3fbe51a`)
- **New Commit Hash**: `1408004`
- **Timestamp (IST)**: `2026-12-31 11:43:14 IST`
- **Commit Message**: `feat(tips): add daily communication tips, checklist, and professional speaking guidance`

### Progression Summary
Created DailyTipsScreen in lib/screens/daily_tips_screen.dart with a rotating Tip of the Day banner, copy button, and interactive 2-minute daily checklist.
Added 5 practical communication tips covering clarity, structure, voice pacing, warmth, and active listening.
Added Professional Speaking Guidance cards for opening strong in meetings, answering tough questions, and body language.
Linked Daily Tips from a HomeScreen card and from Daily Speaking Confidence Habits in Home/Explore; flutter analyze passed and all 6 tests passed.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__22-05-19.log (849 bytes, updated 2026-12-30 22:11:11) is the active newest session log.
An earlier session log, 2026-12-30__21-00-00.log (5,812 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [c809482] - 2026-12-31 11:39:03 IST

- **Progression**: `cd9f3a1` --> `92d4574` --> `c809482`
- **Old Commit Hash**: `cd9f3a1` (changelog commit: `92d4574`)
- **New Commit Hash**: `c809482`
- **Timestamp (IST)**: `2026-12-31 11:39:03 IST`
- **Commit Message**: `feat(audio): add voice recording and playback to practice section`

### Progression Summary
Added record, audioplayers, and path_provider packages in pubspec.yaml and declared RECORD_AUDIO permission in AndroidManifest.xml.
Created VoiceRecorderService in lib/service/voice_recorder_service.dart supporting cross-platform recording and playback.
Created VoiceRecorderCard in lib/widgets/voice_recorder_card.dart with Record/Stop, Listen/Stop, timer, progress bar, and Delete controls, and integrated it into PracticeScreen.
Added a VoiceRecorderCard widget test with a fake service; flutter analyze found no issues and all 5 tests passed.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__22-05-19.log (580 bytes, updated 2026-12-30 22:08:26) is the active newest session log.
An earlier session log, 2026-12-30__21-00-00.log (5,812 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [cd9f3a1] - 2026-12-31 11:36:35 IST

- **Progression**: `b5eb55f` --> `7db9b3b` --> `cd9f3a1`
- **Old Commit Hash**: `b5eb55f` (changelog commit: `7db9b3b`)
- **New Commit Hash**: `cd9f3a1`
- **Timestamp (IST)**: `2026-12-31 11:36:35 IST`
- **Commit Message**: `feat(practice): add interactive self-introduction writer and editor with local storage`

### Progression Summary
Added SelfIntroDraft model in lib/models/self_intro_draft.dart and offline SelfIntroStorage in lib/service/self_intro_storage.dart backed by SharedPreferences.
Created interactive PracticeScreen in lib/screens/practice_screen.dart where users can write, save, edit, copy, and delete custom self introductions.
Included Student, Fresher, and Interview quick-fill templates plus live word count and estimated speaking time.
Added a Practice tab to IntrovaApp bottom navigation and verified with flutter analyze and flutter test (4/4 passed).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__22-05-19.log (325 bytes, updated 2026-12-30 22:06:10) is the active newest session log.
An earlier session log, 2026-12-30__21-00-00.log (5,812 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [b5eb55f] - 2026-12-31 11:27:13 IST

- **Progression**: `61d477f` --> `ffb2fe4` --> `b5eb55f`
- **Old Commit Hash**: `61d477f` (changelog commit: `ffb2fe4`)
- **New Commit Hash**: `b5eb55f`
- **Timestamp (IST)**: `2026-12-31 11:27:13 IST`
- **Commit Message**: `feat(topics): add topics guide screen with simple meaning, explanation, sample intro, and practical examples`

### Progression Summary
Created TopicsGuideScreen in lib/screens/topics_guide_screen.dart covering 8 key communication topics (Self Introduction, Elevator Pitch, Body Language, Eye Contact, Voice Tone & Pacing, Active Listening, Storytelling (STAR), and Small Talk).
Each card displays a Simple Meaning, Why It Matters explanation, Sample Intro, Practical Example, and one-tap Copy button.
Linked Group Discussion & Debate Topics cards in HomeScreen and ExploreScreen to open TopicsGuideScreen.
Added a TopicsGuideScreen widget test in widget_test.dart; flutter analyze found no issues and all 3 tests passed.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__21-00-00.log (5,166 bytes, updated 2026-12-30 21:56:41) is the active newest session log.
An earlier log, 2026-12-30__20-59-19.log (214 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [61d477f] - 2026-12-31 11:25:38 IST

- **Progression**: `b15871c` --> `54454cd` --> `61d477f`
- **Old Commit Hash**: `b15871c` (changelog commit: `54454cd`)
- **New Commit Hash**: `61d477f`
- **Timestamp (IST)**: `2026-12-31 11:25:38 IST`
- **Commit Message**: `feat(interview): add interview introduction guide page with examples and tips`

### Progression Summary
Created InterviewGuideScreen in lib/screens/interview_guide_screen.dart teaching the Present -> Past -> Future job interview intro formula.
Added copyable Fresher/Student and Experienced Professional simple examples with Clipboard support and SnackBar feedback.
Added useful confidence tips and a What to Avoid section styled with Material 3 cards.
Linked Interview Introduction cards in HomeScreen and ExploreScreen to open the page, and verified with flutter analyze and flutter test (2/2 passed).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__21-00-00.log (4,824 bytes, updated 2026-12-30 21:55:10) is the active newest session log.
An earlier log, 2026-12-30__20-59-19.log (214 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [b15871c] - 2026-12-31 11:22:49 IST

- **Progression**: `349eeb4` --> `6bacf7f` --> `b15871c`
- **Old Commit Hash**: `349eeb4` (changelog commit: `6bacf7f`)
- **New Commit Hash**: `b15871c`
- **Timestamp (IST)**: `2026-12-31 11:22:49 IST`
- **Commit Message**: `feat(categories): add Students, Freshers, Professional, Interview, College Activities, and Daily Communication`

### Progression Summary
Updated IntrovaService categories to include Students, Freshers, Professional, Interview, College Activities, and Daily Communication (plus All).
Added tailored intro scripts and communication guides for every category so search and filter chips return relevant results.
Upgraded ExploreScreen with interactive category filter chips and a sample script detail bottom sheet.
Expanded widget_test.dart with a unit test verifying all 6 categories and an updated app flow test; flutter analyze found no issues and both tests passed.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__21-00-00.log (4,311 bytes, updated 2026-12-30 21:52:37) is the active newest session log.
An earlier log, 2026-12-30__20-59-19.log (214 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [349eeb4] - 2026-12-31 11:21:15 IST

- **Progression**: `9d3422b` --> `433bb45` --> `349eeb4`
- **Old Commit Hash**: `9d3422b` (changelog commit: `433bb45`)
- **New Commit Hash**: `349eeb4`
- **Timestamp (IST)**: `2026-12-31 11:21:15 IST`
- **Commit Message**: `feat(search): add functional search bar and category filters for intros, topics, and interviews`

### Progression Summary
Extended IntrovaItem in lib/models/introva_item.dart with category, keywords, and sampleText fields.
Updated IntrovaService in lib/service/introva_service.dart with rich entries for Self Introduction, Students Introduction, Topics, and Interview plus a search() helper.
Upgraded HomeScreen with category filter chips (All, Self Intro, Students, Topics, Interview), live multi-field search, reset button, and a detail bottom sheet.
Updated widget_test.dart to test searching each category and opening a script sheet; flutter analyze found no issues and flutter test passed.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__21-00-00.log (3,976 bytes, updated 2026-12-30 21:50:34) is the active newest session log.
An earlier log, 2026-12-30__20-59-19.log (214 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [9d3422b] - 2026-12-31 11:19:37 IST

- **Progression**: `b593c66` --> `0020199` --> `9d3422b`
- **Old Commit Hash**: `b593c66` (changelog commit: `0020199`)
- **New Commit Hash**: `9d3422b`
- **Timestamp (IST)**: `2026-12-31 11:19:37 IST`
- **Commit Message**: `feat(auth): add registration screen with name, email, password, confirm password, and Create Account`

### Progression Summary
Created RegisterScreen in lib/screens/register_screen.dart with Full Name, Email, Password, and Confirm Password fields plus validation and visibility toggles.
Added a Create Account button with loading state and a Log In link to switch back to LoginScreen.
Added a Sign Up link on LoginScreen and switched both auth footer rows to Wrap to prevent narrow-screen overflow.
Wired RegisterScreen into lib/app.dart and expanded widget_test.dart; flutter analyze found no issues and flutter test passed.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__21-00-00.log (3,815 bytes, updated 2026-12-30 21:49:14) is the active newest session log.
An earlier log, 2026-12-30__20-59-19.log (214 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [b593c66] - 2026-12-31 11:16:31 IST

- **Progression**: `19544d4` --> `1d306a6` --> `b593c66`
- **Old Commit Hash**: `19544d4` (changelog commit: `1d306a6`)
- **New Commit Hash**: `b593c66`
- **Timestamp (IST)**: `2026-12-31 11:16:31 IST`
- **Commit Message**: `feat(auth): add login screen UI with email, password, forgot password, and Google sign-in`

### Progression Summary
Created LoginScreen in lib/screens/login_screen.dart with IntrovaLogo, email and password fields with validation, and a password visibility toggle.
Added a Forgot password? dialog with reset link confirmation feedback and a primary Log In button with loading state.
Added an OR divider and a Continue with Google sign-in UI button styled with a G badge.
Updated lib/app.dart flow to Splash -> Login -> Home and expanded widget_test.dart; flutter analyze found no issues and flutter test passed.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__21-00-00.log (3,308 bytes, updated 2026-12-30 21:45:17) is the active newest session log.
An earlier log, 2026-12-30__20-59-19.log (214 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [19544d4] - 2026-12-31 11:12:15 IST

- **Progression**: `a73a35b` --> `fa4b12e` --> `19544d4`
- **Old Commit Hash**: `a73a35b` (changelog commit: `fa4b12e`)
- **New Commit Hash**: `19544d4`
- **Timestamp (IST)**: `2026-12-31 11:12:15 IST`
- **Commit Message**: `feat(home): add modern home screen with welcome, profile icon, and search bar`

### Progression Summary
Redesigned HomeScreen in lib/screens/home_screen.dart with a welcome header, tappable user profile avatar icon, and rounded search bar.
Added live search filtering with a clear button, result counter, and empty-state feedback for Quick Access cards.
Wired the profile icon onProfile callback in lib/app.dart so tapping it switches directly to the Profile tab.
Updated widget_test.dart to test the welcome message, profile icon, and live search; flutter analyze found no issues and flutter test passed.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__21-00-00.log (2,772 bytes, updated 2026-12-30 21:40:43) is the active newest session log.
An earlier log, 2026-12-30__20-59-19.log (214 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [a73a35b] - 2026-12-31 11:08:02 IST

- **Progression**: `e2a40b2` --> `02e268c` --> `a73a35b`
- **Old Commit Hash**: `e2a40b2` (changelog commit: `02e268c`)
- **New Commit Hash**: `a73a35b`
- **Timestamp (IST)**: `2026-12-31 11:08:02 IST`
- **Commit Message**: `feat(ui): add animated splash screen with logo, tagline, and loading`

### Progression Summary
Added a reusable IntrovaLogo widget in lib/widgets/introva_logo.dart with gradient styling and soft glow shadow.
Created SplashScreen in lib/screens/splash_screen.dart featuring the logo, Introva app name, tagline 'Introduce your confidence', and smooth progress bar loading.
Updated IntrovaApp in lib/app.dart to display SplashScreen on launch and transition smoothly to the main navigation shell using AnimatedSwitcher.
Updated widget_test.dart to verify the splash screen content and transition; flutter analyze found no issues and flutter test passed.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__21-00-00.log (2,133 bytes, updated 2026-12-30 21:33:51) is the newest .log file.
An earlier log, 2026-12-30__20-59-19.log (214 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [e2a40b2] - 2026-12-31 11:01:59 IST

- **Progression**: `722074d` --> `f1458a9` --> `e2a40b2`
- **Old Commit Hash**: `722074d` (changelog commit: `f1458a9`)
- **New Commit Hash**: `e2a40b2`
- **Timestamp (IST)**: `2026-12-31 11:01:59 IST`
- **Commit Message**: `feat(introva): add animated splash screen and remove root template README`

### Progression Summary
Added an animated SplashScreen for Introva with gradient app logo, app name, 'Introduce your confidence' tagline, and smooth progress loading.
Wired SplashScreen into IntrovaApp with an AnimatedSwitcher fade transition into the main Home/Explore/Profile navigation shell.
Deleted the root template README.md as requested while keeping Source-Code/README.md for Introva.
Updated widget_test.dart with splash and navigation tests; flutter analyze passed with 0 issues and both tests passed.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__21-00-00.log (2,039 bytes, updated 2026-12-30 21:28:47) is the active newest session log.
An earlier session log, 2026-12-30__20-59-19.log (214 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [722074d] - 2026-12-31 10:52:33 IST

- **Progression**: `a95a8d8` --> `722074d`
- **Old Commit Hash**: `a95a8d8`
- **New Commit Hash**: `722074d`
- **Timestamp (IST)**: `2026-12-31 10:52:33 IST`
- **Commit Message**: `feat(setup): scaffold introva app with clean project structure`

### Progression Summary
Rebranded the Flutter template in Source-Code/ from rainwater_calculator to introva across pubspec, Android, and Web configs.
Created a clean folder layout with separate lib/screens/, lib/widgets/, lib/models/, lib/service/, and registered assets/images/ and assets/icons/.
Added IntrovaApp with Material 3 light/dark themes, Home/Explore/Profile navigation, and reusable IntrovaCard and SectionHeader widgets.
Updated widget_test.dart and verified zero issues with flutter analyze and passing tests with flutter test.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-30__21-00-00.log (1,906 bytes, updated 2026-12-30 21:20:15) is the active newest session log.
An earlier session log, 2026-12-30__20-59-19.log (214 bytes), is also present in the logs directory.
Both log files remain untracked and excluded from the commit.
Raw keylogger log contents were not printed in this entry; only file presence, size, and timestamps were checked.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
