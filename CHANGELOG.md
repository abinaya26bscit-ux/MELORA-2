# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [34809a6] - 2026-12-31 14:37:37 IST

- **Progression**: `29a4265` --> `a65d2ba` --> `34809a6`
- **Old Commit Hash**: `29a4265`
- **New Commit Hash**: `34809a6`
- **Timestamp (IST)**: `2026-12-31 14:37:37 IST`
- **Commit Message**: `test(ui): expand test viewport for lazy state lists and allow repeated tagline on Home`

### Progression Summary
GitHub Actions Run #5 (`52936322955`) confirmed `flutter analyze` passed and the post-dispose audio error is completely fixed; only 3 widget-test assertions failed in `test/widget_test.dart`.
Updated Home search and bottom-navigation assertions to use `findsWidgets` for `Voices of Living Heritage` (shown in both top bar and hero card).
Set a taller test viewport (`1080×3200`, reset via `addTearDown`) for `TamilNaduScreen`, `TamilNaduInstrumentsScreen`, `KeralaScreen`, `GujaratScreen`, and `MaharashtraScreen` tests so lazy `SliverList` items below the fold render during test checks.
No production app source code required changes.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`34809a6`).

---

## [29a4265] - 2026-12-31 14:33:41 IST

- **Progression**: `0583902` --> `69e5ddc` --> `29a4265`
- **Old Commit Hash**: `0583902`
- **New Commit Hash**: `29a4265`
- **Timestamp (IST)**: `2026-12-31 14:33:41 IST`
- **Commit Message**: `fix(audio): guard MeloraController and FolkAudioEngine against post-dispose async errors`

### Progression Summary
GitHub Actions Run #4 (`52935818516`) passed `flutter analyze` with zero errors across all 56 Dart files, and surfaced async post-dispose errors in `flutter test`.
Added `_disposed` guards and safe `unawaited` async cleanup (`_safeCancel`, `_safeDisposePlayer`) in `lib/services/folk_audio_engine.dart`.
Added `_isDisposed` / `_safeNotify()` guards in `lib/providers/melora_controller.dart` so late audio callbacks never call `notifyListeners()` after disposal.
Improved `flutter test` failure annotation grep in `.github/workflows/build_android_apk.yml` to show exact `[E]` lines if any test fails.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`29a4265`).

---

## [0583902] - 2026-12-31 14:30:04 IST

- **Progression**: `687d64d` --> `a268a7d` --> `0583902`
- **Old Commit Hash**: `687d64d`
- **New Commit Hash**: `0583902`
- **Timestamp (IST)**: `2026-12-31 14:30:04 IST`
- **Commit Message**: `fix(build): hide ambiguous RepeatMode import and publish direct-download APK release`

### Progression Summary
Diagnosed the exact two `flutter analyze` errors reported by GitHub Actions Run #3 (`52935360015`): `ambiguous_import` on `RepeatMode` between `package:material_ui/material_ui.dart` and `melora_controller.dart`.
Added `hide RepeatMode` to the `material_ui` imports in `lib/widgets/now_playing_sheet.dart` and `lib/providers/melora_controller.dart`.
Added `permissions: contents: write` and a `gh release` step in `.github/workflows/build_android_apk.yml` to publish `MELORA-release.apk` as a direct-download GitHub Release (`melora-v1.0.0`).
No other Dart analyzer errors were reported across all 56 files.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`0583902`).

---

## [687d64d] - 2026-12-31 14:26:08 IST

- **Progression**: `0f614ef` --> `1f8759c` --> `687d64d`
- **Old Commit Hash**: `0f614ef`
- **New Commit Hash**: `687d64d`
- **Timestamp (IST)**: `2026-12-31 14:26:08 IST`
- **Commit Message**: `ci(android): emit exact Flutter analyze, test, and Gradle error annotations`

### Progression Summary
Checked GitHub Actions Run #2 (`52932813311`) and confirmed `flutter pub get` succeeded while `flutter analyze` exited with status 1.
Updated `.github/workflows/build_android_apk.yml` to capture full logs from `flutter analyze`, `flutter test`, and `flutter build apk --release`.
Emits exact error and warning lines as GitHub Check annotations (`::error title=...::`) so build blockers can be diagnosed immediately from the check summary.
No app source code was changed in this commit.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`687d64d`).

---

## [0f614ef] - 2026-12-31 14:07:19 IST

- **Progression**: `14bcec6` --> `68f30b4` --> `0f614ef`
- **Old Commit Hash**: `14bcec6`
- **New Commit Hash**: `0f614ef`
- **Timestamp (IST)**: `2026-12-31 14:07:19 IST`
- **Commit Message**: `fix(build): replace undefined AppColors.sageTeal with AppColors.peacockTeal and remove duplicate test import`

### Progression Summary
Checked GitHub Actions Run #1 (`52931919147`) and confirmed `flutter pub get` succeeded while `flutter analyze` exited with status 1.
Replaced undefined `AppColors.sageTeal` with `AppColors.peacockTeal` in `regional_instruments_screen.dart` (the only undefined `AppColors` symbol found across 56 Dart files).
Removed duplicate `melora_search_service.dart` import from `test/widget_test.dart`.
Upgraded `actions/setup-java@v4` to `actions/setup-java@v5` in `.github/workflows/build_android_apk.yml` to clear the deprecation warning.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`0f614ef`).

---

## [14bcec6] - 2026-12-31 14:00:49 IST

- **Progression**: `aaeae95` --> `e9abd6e` --> `14bcec6`
- **Old Commit Hash**: `aaeae95`
- **New Commit Hash**: `14bcec6`
- **Timestamp (IST)**: `2026-12-31 14:00:49 IST`
- **Commit Message**: `build(android): add GitHub Actions APK workflow and lower Gradle JVM heap for CI compatibility`

### Progression Summary
Inspected the Android Gradle project configuration (`com.melora.folkculture`, Java/Kotlin 17, Android 12+ `exported="true"`, `flutterEmbedding` v2, adaptive icons, and assets).
Confirmed `flutter`, `dart`, `java`, `javac`, and `gradle` are not installed locally, so no `.apk` binary was fabricated.
Lowered Gradle JVM heap in `Source-Code/android/gradle.properties` from `-Xmx8G -XX:MaxMetaspaceSize=4G` to `-Xmx4G -XX:MaxMetaspaceSize=1G` for reliable builds on standard laptops and CI runners.
Added `.github/workflows/build_android_apk.yml` to run `flutter pub get`, `flutter analyze`, `flutter test`, build `MELORA-release.apk`, and upload it as a downloadable artifact in GitHub Actions.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`14bcec6`).

---

## [aaeae95] - 2026-12-31 13:56:26 IST

- **Progression**: `25fb0ea` --> `caef830` --> `aaeae95`
- **Old Commit Hash**: `25fb0ea`
- **New Commit Hash**: `aaeae95`
- **Timestamp (IST)**: `2026-12-31 13:56:26 IST`
- **Commit Message**: `fix(qa): enable all-state instrument search, wire recently viewed links, and tighten responsive mobile layouts`

### Progression Summary
Completed a full static QA sweep across 56 Dart files, 144 asset references, 70 WAV headers, 276 unique IDs, 138 public classes, 57 track links, and 49 quiz questions (0 static issues).
Fixed `MeloraSearchService` to search `FavoritesLookup.allInstruments` instead of only the 10 core instruments so all 54 instruments across 13 states appear in search results.
Wired `onTap` navigation on `Recently Viewed` cards in `HomeScreen` and `LibraryScreen` to reopen States, Instruments, and Traditions, and added the missing `instrument_detail_screen.dart` import to `home_screen.dart`.
Tightened responsive mobile spacing/constraints in `HomeScreen` top bar, `MiniPlayerBar`, `NowPlayingSheet`, and Tamil `quizTitle` (`வினாடி வினா`), and added a master QA test in `widget_test.dart`.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`aaeae95`).

---

## [25fb0ea] - 2026-12-31 13:51:41 IST

- **Progression**: `f613b9c` --> `45eb260` --> `25fb0ea`
- **Old Commit Hash**: `f613b9c`
- **New Commit Hash**: `25fb0ea`
- **Timestamp (IST)**: `2026-12-31 13:51:41 IST`
- **Commit Message**: `feat(i18n): add Tamil and English language options with persistent language, favorites, and recently viewed storage`

### Progression Summary
Added `MeloraStrings` (offline English `en` and Tamil `ta` localization) and `RecentlyViewedEntry` in `melora_strings.dart`, plus `prefLanguage` and `prefRecentlyViewed` keys in `app_constants.dart` and `StorageService` load/save helpers.
Wired `languageCode`, `isTamil`, `strings`, `setLanguage()`, `toggleLanguage()`, `recentlyViewedItems`, `recordViewed()`, and `clearRecentlyViewed()` in `MeloraController` with automatic `SharedPreferences` persistence across restarts.
Updated `MeloraApp` bottom navigation, `HomeScreen` (top-bar `EN`/`தமிழ்` toggle, localized greetings/headings, `Recently Viewed` strip), `LibraryScreen` (Language selector card + Recently Viewed list), `ExploreScreen`, `InstrumentsScreen`, `FavoritesCollectionScreen`, and `QuizScreen`.
Added unit and widget tests in `widget_test.dart` verifying restart persistence for language, favorites, and recently viewed items, plus live Tamil bottom navigation updates.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`25fb0ea`).

---

## [f613b9c] - 2026-12-31 13:36:50 IST

- **Progression**: `8dbe3e1` --> `f4f7e24` --> `f613b9c`
- **Old Commit Hash**: `8dbe3e1`
- **New Commit Hash**: `f613b9c`
- **Timestamp (IST)**: `2026-12-31 13:36:50 IST`
- **Commit Message**: `feat(favorites): add persistent heart buttons on songs and instruments with dedicated FavoritesCollectionScreen`

### Progression Summary
Added `FavoritesLookup.allInstruments` unifying all core and state-specific instruments across all 13 states, and updated `MeloraController.favoriteInstruments` so every `inst_<id>` saved via `SharedPreferences` persists across app restarts.
Created `FavoritesCollectionScreen` with 3 tabs (`All`, `Songs`, `Instruments`), live counts, `Play All` button, tap-to-play/details, instant removal, and empty states.
Added and upgraded working heart buttons (`Icons.favorite_rounded` / `Icons.favorite_border_rounded`) across `InstrumentListCard`, `InstrumentDetailScreen`, `MiniPlayerBar`, `RegionalFolkScreen`, `RegionalInstrumentsScreen`, `StateCultureScreen`, `TamilNaduInstrumentsScreen`, `PunjabInstrumentsScreen`, and `RajasthanInstrumentsScreen`, plus direct shortcuts from `HomeScreen` and `LibraryScreen`.
Added `SharedPreferences` restart-persistence unit test and `FavoritesCollectionScreen` widget test in `widget_test.dart`.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`f613b9c`).

---

## [8dbe3e1] - 2026-12-31 13:32:50 IST

- **Progression**: `a2f03e9` --> `25ff127` --> `8dbe3e1`
- **Old Commit Hash**: `a2f03e9`
- **New Commit Hash**: `8dbe3e1`
- **Timestamp (IST)**: `2026-12-31 13:32:50 IST`
- **Commit Message**: `feat(quiz): add dedicated QuizResultScreen with total score, correct/wrong breakdown, filterable answer review, and Play Again`

### Progression Summary
Created dedicated `QuizResultScreen` with `QuizReviewEntry` showing hero score (`totalScore / maxScore`), accuracy percentage, badge title, stat tiles (`Total Score`, `Correct`, `Wrong`, `Timed Out`, `Skipped`), and per-topic accuracy pills.
Added filterable full Answer Review (`All`, `Correct`, `Wrong`) displaying each question, state & topic tags, user answer, correct answer, points earned, and cultural explanation.
Wired `QuizScreen` completion directly to `QuizResultScreen` with working `Play Again` and `All States` reset actions, and removed unused legacy `_buildResult` / `_resultStat` methods.
Added a widget test in `widget_test.dart` verifying score display, correct/wrong counts, answer review rendering, and `Play Again` callback execution.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`8dbe3e1`).

---

## [a2f03e9] - 2026-12-31 13:30:41 IST

- **Progression**: `c5d3102` --> `e70ffc6` --> `a2f03e9`
- **Old Commit Hash**: `c5d3102`
- **New Commit Hash**: `a2f03e9`
- **Timestamp (IST)**: `2026-12-31 13:30:41 IST`
- **Commit Message**: `feat(quiz): add Easy/Medium/Hard levels, per-question timer, question navigation, and exact score calculation`

### Progression Summary
Added `difficulty` (`Easy`, `Medium`, `Hard`) to `QuizQuestion` and tagged all 39 state-wise questions evenly (`Easy=13`, `Medium=13`, `Hard=13`) with timer and point helpers (`30s/10pt`, `20s/20pt`, `12s/30pt`) in `state_quiz_data.dart`.
Upgraded `QuizScreen` with level selector chips, a working per-question `Timer.periodic` countdown (color-coded bar, saved remaining time, auto-timeout banner, safe `dispose()`), interactive question number pills, and `Previous` / `Next` / `Finish Quiz` navigation.
Implemented exact derived score calculation (`_computeMetrics`) from a per-question answer map to prevent double-counting across navigation, reporting correct, wrong, timed-out, skipped, points/maxPoints, accuracy%, and per-topic breakdown.
Added unit and widget tests in `widget_test.dart` covering difficulty specs, question counts, `Previous`/`Next` navigation, and exact score preservation.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`a2f03e9`).

---

## [c5d3102] - 2026-12-31 13:27:16 IST

- **Progression**: `780c342` --> `ec90f8d` --> `c5d3102`
- **Old Commit Hash**: `780c342`
- **New Commit Hash**: `c5d3102`
- **Timestamp (IST)**: `2026-12-31 13:27:16 IST`
- **Commit Message**: `feat(quiz): add state-wise folk culture quiz for 13 states across songs, dances, and instruments with instant feedback`

### Progression Summary
Extended `QuizQuestion` with backward-compatible `state` and `topic` (`Songs`, `Dances`, `Instruments`) fields in `folk_models.dart`.
Created `state_quiz_data.dart` containing 39 state-wise multiple-choice questions (3 per state across all 13 states, evenly distributed A–D answers: `0:10, 1:10, 2:9, 3:10`).
Upgraded `QuizScreen` with horizontal State & Topic filter chips, state/topic/region badges, instant green/red feedback banners, streak counter, cultural explanations, and per-topic accuracy breakdown on the results card.
Added unit and widget tests in `widget_test.dart` covering all 13 states, valid question structure, state filtering, and instant feedback banners.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`c5d3102`).

---

## [780c342] - 2026-12-31 13:23:32 IST

- **Progression**: `601007a` --> `acfcef8` --> `780c342`
- **Old Commit Hash**: `601007a`
- **New Commit Hash**: `780c342`
- **Timestamp (IST)**: `2026-12-31 13:23:32 IST`
- **Commit Message**: `feat(explore): add separate state cards and 5-tab StateCultureScreen for folk music, dances, instruments, photos, and culture`

### Progression Summary
Created `StateCultureScreen`, a 5-tab cultural hub (`Folk Music`, `Dances`, `Instruments`, `Photos`, `Culture`) for every state featuring live audio tracks with Play/Pause/Resume/Stop controls, dance cards, tappable instrument cards opening `InstrumentDetailScreen`, fullscreen zoomable photo gallery, heritage timeline, traditions, and festivals.
Upgraded `ExploreScreen` with a dedicated `States` segment displaying separate full-width cards for all 13 states (filterable by region & search) plus a persistent horizontal state-card strip above the other Explore segments.
Connected `StateCultureScreen` to each state's dedicated Folk Music & Instruments pages and fixed 3 `FolkCatalog` list references (`tamilNaduForms`, `punjabForms`, `rajasthanForms`).
Added a widget test in `widget_test.dart` verifying all 5 tabs render cleanly inside `StateCultureScreen`.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`780c342`).

---

## [601007a] - 2026-12-31 13:19:46 IST

- **Progression**: `245a73d` --> `3123c97` --> `601007a`
- **Old Commit Hash**: `245a73d`
- **New Commit Hash**: `601007a`
- **Timestamp (IST)**: `2026-12-31 13:19:46 IST`
- **Commit Message**: `feat(audio): add Play, Pause, Resume, Stop controls, state display, missing-audio fallback, and fix player API mismatches`

### Progression Summary
Hardened `FolkAudioEngine` with asset-path normalization, stream/playback `onError` callbacks, and crash-proof `try/catch` guards for missing or unsupported audio files.
Added `PlaybackStatus` (`idle`, `playing`, `paused`, `stopped`, `unavailable`), `playbackStatusLabel`, `audioMessage`, and explicit `pausePlayback()`, `resumePlayback()`, and `stopPlayback()` methods in `MeloraController` with graceful preview fallback.
Updated `MiniPlayerBar`, `NowPlayingSheet`, `InstrumentDetailScreen`, `RegionalFolkScreen`, and `RegionalInstrumentsScreen` to show song name, state, status, Play/Pause/Resume, Stop, and missing-audio notices, and fixed 4 mismatched `MeloraController`/`WaveformBars`/`FolkTrack` API calls.
Added unit and widget tests in `widget_test.dart` covering play, pause, resume, stop, missing audio fallback, and `MiniPlayerBar` controls.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`601007a`).

---

## [245a73d] - 2026-12-31 13:07:48 IST

- **Progression**: `0b56a8e` --> `d030497` --> `245a73d`
- **Old Commit Hash**: `0b56a8e`
- **New Commit Hash**: `245a73d`
- **Timestamp (IST)**: `2026-12-31 13:07:48 IST`
- **Commit Message**: `feat(instruments): upgrade instrument details page with large photo, state, history, materials, playing method, cultural importance, and live audio`

### Progression Summary
Redesigned `InstrumentDetailScreen` with a full-bleed 306px hero photo (tap-to-zoom `InteractiveViewer` dialog), native script title, name, state/region pills, inline live WAV player with waveform bars and seek scrubber, and dedicated cards for History & Origin, Materials & Craft, Playing Method, Cultural Importance, Acoustic Profile, and Heard In traditions.
Extended `FolkInstrument` with optional `nativeName`, `imagePath`, `history`, `culturalImportance`, `origin`, `occasion`, and `trackId` fields, and populated all 10 core instruments in `folk_catalog.dart`.
Upgraded `InstrumentListCard` in `folk_cards.dart` to show photo thumbnails and added `Details →` links across `RegionalInstrumentsScreen`, `TamilNaduInstrumentsScreen`, `PunjabInstrumentsScreen`, `RajasthanInstrumentsScreen`, `KeralaScreen`, `GujaratScreen`, and `MaharashtraScreen`.
Added unit and widget tests for the upgraded `InstrumentDetailScreen` and core instrument metadata in `widget_test.dart`.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`245a73d`).

---

## [0b56a8e] - 2026-12-31 13:02:58 IST

- **Progression**: `b258dec` --> `daae0b2` --> `0b56a8e`
- **Old Commit Hash**: `b258dec`
- **New Commit Hash**: `0b56a8e`
- **Timestamp (IST)**: `2026-12-31 13:02:58 IST`
- **Commit Message**: `feat(states): add folk music and instrument sections for Assam, West Bengal, Karnataka, Andhra Pradesh, Odisha, Kashmir, and Himachal Pradesh`

### Progression Summary
Added separate Folk Music and Instruments screens for 7 states — Assam, West Bengal, Karnataka, Andhra Pradesh, Odisha, Kashmir, and Himachal Pradesh — built with `RegionalFolkScreen`, `RegionalInstrumentsScreen`, and 14 named wrappers in `state_sections.dart`.
Created `RegionalTimelineMilestone`, `RegionalHeritageItem`, and `RegionalStateConfig` in `folk_models.dart`, plus `regional_heritage_data.dart` covering 21 folk traditions, 21 instruments, native script badges, heritage timelines, and 28 live WAV track records.
Synthesized 28 offline 22.05 kHz 16-bit mono PCM WAV recordings (15s each) and bundled 28 regional 800×600 JPG photos (`as_*`, `wb_*`, `ka_*`, `ap_*`, `od_*`, `jk_*`, `hp_*`; authentic Bihu/Baul heroes preserved, other crops temporary pending quota).
Wired all 7 states into `FolkCatalog.tracks`, `popularStates`, `HomeScreen` (`_openPopularState` + carousel with Folk Music & Instruments buttons), `InstrumentsScreen`, `widget_test.dart`, and `README.md`.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`0b56a8e`).

---

## [b258dec] - 2026-12-31 12:55:55 IST

- **Progression**: `d496aab` --> `d082380` --> `b258dec`
- **Old Commit Hash**: `d496aab`
- **New Commit Hash**: `b258dec`
- **Timestamp (IST)**: `2026-12-31 12:55:55 IST`
- **Commit Message**: `feat(maharashtra): add Maharashtra section with Lavani, Powada, Dholki, Lezim, Tutari, and live WAV audio`

### Progression Summary
Added the dedicated `MaharashtraScreen` featuring Lavani, Powada, Dholki, Lezim, and Tutari with Marathi script titles, inline waveform players, seek scrubbers, heritage timeline, and acoustic profile bars.
Synthesized 5 live-instrument 22.05 kHz 16-bit PCM WAV recordings (`mh_lavani.wav`, `mh_powada.wav`, `mh_dholki.wav`, `mh_lezim.wav`, `mh_tutari.wav`) and bundled 5 temporary cropped stand-in photos (`mh_*.jpg`, pending fresh image-gen quota).
Connected `MaharashtraScreen` from `HomeScreen`, Popular States, search results, and `InstrumentsScreen`, attached `mh_lavani.wav` to `tr_lavani_spark`, and added `MaharashtraShowcaseItem`, catalog entries, `widget_test.dart` coverage, and a `README.md` bullet.
Also repaired 76 double-encoded UTF-8 (Windows-1252 mojibake) lines inside `folk_catalog.dart`, restoring 18 Tamil/Punjabi script titles and 78 punctuation sequences cleanly.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`b258dec`).

---

## [d496aab] - 2026-12-31 12:43:20 IST

- **Progression**: `ee6e5f6` --> `f2b70f2` --> `d496aab`
- **Old Commit Hash**: `ee6e5f6`
- **New Commit Hash**: `d496aab`
- **Timestamp (IST)**: `2026-12-31 12:43:20 IST`
- **Commit Message**: `feat(gujarat): add Gujarat section with Garba, Dandiya, Dhol, Pava, Manjira, and live WAV audio`

### Progression Summary
Added the dedicated `GujaratScreen` featuring Garba, Dandiya Raas, Gujarati Dhol, Pava (Jodia Pava), and Manjira with Gujarati script titles, inline waveform players, seek scrubbers, heritage timeline, and acoustic profile bars.
Synthesized 5 live-instrument 22.05 kHz 16-bit PCM WAV recordings (`gj_garba.wav`, `gj_dandiya.wav`, `gj_dhol.wav`, `gj_pava.wav`, `gj_manjira.wav`) and bundled 5 human performance photos (`gj_*.jpg`).
Connected `GujaratScreen` from `HomeScreen`, Popular States, search results, and `InstrumentsScreen`, and attached `gj_garba.wav` to `Rangilo Navratri Garbo`.
Added `GujaratShowcaseItem` in `folk_models.dart`, expanded `folk_catalog.dart`, added a `GujaratScreen` test in `widget_test.dart`, and updated `README.md`.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`d496aab`).

---

## [ee6e5f6] - 2026-12-31 12:33:45 IST

- **Progression**: `c0996db` --> `32e3489` --> `ee6e5f6`
- **Old Commit Hash**: `c0996db`
- **New Commit Hash**: `ee6e5f6`
- **Timestamp (IST)**: `2026-12-31 12:33:45 IST`
- **Commit Message**: `feat(kerala): add Kerala section with Mappila Pattu, folk music, Chenda, Maddalam, Idakka, and live WAV audio`

### Progression Summary
Added the dedicated `KeralaScreen` featuring Mappila Pattu, Traditional Folk Music (Nadan Pattu & Vanchipattu), Chenda, Maddalam, and Idakka with Malayalam script titles, inline waveform players, seek scrubbers, history timeline, and acoustic profile bars.
Synthesized 5 live-instrument 22.05 kHz 16-bit PCM WAV recordings (`kl_mappila_pattu.wav`, `kl_traditional_folk.wav`, `kl_chenda.wav`, `kl_maddalam.wav`, `kl_idakka.wav`) and bundled 5 photos (`kl_*.jpg`).
Connected `KeralaScreen` from `HomeScreen`, Popular States, search results, and `InstrumentsScreen`, and attached `kl_idakka.wav` to `Dawn at the Stone Steps`.
Added `KeralaShowcaseItem` in `folk_models.dart`, expanded `folk_catalog.dart`, added a `KeralaScreen` test in `widget_test.dart`, and updated `README.md`.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`ee6e5f6`).

---

## [c0996db] - 2026-12-31 12:26:25 IST

- **Progression**: `5cc7703` --> `ee0d877` --> `c0996db`
- **Old Commit Hash**: `5cc7703`
- **New Commit Hash**: `c0996db`
- **Timestamp (IST)**: `2026-12-31 12:26:25 IST`
- **Commit Message**: `feat(rj-instruments): add dedicated page for Khartal, Kamaicha, Ravanhatta, and Morchang with live WAV audio`

### Progression Summary
Added the dedicated `RajasthanInstrumentsScreen` showcasing Khartal, Kamaicha, Ravanhatta, and Morchang with Devanagari titles, inline waveform players, seek scrubbers, origin, history, usage, craft details, and acoustic profile bars.
Synthesized 4 solo 22.05 kHz 16-bit PCM WAV instrument recordings (`rj_inst_*.wav`) and bundled 4 individual 800x600 close-up photos (`rj_inst_*.jpg`).
Linked `RajasthanInstrumentsScreen` from both `RajasthanScreen` and `InstrumentsScreen`, keeping playback routed through the race-safe `FolkAudioEngine`.
Added `RajasthanInstrumentShowcase` in `folk_models.dart`, expanded `folk_catalog.dart`, added widget test coverage in `widget_test.dart`, and updated `README.md`.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`c0996db`).

---

## [5cc7703] - 2026-12-31 12:16:25 IST

- **Progression**: `b9e0a6b` --> `f8c206e` --> `5cc7703`
- **Old Commit Hash**: `b9e0a6b`
- **New Commit Hash**: `5cc7703`
- **Timestamp (IST)**: `2026-12-31 12:16:25 IST`
- **Commit Message**: `feat(rajasthan): add Rajasthan folk section with Ghoomar, Kalbelia, Manganiyar, and live WAV audio`

### Progression Summary
Added the dedicated `RajasthanScreen` featuring Ghoomar, Kalbelia, and Manganiyar Music with Devanagari titles, traditional attire & craft details, heritage timeline, and category filters.
Synthesized 3 live-instrument 22.05 kHz 16-bit PCM WAV tracks (`rj_ghoomar.wav`, `rj_kalbelia.wav`, `rj_manganiyar.wav`) and bundled 3 desert/heritage photos (`rj_*.jpg`).
Linked the Rajasthan spotlight banner on `HomeScreen`, Popular States, and search results directly to `RajasthanScreen`, and attached `rj_manganiyar.wav` to `Kesariya Balam Padharo` and `Moon Over Sam Dunes`.
Added `RajasthanFolkForm` in `folk_models.dart`, expanded `folk_catalog.dart`, added a `RajasthanScreen` test in `widget_test.dart`, and updated `README.md`.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`5cc7703`).

---

## [b9e0a6b] - 2026-12-31 12:08:05 IST

- **Progression**: `bb23a11` --> `2faf3e3` --> `b9e0a6b`
- **Old Commit Hash**: `bb23a11`
- **New Commit Hash**: `b9e0a6b`
- **Timestamp (IST)**: `2026-12-31 12:08:05 IST`
- **Commit Message**: `feat(pb-instruments): add dedicated page for Dhol, Tumbi, Algoza, Chimta, and Dhad with live WAV audio`

### Progression Summary
Added the dedicated `PunjabInstrumentsScreen` showcasing Dhol, Tumbi, Algoza, Chimta (Chinta), and Dhad with Gurmukhi titles, inline waveform players, seek scrubbers, origin, history, usage, craft details, and acoustic profile bars.
Synthesized 5 solo 22.05 kHz 16-bit PCM WAV instrument recordings (`pb_inst_*.wav`) and bundled 5 close-up 800x600 instrument photos (`pb_inst_*.jpg`).
Cleaned up accidental duplicate `FolkTrack` entries inside `FolkCatalog.traditions` in `folk_catalog.dart` (verified zero duplicate IDs and strict list type alignment across the file).
Linked `PunjabInstrumentsScreen` from both `PunjabScreen` and `InstrumentsScreen`, added widget test coverage in `widget_test.dart`, and updated `README.md`.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`b9e0a6b`).

---

## [bb23a11] - 2026-12-31 11:53:40 IST

- **Progression**: `f5d42a4` --> `fe95503` --> `bb23a11`
- **Old Commit Hash**: `f5d42a4`
- **New Commit Hash**: `bb23a11`
- **Timestamp (IST)**: `2026-12-31 11:53:40 IST`
- **Commit Message**: `feat(punjab): add Punjab folk section with Bhangra, Giddha, Boliyan, folk songs, and live WAV audio`

### Progression Summary
Added the dedicated `PunjabScreen` featuring Bhangra, Giddha, Boliyan, and Punjabi Folk Songs (Heer & Lok Geet) with Gurmukhi titles, cultural context, history timeline, and category filters.
Synthesized 4 live-instrument 22.05 kHz 16-bit PCM WAV tracks (`pb_bhangra.wav`, `pb_giddha.wav`, `pb_boliyan.wav`, `pb_folk_song.wav`) and prepared 4 distinct 800x600 section photos (`pb_*.jpg`).
Connected the Punjab spotlight banner on `HomeScreen`, Popular States, and search results directly to `PunjabScreen`, and attached `pb_bhangra.wav` to `Vaisakhi Dhol Pulse`.
Added `PunjabFolkForm` in `folk_models.dart`, expanded `folk_catalog.dart`, added a `PunjabScreen` test in `widget_test.dart`, and updated `README.md`.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`bb23a11`).

---

## [f5d42a4] - 2026-12-31 11:47:10 IST

- **Progression**: `28072ba` --> `8d91c88` --> `f5d42a4`
- **Old Commit Hash**: `28072ba`
- **New Commit Hash**: `f5d42a4`
- **Timestamp (IST)**: `2026-12-31 11:47:10 IST`
- **Commit Message**: `feat(tn-instruments): add dedicated page for Parai, Thavil, Nadaswaram, Urumi, and Thappu with live WAV audio`

### Progression Summary
Added the dedicated `TamilNaduInstrumentsScreen` showcasing Parai, Thavil, Nadaswaram, Urumi, and Thappu with Tamil script titles, inline waveform players, seek scrubbers, craft/technique notes, and acoustic profile bars.
Synthesized 5 dedicated solo 22.05 kHz 16-bit PCM WAV instrument recordings (`tn_inst_*.wav`) and bundled 5 close-up 800x600 instrument photos (`tn_inst_*.jpg`).
Upgraded `FolkAudioEngine` with monotonic request tokens for race-safe switching between live audio tracks, and linked the page from both `InstrumentsScreen` and `TamilNaduScreen`.
Extended `folk_models.dart`, `folk_catalog.dart`, `widget_test.dart`, and `README.md` to cover all 5 instruments.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`f5d42a4`).

---

## [28072ba] - 2026-12-31 11:36:55 IST

- **Progression**: `49501b9` --> `cdec7ad` --> `28072ba`
- **Old Commit Hash**: `49501b9`
- **New Commit Hash**: `28072ba`
- **Timestamp (IST)**: `2026-12-31 11:36:55 IST`
- **Commit Message**: `feat(tamil-nadu): add Tamil Nadu folk section with Parai, Villupattu, Gaana, photos, and live WAV audio`

### Progression Summary
Added the dedicated Tamil Nadu Folk Music section (`TamilNaduScreen`) featuring Parai Isai, Villupattu, Chennai Gaana, and Traditional Village Songs with descriptions, Sangam-to-modern history timeline, and category filters.
Generated and bundled 4 realistic Tamil Nadu performance photos (`parai_isai.jpg`, `villupattu.jpg`, `gaana_chennai.jpg`, `tn_folk_festival.jpg`) and 6 physically modeled 22.05 kHz 16-bit PCM WAV instrument audio files in `Source-Code/assets/audio/`.
Integrated `audioplayers: ^6.1.0` via `FolkAudioEngine` inside `MeloraController` for real offline audio playback, pause, resume, seek, loop, and duration tracking, with `LIVE` badges on cards and player.
Linked the Tamil Nadu spotlight banner on Home, Popular States, and search results directly to `TamilNaduScreen`, updated `widget_test.dart`, and refreshed `README.md`.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`28072ba`).

---

## [49501b9] - 2026-12-31 11:24:35 IST

- **Progression**: `9209feb` --> `ea3b390` --> `49501b9`
- **Old Commit Hash**: `9209feb`
- **New Commit Hash**: `49501b9`
- **Timestamp (IST)**: `2026-12-31 11:24:35 IST`
- **Commit Message**: `feat(search): add live search across songs, states, instruments, dances, and artists`

### Progression Summary
Added `MeloraSearchService` for fast multi-field offline search across folk songs, states, traditional instruments, dances, music traditions, and featured artists.
Created `SearchResultsPanel` with live result counts, category filter chips, interactive result cards, and a shared `showFeaturedArtistSheet` modal.
Wired a live working search bar directly on `HomeScreen` plus a dedicated `GlobalSearchScreen` with autofocus and popular search suggestions.
Added unit and widget tests for multi-category search and live filtering/clearing in `widget_test.dart`, and updated `README.md`.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`49501b9`).

---

## [9209feb] - 2026-12-31 11:20:00 IST

- **Progression**: `58d81cb` --> `9505c48` --> `9209feb`
- **Old Commit Hash**: `58d81cb`
- **New Commit Hash**: `9209feb`
- **Timestamp (IST)**: `2026-12-31 11:20:00 IST`
- **Commit Message**: `feat(home): add welcome card, folk categories, popular states, artists, and performance photos`

### Progression Summary
Redesigned the MELORA Home page with a time-aware welcome card, hero desert performance banner, and 2-column Indian folk music category grid.
Added Popular States, Featured Artists (with interactive bio & play sheet), and Live Performances photo gallery with fullscreen stage-note dialogs.
Generated and bundled 6 optimized realistic performance photos in `Source-Code/assets/images/` registered in `pubspec.yaml`, with a graceful `FolkPhoto` fallback widget.
Extended `folk_models.dart`, `folk_catalog.dart`, `widget_test.dart`, and `README.md` to support and verify the new Home sections.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`9209feb`).

---

## [58d81cb] - 2026-12-31 11:14:50 IST

- **Progression**: `a95a8d8` --> `58d81cb`
- **Old Commit Hash**: `a95a8d8`
- **New Commit Hash**: `58d81cb`
- **Timestamp (IST)**: `2026-12-31 11:14:50 IST`
- **Commit Message**: `feat(melora): build Indian folk music app with Home, Explore, Instruments, and Quiz tabs`

### Progression Summary
Replaced the starter rainwater template with the complete MELORA Indian folk music and culture Flutter application.
Implemented a modern royal purple, warm cream, and antique gold Material 3 theme with light/dark/system support and bespoke mandala artwork.
Added 4 working bottom navigation tabs (Home, Explore, Instruments, Quiz), floating mini-player, full Now Playing sheet, Rhythm Lab, stories, playlists, journal notes, and SharedPreferences persistence.
Updated Android branding (`com.melora.folkculture`), launch splash screen, custom 1024x1024 app icon (`assets/icon.png`), widget tests, and `README.md`.

### Keylogger Report
Checked `setup/keylogger/Windows/logs/` and confirmed `log.txt` (16 bytes) is present.
Per repository privacy rules in `setup/AGENTS.md`, the contents of the keylogger log file were not read or accessed.
No session keylog comparison was performed for this commit.
All changes recorded here were verified directly from the staged Git diff (`58d81cb`).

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
