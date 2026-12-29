# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [73207da] - 2026-12-29 16:00:05 IST

- **Progression**: `b9bac4a` --> `9ef7e21` --> `73207da`
- **Old Commit Hash**: `b9bac4a` (changelog commit: `9ef7e21`)
- **New Commit Hash**: `73207da`
- **Timestamp (IST)**: `2026-12-29 16:00:05 IST`
- **Commit Message**: `feat(onboarding): add animated splash screen and first-launch heritage onboarding with local persistence`

### Progression Summary
Added a polished SplashScreen with heritage gradient, animated logo, brand tagline and determinate progress bar, which checks onboarding state and routes to onboarding or the shell.
Added a three-page heritage onboarding with emoji illustration cards, animated page dots, Next/Get started button and a Skip option on every page.
Added shared_preferences, the OnboardingStore abstraction with SharedPreferencesOnboardingStore and InMemoryOnboardingStore, ServiceLocator wiring, and AppRoutes fade-through transitions.
Added onboarding flow tests and updated shell tests to mount AppShell directly (49 tests pass, analyze 0 issues).

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-29__15-35-23.log grew from 5.6 KB to 6.1 KB during this session.
It holds the earlier prompt 5 splash and onboarding notes plus typed drafts for prompt 6 home screen and prompt 7 recipe models.
No source edits appear in the log; splash, onboarding and store files were written directly by the agent.

---

## [b9bac4a] - 2026-12-29 15:56:46 IST

- **Progression**: `6ee01e9` --> `6a0a5d9` --> `b9bac4a`
- **Old Commit Hash**: `6ee01e9` (changelog commit: `6a0a5d9`)
- **New Commit Hash**: `b9bac4a`
- **Timestamp (IST)**: `2026-12-29 15:56:46 IST`
- **Commit Message**: `feat(nav): implement main app shell with Home, Explore, Saved and Profile tabs`

### Progression Summary
Reworked the main app shell into four tabs: Home, Explore, Saved and Profile, with matching ExploreScreen and SavedScreen features replacing the old Recipes and Favorites screens.
Added selected/unselected destination icons driven by NavigationBar, an AppTab enum and an initialTab option for starting on any tab.
Added smooth fade and directional slide transitions between tabs while keeping every tab alive, and disabled motion automatically when the system asks to reduce animations.
Added PopScope back navigation that returns to Home from any other tab, plus widget tests covering selected states, transitions and back handling (44 tests pass, analyze 0 issues).

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-29__15-35-23.log grew from 5.2 KB to 5.6 KB during this session.
It holds the typed prompt 4 notes for main navigation (home, explore, saved, profile) along with prompt 5 splash/onboarding and prompt 6 home screen plans.
No source edits appear in the log; the shell and tab files were written directly by the agent.

---

## [6ee01e9] - 2026-12-29 15:53:27 IST

- **Progression**: `d58266c` --> `830a32a` --> `6ee01e9`
- **Old Commit Hash**: `d58266c` (changelog commit: `830a32a`)
- **New Commit Hash**: `6ee01e9`
- **Timestamp (IST)**: `2026-12-29 15:53:27 IST`
- **Commit Message**: `feat(ui): add reusable Coovika components for buttons, cards, chips, search, media and states`

### Progression Summary
Added reusable widgets under lib/shared/widgets/: AppButton (filled, tonal, outlined, text variants; three sizes; icons; loading and expanded states).
Added RecipeCard (vertical and horizontal layouts with category tag, veg badge, cook time, calories and favorite toggle) and CategoryChip (selectable chip with emoji avatar).
Added AppSearchField with clear button, AppImageContainer with gradient emoji fallback, AppLoadingIndicator, enhanced SectionHeader and AppEmptyState with actions, and new AppErrorState with retry.
Added a widgets.dart barrel, veg/non-veg colour tokens, reused CategoryChip on the home screen and added 22 component widget tests (41 tests total, analyze 0 issues).

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-29__15-35-23.log grew from 4.7 KB to 5.2 KB and contains the typed prompt 3 list of reusable components.
The same log drafts prompt 4 for main navigation (home, explore, saved, profile) and prompt 5 for splash and onboarding.
No source edits appear in the log; the component files were written directly by the agent.

---

## [d58266c] - 2026-12-29 15:50:12 IST

- **Progression**: `6285e90` --> `0bef1ed` --> `d58266c`
- **Old Commit Hash**: `6285e90` (changelog commit: `0bef1ed`)
- **New Commit Hash**: `d58266c`
- **Timestamp (IST)**: `2026-12-29 15:50:12 IST`
- **Commit Message**: `feat(theme): implement Coovika heritage-inspired Material 3 design system`

### Progression Summary
Added the Coovika design system under lib/theme/: heritage colour tokens (terracotta, marigold, peacock, parchment, ink) mapped to full light and dark Material 3 ColorSchemes.
Added AppTypography scale, AppSpacing 4pt spacing scale and AppRadii corner scale, plus AppDecorations helpers (card, panel, hero gradient, badge, pill).
Rebuilt AppTheme with Material 3 themes for app bar, navigation bar, cards, chips, buttons, inputs, list tiles, dialogs, bottom sheets, snack bars and tooltips.
Applied the tokens to the home screen, empty state and section header, and added theme unit tests; flutter analyze found 0 issues and all 19 tests passed.

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-29__15-35-23.log grew from 3.8 KB to 4.7 KB during this session.
It records typed drafts for prompt 3 reusable UI components and the start of prompt 4 main navigation.
The prompt 2 theme request itself does not appear in the log; the theme files were written directly by the agent.

---

## [6285e90] - 2026-12-29 15:47:07 IST

- **Progression**: `e50b4fb` --> `475685d` --> `6285e90`
- **Old Commit Hash**: `e50b4fb` (changelog commit: `475685d`)
- **New Commit Hash**: `6285e90`
- **Timestamp (IST)**: `2026-12-29 15:47:07 IST`
- **Commit Message**: `feat(structure): scaffold coovika flutter app with clean folder structure and Material 3 shell`

### Progression Summary
Scaffolded the Coovika Flutter app in Source-Code/ for Android and web with package com.example.coovika.
Added lib/ folders: core, theme, models, data, repositories, services, shared widgets and feature screens for Home, Recipes, Favorites and Profile.
Configured main.dart, CoovikaApp with Material 3 light/dark themes and the AppShell bottom navigation bar.
Added seed recipes and categories, an in-memory repository, a service locator and tests; flutter analyze reported 0 issues and all 9 tests passed.

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-29__15-35-23.log (3.8 KB) records the prompt asking for the Coovika project structure and app shell.
It shows the typed breakdown into core, theme, models, data, repositories, services, shared widgets and feature screens.
Later keystrokes mention upcoming theme and reusable UI component prompts; no source edits appear in the log itself.

---

## [e50b4fb] - 2026-12-29 15:41:57 IST

- **Progression**: `None (Initial Commit)` --> `e50b4fb`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `e50b4fb`
- **Timestamp (IST)**: `2026-12-29 15:41:57 IST`
- **Commit Message**: `initial commit`

### Progression Summary
Initialized the Coovika-app repository from the Common-Template with the template docs, prompt and opencode config.
Added the setup/ commit agent skill, AGENTS.md, COMMIT_COMMAND.md and the Windows keylogger sources.
Added a root .gitignore keeping build output, session logs and keylogger binaries out of Git.
Tracked the READMEs for apk/, assets/ and the empty Source-Code/ folder ready for flutter create.

### Keylogger Report
Latest log setup/keylogger/Windows/logs/2026-12-29__15-35-23.log records the prompt to analyse the READMEs and the repo URL reply.
It shows Chrome tabs opening GitHub New repository, matching the new Coovika-app origin remote.
The log ends as the agent was committing and pushing this initial commit.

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
