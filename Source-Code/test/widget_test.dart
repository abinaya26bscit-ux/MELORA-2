import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:melora/models/folk_models.dart';
import 'package:melora/app.dart';
import 'package:melora/providers/melora_controller.dart';
import 'package:melora/screens/favorites_collection_screen.dart';
import 'package:melora/screens/gujarat_screen.dart';
import 'package:melora/screens/kerala_screen.dart';
import 'package:melora/screens/instrument_detail_screen.dart';
import 'package:melora/screens/maharashtra_screen.dart';
import 'package:melora/screens/quiz_result_screen.dart';
import 'package:melora/screens/quiz_screen.dart';
import 'package:melora/screens/state_culture_screen.dart';
import 'package:melora/screens/state_sections.dart';
import 'package:melora/services/regional_heritage_data.dart';
import 'package:melora/services/state_quiz_data.dart';
import 'package:melora/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:melora/widgets/mini_player_bar.dart';
import 'package:melora/screens/punjab_instruments_screen.dart';
import 'package:melora/screens/punjab_screen.dart';
import 'package:melora/screens/rajasthan_instruments_screen.dart';
import 'package:melora/screens/rajasthan_screen.dart';
import 'package:melora/screens/tamil_nadu_instruments_screen.dart';
import 'package:melora/screens/tamil_nadu_screen.dart';
import 'package:melora/services/favorites_lookup.dart';
import 'package:melora/services/folk_catalog.dart';
import 'package:melora/services/melora_search_service.dart';

void main() {
  group('FolkCatalog integrity', () {
    test('contains curated traditions, tracks, instruments, festivals, and quiz', () {
      expect(FolkCatalog.traditions.length, greaterThanOrEqualTo(12));
      expect(FolkCatalog.tracks.length, greaterThanOrEqualTo(12));
      expect(FolkCatalog.instruments.length, greaterThanOrEqualTo(10));
      expect(FolkCatalog.festivals.length, greaterThanOrEqualTo(8));
      expect(FolkCatalog.categories.length, 6);
      expect(FolkCatalog.popularStates.length, greaterThanOrEqualTo(6));
      expect(FolkCatalog.featuredArtists.length, 6);
      expect(FolkCatalog.performanceMoments.length, 6);
      expect(FolkCatalog.tamilNaduForms.length, 4);
      expect(FolkCatalog.tamilNaduInstruments.length, 5);
      expect(FolkCatalog.tamilNaduLiveTracks.length, greaterThanOrEqualTo(11));
      expect(FolkCatalog.punjabForms.length, 4);
      expect(FolkCatalog.punjabInstruments.length, 5);
      expect(FolkCatalog.punjabLiveTracks.length, greaterThanOrEqualTo(9));
      expect(FolkCatalog.rajasthanForms.length, 3);
      expect(FolkCatalog.rajasthanInstruments.length, 4);
      expect(FolkCatalog.rajasthanLiveTracks.length, greaterThanOrEqualTo(9));
      expect(FolkCatalog.keralaItems.length, 5);
      expect(FolkCatalog.keralaLiveTracks.length, greaterThanOrEqualTo(6));
      expect(FolkCatalog.gujaratItems.length, 5);
      expect(FolkCatalog.gujaratLiveTracks.length, greaterThanOrEqualTo(6));
      expect(FolkCatalog.maharashtraItems.length, 5);
      expect(FolkCatalog.maharashtraLiveTracks.length, greaterThanOrEqualTo(6));
      expect(FolkCatalog.talas.length, 4);
      expect(FolkCatalog.quizQuestions.length, 10);
    });

    test('every track references a valid tradition', () {
      for (final track in FolkCatalog.tracks) {
        expect(FolkCatalog.traditionById(track.traditionId), isNotNull);
      }
    });
  });

  group('MeloraController state', () {
    test('toggles favorites, creates playlists, and records quiz scores', () {
      final controller = MeloraController();
      addTearDown(controller.dispose);

      expect(controller.isFavorite('tr_moner'), isFalse);
      controller.toggleFavorite('tr_moner');
      expect(controller.isFavorite('tr_moner'), isTrue);

      final initialPlaylists = controller.playlists.length;
      controller.createPlaylist('Festive Gems', description: 'Test mix');
      expect(controller.playlists.length, initialPlaylists + 1);

      final created = controller.playlists.first;
      controller.addTrackToPlaylist(created.id, 'tr_moner');
      expect(controller.playlists.first.trackIds, contains('tr_moner'));

      controller.recordQuizResult(9);
      expect(controller.bestQuizScore, 9);
      expect(controller.quizzesCompleted, 1);
    });

    test('plays tracks and updates recently played queue', () {
      final controller = MeloraController();
      addTearDown(controller.dispose);

      final first = FolkCatalog.tracks.first;
      controller.playTrack(first, queue: FolkCatalog.tracks);
      expect(controller.currentTrack?.id, first.id);
      expect(controller.isPlaying, isTrue);
      expect(controller.recentlyPlayedIds.first, first.id);

      controller.togglePlayPause();
      expect(controller.isPlaying, isFalse);
    });
  });

  group('MeloraSearchService', () {
    test('finds matching songs, states, instruments, dances, and artists', () {
      expect(MeloraSearchService.search('Kesariya').songs, isNotEmpty);
      expect(MeloraSearchService.search('Rajasthan').states, isNotEmpty);
      expect(MeloraSearchService.search('Kamaicha').instruments, isNotEmpty);
      expect(MeloraSearchService.search('Garba').dances, isNotEmpty);
      expect(MeloraSearchService.search('Jaisalmer').artists, isNotEmpty);
      expect(MeloraSearchService.search('zzzz_no_match').isEmpty, isTrue);
    });
  });

  testWidgets('Home search bar shows matching results live and clears cleanly', (tester) async {
    await tester.pumpWidget(const MeloraApp());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'Garba');
    await tester.pumpAndSettle();

    expect(find.text('Folk Songs'), findsOneWidget);
    expect(find.text('Folk Dances'), findsOneWidget);
    expect(find.text('Rangilo Navratri Garbo'), findsOneWidget);

    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to MELORA'), findsOneWidget);
    expect(find.text('Voices of Living Heritage'), findsWidgets);
  });

  testWidgets('Tamil Nadu Folk Music section displays Parai, Villupattu, Gaana, and live songs', (tester) async {
    tester.view.physicalSize = const Size(1080, 3200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    final controller = MeloraController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MeloraScope(
        controller: controller,
        child: const MaterialApp(
          home: TamilNaduScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Tamil Nadu Folk Music'), findsOneWidget);
    expect(find.text('Madurai Parai Isai'), findsOneWidget);
    expect(find.text('Nellai Villupattu Ballad'), findsOneWidget);
    expect(find.text('Madras Street Gaana'), findsOneWidget);
    expect(find.text('Parai Isai'), findsWidgets);
    expect(find.text('Villupattu'), findsWidgets);
    expect(find.text('Gaana'), findsWidgets);
  });

  testWidgets('Tamil Nadu Instruments page shows Parai, Thavil, Nadaswaram, Urumi, and Thappu', (tester) async {
    tester.view.physicalSize = const Size(1080, 3200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    final controller = MeloraController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MeloraScope(
        controller: controller,
        child: const MaterialApp(
          home: TamilNaduInstrumentsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Tamil Nadu Instruments'), findsOneWidget);
    expect(find.text('Parai'), findsWidgets);
    expect(find.text('Thavil'), findsWidgets);
    expect(find.text('Nadaswaram'), findsWidgets);
    expect(find.text('Urumi'), findsWidgets);
    expect(find.text('Thappu'), findsWidgets);
  });

  testWidgets('Punjab Folk Music section shows Bhangra, Giddha, Boliyan, and folk songs', (tester) async {
    final controller = MeloraController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MeloraScope(
        controller: controller,
        child: const MaterialApp(
          home: PunjabScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Punjab Folk Music'), findsOneWidget);
    expect(find.text('Bhangra'), findsWidgets);
    expect(find.text('Giddha'), findsWidgets);
    expect(find.text('Boliyan'), findsWidgets);
    expect(find.text('Punjabi Folk Songs'), findsWidgets);
  });

  testWidgets('Punjab Instruments page shows Dhol, Tumbi, Algoza, Chimta, and Dhad', (tester) async {
    final controller = MeloraController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MeloraScope(
        controller: controller,
        child: const MaterialApp(
          home: PunjabInstrumentsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Punjab Instruments'), findsOneWidget);
    expect(find.text('Dhol'), findsWidgets);
    expect(find.text('Tumbi'), findsWidgets);
    expect(find.text('Algoza'), findsWidgets);
    expect(find.text('Chimta (Chinta)'), findsWidgets);
    expect(find.text('Dhad'), findsWidgets);
  });

  testWidgets('Rajasthan Folk Music section shows Ghoomar, Kalbelia, and Manganiyar', (tester) async {
    final controller = MeloraController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MeloraScope(
        controller: controller,
        child: const MaterialApp(
          home: RajasthanScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Rajasthan Folk Music'), findsOneWidget);
    expect(find.text('Ghoomar'), findsWidgets);
    expect(find.text('Kalbelia'), findsWidgets);
    expect(find.text('Manganiyar'), findsWidgets);
  });

  testWidgets('Rajasthan Instruments page shows Khartal, Kamaicha, Ravanhatta, and Morchang', (tester) async {
    final controller = MeloraController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MeloraScope(
        controller: controller,
        child: const MaterialApp(
          home: RajasthanInstrumentsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Rajasthan Instruments'), findsOneWidget);
    expect(find.text('Khartal'), findsWidgets);
    expect(find.text('Kamaicha'), findsWidgets);
    expect(find.text('Ravanhatta'), findsWidgets);
    expect(find.text('Morchang'), findsWidgets);
  });

  testWidgets('Kerala section shows Mappila Pattu, Traditional Folk, Chenda, Maddalam, and Idakka', (tester) async {
    tester.view.physicalSize = const Size(1080, 3200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    final controller = MeloraController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MeloraScope(
        controller: controller,
        child: const MaterialApp(
          home: KeralaScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Kerala Music & Drums'), findsOneWidget);
    expect(find.text('Mappila Pattu'), findsWidgets);
    expect(find.text('Traditional Folk'), findsWidgets);
    expect(find.text('Chenda'), findsWidgets);
    expect(find.text('Maddalam'), findsWidgets);
    expect(find.text('Idakka'), findsWidgets);
  });

  testWidgets('Gujarat section shows Garba, Dandiya, Dhol, Pava, and Manjira', (tester) async {
    tester.view.physicalSize = const Size(1080, 3200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    final controller = MeloraController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MeloraScope(
        controller: controller,
        child: const MaterialApp(
          home: GujaratScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Gujarat Folk & Raas'), findsOneWidget);
    expect(find.text('Garba'), findsWidgets);
    expect(find.text('Dandiya'), findsWidgets);
    expect(find.text('Dhol'), findsWidgets);
    expect(find.text('Pava'), findsWidgets);
    expect(find.text('Manjira'), findsWidgets);
  });

  testWidgets('Maharashtra section shows Lavani, Powada, Dholki, Lezim, and Tutari', (tester) async {
    tester.view.physicalSize = const Size(1080, 3200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    final controller = MeloraController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MeloraScope(
        controller: controller,
        child: const MaterialApp(
          home: MaharashtraScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Maharashtra Heritage'), findsOneWidget);
    expect(find.text('Lavani'), findsWidgets);
    expect(find.text('Powada'), findsWidgets);
    expect(find.text('Dholki'), findsWidgets);
    expect(find.text('Lezim'), findsWidgets);
    expect(find.text('Tutari'), findsWidgets);
  });

  test('All 7 additional regional states expose folk forms, instruments, and live WAV tracks', () {
    expect(RegionalHeritageData.allStates.length, 7);
    expect(RegionalHeritageData.tracks.length, 28);
    for (final state in RegionalHeritageData.allStates) {
      expect(state.folkForms.length, 3, reason: '${state.name} folk forms count');
      expect(state.instruments.length, 3, reason: '${state.name} instruments count');
      for (final item in [...state.folkForms, ...state.instruments]) {
        final track = FolkCatalog.trackById(item.trackId);
        expect(track, isNotNull, reason: 'Missing track ${item.trackId} for ${item.name}');
        expect(track!.hasLiveAudio, isTrue, reason: 'No audio on ${item.trackId}');
      }
    }
  });

  testWidgets('Assam Folk Music & Kashmir Instruments sections render cleanly', (tester) async {
    final controller = MeloraController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MeloraScope(
        controller: controller,
        child: const MaterialApp(
          home: AssamFolkScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Assam Folk Music'), findsOneWidget);
    expect(find.text('Bihu Geet'), findsWidgets);

    await tester.pumpWidget(
      MeloraScope(
        controller: controller,
        child: const MaterialApp(
          home: KashmirInstrumentsScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Kashmir Instruments'), findsOneWidget);
    expect(find.text('Kashmiri Santoor'), findsWidgets);
  });

  test('All core FolkInstruments have realistic photo, history, materials, playing method, cultural importance, and trackId', () {
    for (final inst in FolkCatalog.instruments) {
      expect(inst.imagePath, isNotNull, reason: '${inst.name} imagePath');
      expect(inst.history, isNotNull, reason: '${inst.name} history');
      expect(inst.culturalImportance, isNotNull, reason: '${inst.name} culturalImportance');
      expect(inst.materials.isNotEmpty, isTrue, reason: '${inst.name} materials');
      expect(inst.playingTechnique.isNotEmpty, isTrue, reason: '${inst.name} playingTechnique');
      expect(inst.trackId, isNotNull, reason: '${inst.name} trackId');
      expect(FolkCatalog.trackById(inst.trackId!), isNotNull, reason: '${inst.name} track exists');
    }
  });

  testWidgets('InstrumentDetailScreen displays large photo, name, state, history, materials, playing method, and cultural importance', (tester) async {
    final controller = MeloraController();
    addTearDown(controller.dispose);
    final ektara = FolkCatalog.instruments.first;

    await tester.pumpWidget(
      MeloraScope(
        controller: controller,
        child: MaterialApp(
          home: InstrumentDetailScreen(instrument: ektara),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(ektara.name), findsWidgets);
    expect(find.text(ektara.states), findsWidgets);
    expect(find.text('HISTORY & ORIGIN'), findsOneWidget);
    expect(find.text('MATERIALS & CRAFT'), findsOneWidget);
    expect(find.text('PLAYING METHOD'), findsOneWidget);
    expect(find.text('CULTURAL IMPORTANCE'), findsOneWidget);
  });

  test('Audio controller supports play, pause, resume, stop, and handles missing audio without crashing', () {
    final controller = MeloraController();
    addTearDown(controller.dispose);

    final track = FolkCatalog.tracks.firstWhere((t) => t.hasLiveAudio);
    controller.playTrack(track);
    expect(controller.currentTrack?.id, track.id);
    expect(controller.isPlaying, isTrue);

    controller.pausePlayback();
    expect(controller.isPlaying, isFalse);
    expect(controller.isPaused, isTrue);

    controller.resumePlayback();
    expect(controller.isPlaying, isTrue);

    controller.stopPlayback();
    expect(controller.isPlaying, isFalse);
    expect(controller.isStopped, isTrue);
    expect(controller.elapsedSeconds, 0);
    expect(controller.currentTrack?.id, track.id);

    // Missing audio asset should fall back gracefully without throwing
    const missingTrack = FolkTrack(
      id: 'tr_missing_test',
      title: 'Missing Sample Test',
      artist: 'Test Artist',
      traditionId: 'baul',
      traditionName: 'Baul',
      state: 'West Bengal',
      region: 'East',
      mood: 'Devotional',
      language: 'Instrumental',
      durationSeconds: 10,
      bpm: 90,
      ragaOrScale: 'Test',
      lyricsOriginal: '',
      lyricsTranslation: '',
      storyNote: '',
      accentColor: Color(0xFF4A1E6B),
      icon: Icons.music_note,
      audioAsset: 'audio/does_not_exist.wav',
    );
    controller.playTrack(missingTrack);
    expect(controller.currentTrack?.id, 'tr_missing_test');
    expect(controller.currentTrack?.state, 'West Bengal');
  });

  testWidgets('MiniPlayerBar shows song name, state, Play/Pause/Resume, and Stop buttons', (tester) async {
    final controller = MeloraController();
    addTearDown(controller.dispose);
    final track = FolkCatalog.trackById('tr_mh_lavani') ?? FolkCatalog.tracks.first;
    controller.playTrack(track);

    await tester.pumpWidget(
      MeloraScope(
        controller: controller,
        child: const MaterialApp(
          home: Scaffold(body: MiniPlayerBar()),
        ),
      ),
    );
    await tester.pump();

    expect(find.text(track.title), findsOneWidget);
    expect(find.textContaining(track.state), findsOneWidget);
    expect(find.byTooltip('Pause'), findsOneWidget);
    expect(find.byTooltip('Stop'), findsOneWidget);

    await tester.tap(find.byTooltip('Pause'));
    await tester.pump();
    expect(find.byTooltip('Resume'), findsOneWidget);

    await tester.tap(find.byTooltip('Stop'));
    await tester.pump();
    expect(controller.isStopped, isTrue);
    expect(find.byTooltip('Play'), findsOneWidget);
  });

  testWidgets('StateCultureScreen opens Folk Music, Dances, Instruments, Photos, and Culture tabs', (tester) async {
    final controller = MeloraController();
    addTearDown(controller.dispose);
    final state = FolkCatalog.popularStates.first;

    await tester.pumpWidget(
      MeloraScope(
        controller: controller,
        child: MaterialApp(
          home: StateCultureScreen(state: state),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(state.name), findsWidgets);
    expect(find.text('Folk Music'), findsOneWidget);
    expect(find.text('Dances'), findsOneWidget);
    expect(find.text('Instruments'), findsOneWidget);
    expect(find.text('Photos'), findsOneWidget);
    expect(find.text('Culture'), findsOneWidget);
  });

  test('StateQuizData covers all 13 states across Songs, Dances, and Instruments with valid answers', () {
    expect(StateQuizData.stateQuestions.length, 39);
    for (final state in StateQuizData.states.where((s) => s != 'All States')) {
      final qs = StateQuizData.stateQuestions.where((q) => q.state == state).toList();
      expect(qs.length, 3, reason: '$state question count');
      expect(qs.map((q) => q.topic).toSet(), {'Songs', 'Dances', 'Instruments'}, reason: '$state topics');
      for (final q in qs) {
        expect(q.options.length, 4);
        expect(q.correctIndex, inInclusiveRange(0, 3));
      }
    }
  });

  testWidgets('QuizScreen filters by state and shows instant feedback banner on answer selection', (tester) async {
    final controller = MeloraController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MeloraScope(
        controller: controller,
        child: const MaterialApp(
          home: QuizScreen(isTab: true),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('QUESTION 1 OF 10'), findsOneWidget);
    await tester.tap(find.text('Tamil Nadu'));
    await tester.pumpAndSettle();
    expect(find.text('QUESTION 1 OF 3'), findsOneWidget);
    expect(find.text('TAMIL NADU'), findsOneWidget);

    await tester.tap(find.text('Villupattu'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Correct!'), findsOneWidget);
  });

  test('StateQuizData defines Easy, Medium, and Hard levels with timer & points', () {
    expect(StateQuizData.difficulties, ['All Levels', 'Easy', 'Medium', 'Hard']);
    expect(StateQuizData.secondsForDifficulty('Easy'), 30);
    expect(StateQuizData.secondsForDifficulty('Medium'), 20);
    expect(StateQuizData.secondsForDifficulty('Hard'), 12);
    expect(StateQuizData.pointsForDifficulty('Easy'), 10);
    expect(StateQuizData.pointsForDifficulty('Medium'), 20);
    expect(StateQuizData.pointsForDifficulty('Hard'), 30);
    expect(StateQuizData.stateQuestions.where((q) => q.difficulty == 'Easy').length, 13);
    expect(StateQuizData.stateQuestions.where((q) => q.difficulty == 'Medium').length, 13);
    expect(StateQuizData.stateQuestions.where((q) => q.difficulty == 'Hard').length, 13);
  });

  testWidgets('QuizScreen navigates Previous/Next and calculates exact score without double counting', (tester) async {
    final controller = MeloraController();
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MeloraScope(
        controller: controller,
        child: const MaterialApp(
          home: QuizScreen(isTab: true),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Select Tamil Nadu (3 questions: 1 Easy 10pt, 1 Medium 20pt, 1 Hard 30pt = 60pt max)
    await tester.tap(find.text('Tamil Nadu'));
    await tester.pump();
    expect(find.text('QUESTION 1 OF 3'), findsOneWidget);
    expect(find.text('0/60 pts'), findsOneWidget);

    await tester.tap(find.text('Villupattu'));
    await tester.pump();
    expect(find.text('10/60 pts'), findsOneWidget);

    // Move Next then back Previous — score must stay exact (never double-counted!)
    await tester.tap(find.text('Next'));
    await tester.pump();
    expect(find.text('QUESTION 2 OF 3'), findsOneWidget);

    await tester.tap(find.text('Previous'));
    await tester.pump();
    expect(find.text('QUESTION 1 OF 3'), findsOneWidget);
    expect(find.text('10/60 pts'), findsOneWidget);
  });

  testWidgets('QuizResultScreen shows total score, correct, wrong, answer review, and Play Again', (tester) async {
    var replayed = false;
    final qs = StateQuizData.stateQuestions.where((q) => q.state == 'Tamil Nadu').toList();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: QuizResultScreen(
            totalScore: 30,
            maxScore: 60,
            correctCount: 2,
            wrongCount: 1,
            timedOutCount: 0,
            skippedCount: 0,
            accuracyPercent: 67,
            bestScore: 2,
            filterSummary: 'Tamil Nadu • All Topics • All Levels',
            topicCorrect: const {'Songs': 1, 'Dances': 1, 'Instruments': 0},
            topicTotal: const {'Songs': 1, 'Dances': 1, 'Instruments': 1},
            reviewEntries: [
              QuizReviewEntry(
                questionNumber: 1,
                question: qs[0],
                selectedOptionIndex: qs[0].correctIndex,
                timedOut: false,
                pointsAvailable: 10,
              ),
              QuizReviewEntry(
                questionNumber: 2,
                question: qs[1],
                selectedOptionIndex: qs[1].correctIndex,
                timedOut: false,
                pointsAvailable: 20,
              ),
              QuizReviewEntry(
                questionNumber: 3,
                question: qs[2],
                selectedOptionIndex: (qs[2].correctIndex + 1) % 4,
                timedOut: false,
                pointsAvailable: 30,
              ),
            ],
            onPlayAgain: () => replayed = true,
            onResetAll: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('30 / 60 pts'), findsOneWidget);
    expect(find.text('Correct'), findsWidgets);
    expect(find.text('Wrong'), findsWidgets);
    expect(find.text('Answer Review'), findsOneWidget);

    await tester.tap(find.text('Play Again').first);
    expect(replayed, isTrue);
  });

  test('Favorited songs and state instruments persist across app restarts via SharedPreferences', () async {
    SharedPreferences.setMockInitialValues({});
    final storage1 = await StorageService.init();
    final c1 = MeloraController(storage: storage1);

    // Heart a song and a state-specific instrument (Assam Pepa)
    c1.toggleFavorite('tr_mh_lavani');
    c1.toggleFavorite('inst_as_pepa_inst');
    expect(c1.isFavorite('tr_mh_lavani'), isTrue);
    expect(c1.isFavorite('inst_as_pepa_inst'), isTrue);
    c1.dispose();

    // Simulate closing and reopening the app
    final storage2 = await StorageService.init();
    final c2 = MeloraController(storage: storage2);
    addTearDown(c2.dispose);

    expect(c2.favoriteTracks.any((t) => t.id == 'tr_mh_lavani'), isTrue);
    expect(c2.favoriteInstruments.any((i) => i.id == 'as_pepa_inst'), isTrue);
  });

  testWidgets('FavoritesCollectionScreen displays saved songs and instruments across tabs', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final storage = await StorageService.init();
    final controller = MeloraController(storage: storage);
    addTearDown(controller.dispose);
    controller.toggleFavorite('tr_mh_lavani');
    controller.toggleFavorite('inst_as_pepa_inst');

    await tester.pumpWidget(
      MeloraScope(
        controller: controller,
        child: const MaterialApp(
          home: FavoritesCollectionScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('My Favorites'), findsOneWidget);
    expect(find.text('All (2)'), findsOneWidget);
    expect(find.text('Songs (1)'), findsOneWidget);
    expect(find.text('Instruments (1)'), findsOneWidget);
    expect(find.text('Pepa'), findsOneWidget);
  });

  test('Language choice, favorites, and recently viewed items persist across app restarts', () async {
    SharedPreferences.setMockInitialValues({});
    final storage1 = await StorageService.init();
    final c1 = MeloraController(storage: storage1);

    c1.setLanguage('ta');
    c1.toggleFavorite('tr_mh_lavani');
    c1.toggleFavorite('inst_as_pepa_inst');
    c1.recordViewed(kind: 'state', id: 'Tamil Nadu', title: 'Tamil Nadu', subtitle: 'South');
    c1.recordViewed(kind: 'instrument', id: 'ektara', title: 'Ektara', subtitle: 'West Bengal');
    c1.dispose();

    final storage2 = await StorageService.init();
    final c2 = MeloraController(storage: storage2);
    addTearDown(c2.dispose);

    expect(c2.languageCode, 'ta');
    expect(c2.isTamil, isTrue);
    expect(c2.strings.navHome, 'முகப்பு');
    expect(c2.strings.navExplore, 'ஆராய்');
    expect(c2.strings.navInstruments, 'கருவிகள்');
    expect(c2.strings.navQuiz, 'வினாடி');
    expect(c2.favoriteTracks.any((t) => t.id == 'tr_mh_lavani'), isTrue);
    expect(c2.favoriteInstruments.any((i) => i.id == 'as_pepa_inst'), isTrue);
    expect(c2.recentlyViewedItems.length, 2);
    expect(c2.recentlyViewedItems.first.title, 'Ektara');
  });

  testWidgets('Switching language to Tamil updates bottom navigation labels live', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final storage = await StorageService.init();
    final controller = MeloraController(storage: storage);
    addTearDown(controller.dispose);

    await tester.pumpWidget(MeloraApp(controller: controller));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    controller.setLanguage('ta');
    await tester.pumpAndSettle();

    expect(find.text('முகப்பு'), findsOneWidget);
    expect(find.text('ஆராய்'), findsOneWidget);
    expect(find.text('கருவிகள்'), findsOneWidget);
    expect(find.text('வினாடி'), findsOneWidget);
  });

  test('Master QA: all-state instrument search, unique instrument IDs, and linked images resolve cleanly', () {
    final allInst = FavoritesLookup.allInstruments;
    expect(allInst.length, greaterThanOrEqualTo(50));
    expect(allInst.map((i) => i.id).toSet().length, allInst.length);
    for (final inst in allInst) {
      expect(inst.imagePath, isNotNull, reason: '${inst.name} imagePath');
    }

    expect(MeloraSearchService.search('Tutari').instruments.any((i) => i.name.contains('Tutari')), isTrue);
    expect(MeloraSearchService.search('Santoor').instruments.any((i) => i.name.contains('Santoor')), isTrue);
    expect(MeloraSearchService.search('Khartal').instruments.any((i) => i.name.contains('Khartal')), isTrue);
    expect(MeloraSearchService.search('Pepa').instruments.any((i) => i.name.contains('Pepa')), isTrue);
    expect(MeloraSearchService.search('Tamil Nadu').states.length, 1);
  });

  testWidgets('All 4 bottom navigation buttons open their pages without errors', (tester) async {
    await tester.pumpWidget(const MeloraApp());
    await tester.pumpAndSettle();

    final navBar = find.byType(NavigationBar);

    // Verify all 4 bottom navigation labels
    expect(find.descendant(of: navBar, matching: find.text('Home')), findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('Explore')), findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('Instruments')), findsOneWidget);
    expect(find.descendant(of: navBar, matching: find.text('Quiz')), findsOneWidget);

    // Home page
    expect(find.text('MELORA'), findsOneWidget);
    expect(find.text('Welcome to MELORA'), findsOneWidget);
    expect(find.text('Voices of Living Heritage'), findsWidgets);
    expect(find.text('Folk Categories'), findsOneWidget);

    // Explore page
    await tester.tap(find.descendant(of: navBar, matching: find.text('Explore')));
    await tester.pumpAndSettle();
    expect(find.text('Cultural Atlas'), findsOneWidget);
    expect(find.text('Baul Sangeet'), findsOneWidget);

    // Instruments page
    await tester.tap(find.descendant(of: navBar, matching: find.text('Instruments')));
    await tester.pumpAndSettle();
    expect(find.text('Folk Instruments'), findsOneWidget);
    expect(find.text('Ektara'), findsWidgets);

    // Quiz page
    await tester.tap(find.descendant(of: navBar, matching: find.text('Quiz')));
    await tester.pumpAndSettle();
    expect(find.text('Folk Heritage Quiz'), findsOneWidget);
    expect(find.text('QUESTION 1 OF 10'), findsOneWidget);

    // Return to Home
    await tester.tap(find.descendant(of: navBar, matching: find.text('Home')));
    await tester.pumpAndSettle();
    expect(find.text('Welcome to MELORA'), findsOneWidget);
    expect(find.text('Voices of Living Heritage'), findsWidgets);
  });
}
