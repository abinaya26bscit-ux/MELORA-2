import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:melora/app.dart';
import 'package:melora/providers/melora_controller.dart';
import 'package:melora/services/folk_catalog.dart';

void main() {
  group('FolkCatalog integrity', () {
    test('contains curated traditions, tracks, instruments, festivals, and quiz', () {
      expect(FolkCatalog.traditions.length, greaterThanOrEqualTo(12));
      expect(FolkCatalog.tracks.length, greaterThanOrEqualTo(12));
      expect(FolkCatalog.instruments.length, greaterThanOrEqualTo(10));
      expect(FolkCatalog.festivals.length, greaterThanOrEqualTo(8));
      expect(FolkCatalog.categories.length, 6);
      expect(FolkCatalog.popularStates.length, 6);
      expect(FolkCatalog.featuredArtists.length, 6);
      expect(FolkCatalog.performanceMoments.length, 6);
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
    expect(find.text('Voices of Living Heritage'), findsOneWidget);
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
    expect(find.text('Voices of Living Heritage'), findsOneWidget);
  });
}
