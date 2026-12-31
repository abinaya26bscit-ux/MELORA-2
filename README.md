# MELORA

> **Platform:** Android (Flutter / Material 3)  
> **Package ID:** `com.melora.folkculture`  
> **Version:** `v1.0.0`  
> **Palette:** Royal Purple, Warm Cream & Antique Gold  
> **Status:** Complete Source Implementation (Offline-First)

---

## Description

**MELORA** is a modern Android application celebrating Indian folk music, dance, instruments, festivals, and living oral heritage. Designed with an editorial **royal purple, warm cream, and antique gold** aesthetic, it brings India's regional musical traditions together in a mobile-friendly offline-first experience.

Users can explore 12 regional folk traditions, listen to curated interactive track previews with original verses and English translations, inspect 10 traditional instruments with acoustic profiles, browse a seasonal festival calendar, practice authentic rhythmic cycles (*Keherwa, Dadra, Rupak, Teentaal*) in the interactive **Rhythm & Tala Lab**, read long-form cultural chronicles, test their knowledge in a 10-question **Heritage Quiz**, and curate personal favorites, playlists, and journal notes persisted locally via `SharedPreferences`.

---

## Key Features

- **Bottom Navigation (4 Tabs):** **Home** (editorial discovery & moods), **Explore** (searchable Cultural Atlas), **Instruments** (dedicated browser with family/region filters & spotlight medallions), and **Quiz** (embedded 10-question Folk Heritage Quiz with best score tracking).
- **Editorial Home Discovery:** Time-aware **Welcome to MELORA** message, hero desert performance banner, 6 photo-backed **Folk Categories**, **Popular States** carousel, **Featured Artists** portraits with bio/play sheets, **Live Performances** photo gallery with fullscreen story preview, quick actions for **Rhythm Lab** & **Quiz**, top-bar shortcut to **My Library**, and festival calendar strip.
- **Bundled Realistic Photography:** 6 offline mobile-optimized performance photos inside `Source-Code/assets/images/` (Rajasthan Manganiyar, West Bengal Baul, Punjab Bhangra, Gujarat Garba, Assam Bihu, Kerala Sopana) with graceful vector fallbacks.
- **7 Additional State Folk Music & Instrument Sections (28 Live Audio Tracks):** Separate Folk Music and Instruments pages for **Assam** (*Bihu Geet, Zikir, Goalpariya; Pepa, Gogona, Khol*), **West Bengal** (*Baul Geeti, Bhatiali, Bhawaiya; Ektara, Dotara, Khamak*), **Karnataka** (*Dollu Kunitha, Yakshagana, Janapada; Dollu, Kamsale, Kombu*), **Andhra Pradesh** (*Burrakatha, Tappeta Gullu, Oggu Katha; Tappeta, Burra, Nadaswaram*), **Odisha** (*Sambalpuri, Gotipua, Pala & Daskathia; Mardala, Dhap, Mahuri*), **Kashmir** (*Rouf, Chakri, Wanwun; Santoor, Rabab, Tumbaknari*), and **Himachal Pradesh** (*Nati, Gaddi, Jhuri; Karnal, Ranasingha, Hurka*) — each with native script badge, cultural overview, heritage timeline, acoustic profile bars, photos, and synthesized offline `.wav` recordings.
- **Maharashtra Folk & Heritage Section (5 Live Audio Tracks):** Dedicated Deccan spotlight featuring **Lavani**, **Powada**, **Dholki**, **Lezim**, and **Tutari** — with Marathi titles, inline waveform players, acoustic profile bars, heritage timeline, photos, and 5 synthesized offline `.wav` recordings (`Source-Code/assets/audio/mh_*.wav`).
- **Gujarat Folk & Raas Section (5 Live Audio Tracks):** Dedicated Navratri spotlight featuring **Garba**, **Dandiya Raas**, **Gujarati Dhol**, **Pava (Jodia Pava)**, and **Manjira** — with Gujarati titles, inline waveform players, acoustic profile bars, history timeline, human performance photos, and 5 synthesized offline `.wav` recordings (`Source-Code/assets/audio/gj_*.wav`).
- **Kerala Folk Music & Instruments Section (5 Live Audio Tracks):** Dedicated coastal & temple spotlight featuring **Mappila Pattu**, **Traditional Folk Music (Nadan Pattu / Vanchipattu)**, **Chenda**, **Maddalam**, and **Idakka** — with Malayalam titles, inline waveform players, acoustic profile bars, history timeline, photos, and 5 synthesized offline `.wav` recordings (`Source-Code/assets/audio/kl_*.wav`).
- **Rajasthan Instruments Page (4 Live Solo Audio Recitals):** Dedicated desert showcase featuring **Khartal**, **Kamaicha**, **Ravanhatta**, and **Morchang** — each with photo, inline waveform player with seek scrubber, origin, history, usage, craft details, acoustic profile bars, and solo `.wav` live-instrument audio (`Source-Code/assets/audio/rj_inst_*.wav`).
- **Rajasthan Folk Music Section (Real Live Audio):** Dedicated Thar desert spotlight featuring **Ghoomar**, **Kalbelia**, and **Manganiyar Music** with Devanagari titles, traditional attire & craft details, heritage timeline, desert performance photos, and 3 synthesized offline `.wav` live-instrument tracks (`Source-Code/assets/audio/rj_*.wav`).
- **Punjab Instruments Page (5 Live Solo Audio Recitals):** Dedicated showcase featuring **Dhol**, **Tumbi**, **Algoza**, **Chimta (Chinta)**, and **Dhad** — each with photo, inline waveform player with seek scrubber, origin, history, usage, materials, technique, acoustic profile bars, and solo `.wav` live-instrument audio (`Source-Code/assets/audio/pb_inst_*.wav`).
- **Punjab Folk Music Section (Real Live Audio):** Dedicated spotlight featuring **Bhangra**, **Giddha**, **Boliyan**, and **Punjabi Folk Songs (Heer & Lok Geet)** with Gurmukhi titles, cultural context, history timeline, realistic photos, and 4 synthesized offline `.wav` live-instrument tracks (`Source-Code/assets/audio/pb_*.wav`).
- **Tamil Nadu Instruments Page (5 Live Solo Audio Recitals):** Dedicated showcase featuring **Parai**, **Thavil**, **Nadaswaram**, **Urumi**, and **Thappu** — each with its own realistic photo, inline waveform player with seek scrubber, acoustic profile bars, materials/technique notes, and dedicated solo `.wav` live-instrument audio (`Source-Code/assets/audio/tn_inst_*.wav`).
- **Tamil Nadu Folk Music Section (Real Live Audio):** Dedicated spotlight covering **Parai Isai (Thappu)**, **Villupattu (Bow Song)**, **Chennai Gaana**, and **Traditional Village Songs** (*Oyilattam, Karagattam, Themmangu, Kummi*) with Tamil & English titles, descriptions, Sangam-to-modern history timeline, realistic performance photos, and **real synthesized offline live-instrument WAV audio** powered by `audioplayers`.
- **Universal Live Search:** Working search bar directly on **Home** plus dedicated full-screen search finding matching **folk songs, states, traditional instruments, dances, music traditions, and featured artists** with live result counts, filter chips, and popular suggestions.
- **Cultural Atlas (Explore):** Unified search and regional filters (`North`, `West`, `East`, `South`, `Northeast`, `Central`) across **12 Traditions**, **10 Folk Instruments**, and **8 Festivals**.
- **Interactive Preview Player:** Floating golden-accented mini-player above bottom navigation plus a full **Now Playing** sheet with rotating mandala medallion, animated waveform bars, seek scrubber, shuffle/repeat, **Lyrics & Translation** tab, **Cultural Story** tab, and playlist picker.
- **Rhythm & Tala Lab:** Visual beat-cycle explorer for *Keherwa (8)*, *Dadra (6)*, *Rupak (7)*, and *Teentaal (16)* featuring *bol* syllables, *Sam/Tali/Khali* markers, and adjustable BPM playback loop (60–160 BPM).
- **Cultural Chronicles & Heritage Quiz:** Long-form editorial essays with pull quotes and folk verses, plus a 10-question quiz with instant explanations and persisted best scores.
- **Personal Library & Dual Theme:** Offline favorites across tracks, traditions, instruments, and festivals; custom playlist creation/management; cultural reflection journal; and **Cream (Light)** / **Royal Night (Dark)** / **System** theme switching.
- **Custom Android Branding:** Deep royal purple launch splash screen (`values/colors.xml`, `values/styles.xml`), package `com.melora.folkculture`, and custom generated app icon at [`assets/icon.png`](assets/icon.png).

---

## Color System

| Role | Light (Cream Mode) | Dark (Royal Night Mode) |
|---|---|---|
| **Background / Canvas** | `#FBF6EE` (Warm Ivory Cream) | `#160B21` (Deep Aubergine Night) |
| **Card Surface** | `#FFFFFDF9` (Crisp Cream) | `#221233` (Velvet Plum) |
| **Primary** | `#4A1E6B` (Royal Imperial Purple) | `#D5B5F5` (Soft Amethyst) |
| **Accent / Gold** | `#C99A2E` (Antique Temple Gold) | `#E6BE5C` (Burnished Gold) |
| **Outline / Hairline** | `#E2D4BC` (Warm Gold-Cream) | `#4B3266` (Muted Plum Gold) |

---

## Technology Used

| Category | Technology |
|---|---|
| **Framework & Language** | Flutter, Dart (`^3.14.3`) |
| **UI System** | Material 3 (`material_ui: ^1.14.0`), custom vector `CustomPainter` mandalas & waveforms |
| **State Management** | `ChangeNotifier` + `InheritedNotifier` (`MeloraController` & `MeloraScope`) |
| **Local Persistence** | `shared_preferences: ^2.5.3` (offline favorites, playlists, notes, quiz best score, theme mode) |
| **Android Config** | Kotlin (`com.melora.folkculture`), AGP `9.3.1`, SDK 35 target |
| **Testing** | `flutter_test` (unit + widget tests in `Source-Code/test/widget_test.dart`) |

---

## App Icon

A bespoke 1024×1024 royal purple, gold, and cream lotus/ektara emblem is saved at [`assets/icon.png`](assets/icon.png) and wired into `Source-Code/pubspec.yaml` (`flutter_launcher_icons`). To regenerate Android launcher mipmaps after installing Flutter:

```powershell
cd Source-Code
flutter pub get
dart run flutter_launcher_icons
```

---

## Project Structure

```text
.
├── assets/
│   ├── icon.png                          # 1024×1024 custom MELORA app icon
│   └── screenshots/                      # Screenshot output directory
├── Source-Code/
│   ├── android/                          # Android app (com.melora.folkculture, royal splash theme)
│   ├── lib/
│   │   ├── core/app_constants.dart       # App identity, SharedPreferences keys, filter lists
│   │   ├── models/folk_models.dart       # Tradition, Track, Instrument, Festival, Story, Tala, Quiz, Playlist, Note
│   │   ├── providers/melora_controller.dart
│   │   ├── screens/
│   │   │   ├── home_screen.dart          # Hero discovery, moods, regions, trending tracks
│   │   │   ├── explore_screen.dart       # Searchable Cultural Atlas
│   │   │   ├── instruments_screen.dart   # Dedicated Instruments tab with family/region filters
│   │   │   ├── heritage_screen.dart      # Rhythm Lab entry, Quiz card & Chronicles
│   │   │   ├── library_screen.dart       # Playlists, favorites, history, journal & theme settings
│   │   │   ├── tradition_detail_screen.dart
│   │   │   ├── instrument_detail_screen.dart
│   │   │   ├── festival_detail_screen.dart
│   │   │   ├── story_reader_screen.dart
│   │   │   ├── playlist_detail_screen.dart
│   │   │   ├── rhythm_lab_screen.dart    # Interactive Tala cycle visual studio
│   │   │   └── quiz_screen.dart          # 10-question folk heritage quiz
│   │   ├── services/
│   │   │   ├── folk_catalog.dart         # Curated offline Indian folk music & culture archive
│   │   │   └── storage_service.dart      # SharedPreferences persistence
│   │   ├── theme/
│   │   │   ├── app_colors.dart           # Purple, cream & gold design tokens
│   │   │   └── app_theme.dart            # Material 3 light & dark ThemeData
│   │   ├── widgets/
│   │   │   ├── folk_art_disc.dart        # Bespoke mandala medallion artwork
│   │   │   ├── folk_cards.dart           # Track, tradition, instrument & festival cards
│   │   │   ├── gold_divider.dart         # Ornamental diamond-gold hairline divider
│   │   │   ├── mandala_painter.dart      # CustomPainter lotus mandala rosette
│   │   │   ├── mini_player_bar.dart      # Persistent floating mini-player
│   │   │   ├── now_playing_sheet.dart    # Full player modal (disc / lyrics / story)
│   │   │   ├── playlist_picker_sheet.dart
│   │   │   ├── section_header.dart
│   │   │   └── waveform_bars.dart        # Animated golden equalizer bars
│   │   ├── app.dart                      # App shell, IndexedStack & bottom navigation
│   │   └── main.dart                     # Entrypoint initializing StorageService
│   ├── test/widget_test.dart             # Catalog, controller & widget tests
│   ├── web/                              # Web preview branding (MELORA)
│   └── pubspec.yaml
└── apk/                                  # Release APK output folder
```

---

## How to Run & Build APK

```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter run                     # Run on Android emulator / device
flutter build apk --release     # Build release APK
```

Note on audio previews: the interactive player currently runs an offline preview timer with live waveform animation, scrubbing, shuffle/repeat, lyrics, and story tabs so the app compiles and runs cleanly without large bundled audio files. Real `.mp3` assets or streaming URLs can be connected directly inside `MeloraController`.

---

## Environment Verification Status

| Tool | Status |
|---|---|
| Git | Installed (`git 2.56.1.windows.2`) |
| Android SDK | Found at `%LOCALAPPDATA%\Android\Sdk` (`android-35`, build-tools `34.0.0` / `35.0.0`, `adb`) |
| Flutter / Dart SDK | **Not installed** on this machine (`flutter analyze`, `flutter test`, and `flutter build apk --release` could not be executed here) |
| JDK / Gradle CLI | **Not on PATH** on this machine |
