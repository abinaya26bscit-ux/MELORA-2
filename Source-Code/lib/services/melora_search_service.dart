import '../models/folk_models.dart';
import 'favorites_lookup.dart';
import 'folk_catalog.dart';

/// Aggregated multi-category search results for MELORA.
class MeloraSearchResults {
  const MeloraSearchResults({
    required this.query,
    required this.songs,
    required this.states,
    required this.instruments,
    required this.dances,
    required this.artists,
    required this.musicTraditions,
  });

  final String query;
  final List<FolkTrack> songs;
  final List<PopularState> states;
  final List<FolkInstrument> instruments;
  final List<FolkTradition> dances;
  final List<FeaturedArtist> artists;
  final List<FolkTradition> musicTraditions;

  int get totalCount =>
      songs.length +
      states.length +
      instruments.length +
      dances.length +
      artists.length +
      musicTraditions.length;

  bool get isEmpty => totalCount == 0;
}

/// Pure offline search across folk songs, states, instruments, dances & artists.
abstract final class MeloraSearchService {
  static const List<String> suggestedQueries = [
    'Rajasthan',
    'Garba',
    'Ektara',
    'Bhangra',
    'Baul',
    'Kamaicha',
    'Lavani',
    'Kerala',
    'Bihu',
    'Chhau',
  ];

  static MeloraSearchResults search(String rawQuery) {
    final query = rawQuery.trim().toLowerCase();
    if (query.isEmpty) {
      return const MeloraSearchResults(
        query: '',
        songs: [],
        states: [],
        instruments: [],
        dances: [],
        artists: [],
        musicTraditions: [],
      );
    }

    final songs = FolkCatalog.tracks.where((t) {
      final haystack =
          '${t.title} ${t.artist} ${t.traditionName} ${t.state} ${t.region} ${t.mood} ${t.language} ${t.ragaOrScale} ${t.lyricsOriginal} ${t.lyricsTranslation}'
              .toLowerCase();
      return haystack.contains(query);
    }).toList();

    final states = FolkCatalog.popularStates.where((s) {
      final haystack =
          '${s.name} ${s.region} ${s.tagline} ${s.signatureForms}'.toLowerCase();
      return haystack.contains(query);
    }).toList();

    final instruments = FavoritesLookup.allInstruments.where((i) {
      final haystack =
          '${i.name} ${i.family} ${i.region} ${i.states} ${i.materials} ${i.description}'
              .toLowerCase();
      return haystack.contains(query);
    }).toList();

    final dances = FolkCatalog.traditions.where((t) {
      if (t.category != 'Dance') return false;
      final haystack =
          '${t.name} ${t.subtitle} ${t.state} ${t.region} ${t.mood} ${t.community} dance'
              .toLowerCase();
      return haystack.contains(query);
    }).toList();

    final musicTraditions = FolkCatalog.traditions.where((t) {
      if (t.category == 'Dance') return false;
      final haystack =
          '${t.name} ${t.subtitle} ${t.state} ${t.region} ${t.mood} ${t.community} music song'
              .toLowerCase();
      return haystack.contains(query);
    }).toList();

    final artists = FolkCatalog.featuredArtists.where((a) {
      final haystack =
          '${a.name} ${a.role} ${a.state} ${a.traditionName} ${a.signatureInstrument} ${a.bio} artist'
              .toLowerCase();
      return haystack.contains(query);
    }).toList();

    return MeloraSearchResults(
      query: rawQuery.trim(),
      songs: songs,
      states: states,
      instruments: instruments,
      dances: dances,
      artists: artists,
      musicTraditions: musicTraditions,
    );
  }
}
