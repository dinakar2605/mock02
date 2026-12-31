# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [eac3760] - 2026-12-31 14:23:42 IST

- **Progression**: `d532e43` --> `eac3760`
- **Old Commit Hash**: `d532e43`
- **New Commit Hash**: `eac3760`
- **Timestamp (IST)**: `2026-12-31 14:23:42 IST`
- **Commit Message**: `feat(applications): add tracking, recruitment rounds, interview schedules, prep resources and saved opportunities screens`

### Progression Summary
Added dedicated screens for application tracking (status filters, stage progress and workspace links), recruitment rounds (stage-by-stage pipelines with progress and round tips), interview schedules (next-interview banner, mode filters and interview-day checklist), preparation resources (curated offline library plus interactive readiness checklist) and saved opportunities (bookmarked drives with deadline reminders and eligibility filter).
Introduced a smooth animated ApplicationsHub workspace switcher wired into the seven-destination shell, shared bookmark state across Dashboard, Placements and drive-details sheet, and new `RecruitmentRound` and `PrepResource` models plus demo data.
Expanded widget tests to cover all new application workspaces and preparation library; `flutter analyze` reports no issues and all 5 widget tests pass.

### Keylogger Report
Windows keylogger session logs exist in `setup/keylogger/Windows/logs/` for this date; their contents were not read or exposed.
Only `Source-Code/` files were staged; keylogger logs were left untracked.
No secrets or unrelated files were staged or committed.

---

## [21eb459] - 2026-12-31 14:13:17 IST

- **Progression**: `91d83e4` --> `21eb459`
- **Old Commit Hash**: `91d83e4`
- **New Commit Hash**: `21eb459`
- **Timestamp (IST)**: `2026-12-31 14:13:17 IST`
- **Commit Message**: `feat(placements): enrich placement cards with drive details and migrate to material_ui`

### Progression Summary
Enriched placement cards with company name, job role, salary/stipend, location, eligibility, application deadline, description snippet, drive date and a "View drive details" action.
Added a full drive-details bottom sheet with eligibility criteria, selection rounds, compensation, deadlines and a direct eligibility-check action wired from Placements and Dashboard cards, deadline timeline and updates feed.
Migrated Flutter imports to `package:material_ui/material_ui.dart` for Flutter 3.50.4 compatibility, extracted `ResponsiveGrid`, fixed compact layout overflows, and expanded widget tests; `flutter analyze` and `flutter test` pass.

### Keylogger Report
Windows keylogger session logs exist in `setup/keylogger/Windows/logs/` for this date; their contents were not read or exposed.
Only `Source-Code/` files were staged; keylogger logs were left untracked.
No secrets or unrelated files were staged or committed.

---

## [44d4ff5] - 2026-12-31 13:43:12 IST

- **Progression**: `78ba348` --> `44d4ff5`
- **Old Commit Hash**: `78ba348`
- **New Commit Hash**: `44d4ff5`
- **Timestamp (IST)**: `2026-12-31 13:43:12 IST`
- **Commit Message**: `feat(navigation): add smooth 7-destination navigation with companies and settings`

### Progression Summary
Added smooth animated navigation across Home, Companies, Placements, Applications, Preparation, Profile and Settings using a PageView with preserved page state and animated app-bar titles.
Compact layouts show five bottom destinations plus always-visible Profile and Settings actions; wider layouts show all seven in a NavigationRail.
Introduced Companies directory and Settings screens (theme mode, local demo preferences, privacy and about) plus company demo data and refreshed navigation tests.
No existing template files were removed; local keylogger logs remain untracked.

### Keylogger Report
Windows keylogger session logs exist in `setup/keylogger/Windows/logs/` for this date; their contents were not read or exposed.
The session timing aligns with this navigation implementation and the resulting commit.
Only `Source-Code/` files were staged; keylogger logs were left untracked.
No secrets or unrelated files were staged or committed.

---

## [cc45013] - 2026-12-31 13:29:08 IST

- **Progression**: `5e92a70` --> `cc45013`
- **Old Commit Hash**: `5e92a70`
- **New Commit Hash**: `cc45013`
- **Timestamp (IST)**: `2026-12-31 13:29:08 IST`
- **Commit Message**: `feat(dashboard): show drives deadlines applications interviews and updates`

### Progression Summary
Expanded the CampusPlace dashboard with upcoming placement drives, a combined deadlines and interview timeline, application status distribution, interview schedule cards and a placement updates feed.
Added date fields to PlacementDrive plus InterviewSchedule, PlacementUpdate and DashboardDeadline models, with relative demo dates so deadlines stay current.
Introduced responsive two-column dashboard layout with reusable deadline, status, interview and updates widgets and refreshed widget tests.
No existing template files were removed; local keylogger logs remain untracked.

### Keylogger Report
Windows keylogger session logs exist in `setup/keylogger/Windows/logs/` for this date; their contents were not read or exposed.
The session timing aligns with this dashboard implementation and the resulting commit.
Only `Source-Code/` files were staged; keylogger logs were left untracked.
No secrets or unrelated files were staged or committed.

---

## [a2194cd] - 2026-12-31 13:19:01 IST

- **Progression**: `a46b5c7` --> `a2194cd`
- **Old Commit Hash**: `a46b5c7`
- **New Commit Hash**: `a2194cd`
- **Timestamp (IST)**: `2026-12-31 13:19:01 IST`
- **Commit Message**: `feat(ui): build CampusPlace Material 3 design system and responsive screens`

### Progression Summary
Added a unified CampusPlace Material 3 design system with consistent tonal colours, type scale, spacing tokens, icon set and component themes for light and dark modes.
Introduced reusable widgets and a responsive navigation shell using NavigationBar on compact screens and NavigationRail on wider screens.
Rebranded the app shell and existing screens to CampusPlace, added Drives, Profile and Eligibility views plus all-degree demo models, and updated widget tests.
No existing template files were removed; local keylogger logs remain untracked.

### Keylogger Report
Windows keylogger session logs exist in `setup/keylogger/Windows/logs/` for this date; their contents were not read or exposed.
The session timing aligns with this Material 3 interface implementation and the resulting commit.
Only `Source-Code/` files were staged; keylogger logs were left untracked.
No secrets or unrelated files were staged or committed.

---

## [74fcc35] - 2026-12-31 13:05:13 IST

- **Progression**: `c2a0916` --> `74fcc35`
- **Old Commit Hash**: `c2a0916`
- **New Commit Hash**: `74fcc35`
- **Timestamp (IST)**: `2026-12-31 13:05:13 IST`
- **Commit Message**: `merge(remote): integrate GitHub main with template history`

### Progression Summary
Integrated the GitHub `origin/main` initial commit (`6de000b`) into the template repository history without force-pushing.
Resolved the `README.md` add/add conflict by keeping the template README and preserving the original `# mock02` text in `mock02-README.md`.
This aligns the local `greatest/` repo with `https://github.com/dinakar2605/mock02.git` so subsequent commits can push cleanly.
No existing template files were removed; the local keylogger log remains untracked.

### Keylogger Report
A Windows keylogger session log exists in `setup/keylogger/Windows/logs/` for this date; its contents were not read or exposed.
The session timing aligns with the GitHub push/merge setup work recorded in this progression.
Only the resolved README files were committed alongside the merge; the keylogger log was not staged.
No secrets or unrelated files were staged or committed.

---

## [e5dc10c] - 2026-12-31 12:44:07 IST

- **Progression**: `9942621` --> `e5dc10c`
- **Old Commit Hash**: `9942621`
- **New Commit Hash**: `e5dc10c`
- **Timestamp (IST)**: `2026-12-31 12:44:07 IST`
- **Commit Message**: `chore(structure): add database repository and state management folders`

### Progression Summary
Created missing `database/`, `repositories/`, and `state_management/` folders under `Source-Code/lib/` for the CampusPlace project structure.
Added `.gitkeep` files so the new empty folders are tracked in Git.
Kept existing `screens/`, `widgets/`, `models/`, `services/` and other template folders unchanged.
No application logic or existing required template files were modified or removed.

### Keylogger Report
A Windows keylogger session log exists in `setup/keylogger/Windows/logs/` for this date; its contents were not read or exposed.
The session timing aligns with this structure-setup prompt and the resulting folder-creation commit.
Only the three new `.gitkeep` structure files were committed; the keylogger log was left untracked.
No secrets or unrelated files were staged or committed.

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
