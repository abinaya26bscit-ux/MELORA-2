import 'package:material_ui/material_ui.dart';

class FolkTradition {
  const FolkTradition({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.state,
    required this.region,
    required this.category,
    required this.mood,
    required this.era,
    required this.community,
    required this.occasion,
    required this.description,
    required this.culturalSignificance,
    required this.signatureRhythm,
    required this.instrumentIds,
    required this.accentColor,
    required this.icon,
    this.isFeatured = false,
  });

  final String id;
  final String name;
  final String subtitle;
  final String state;
  final String region;
  final String category;
  final String mood;
  final String era;
  final String community;
  final String occasion;
  final String description;
  final String culturalSignificance;
  final String signatureRhythm;
  final List<String> instrumentIds;
  final Color accentColor;
  final IconData icon;
  final bool isFeatured;
}

class FolkTrack {
  const FolkTrack({
    required this.id,
    required this.title,
    required this.artist,
    required this.traditionId,
    required this.traditionName,
    required this.state,
    required this.region,
    required this.mood,
    required this.language,
    required this.durationSeconds,
    required this.bpm,
    required this.ragaOrScale,
    required this.lyricsOriginal,
    required this.lyricsTranslation,
    required this.storyNote,
    required this.accentColor,
    required this.icon,
    this.isTrending = false,
    this.audioAsset,
  });

  final String id;
  final String title;
  final String artist;
  final String traditionId;
  final String traditionName;
  final String state;
  final String region;
  final String mood;
  final String language;
  final int durationSeconds;
  final int bpm;
  final String ragaOrScale;
  final String lyricsOriginal;
  final String lyricsTranslation;
  final String storyNote;
  final Color accentColor;
  final IconData icon;
  final bool isTrending;
  /// Optional bundled asset path relative to `assets/` (e.g., `audio/tn_parai_isai.wav`).
  final String? audioAsset;

  bool get hasLiveAudio => audioAsset != null && audioAsset!.isNotEmpty;

  String get formattedDuration {
    final mins = durationSeconds ~/ 60;
    final secs = durationSeconds % 60;
    return '$mins:${secs.toString().padLeft(2, '0')}';
  }
}

class FolkInstrument {
  const FolkInstrument({
    required this.id,
    required this.name,
    required this.family,
    required this.region,
    required this.states,
    required this.materials,
    required this.description,
    required this.playingTechnique,
    required this.traditionIds,
    required this.pitchProfile,
    required this.resonanceProfile,
    required this.tempoRole,
    required this.portability,
    required this.accentColor,
    required this.icon,
    this.nativeName,
    this.imagePath,
    this.history,
    this.culturalImportance,
    this.origin,
    this.occasion,
    this.trackId,
  });

  final String id;
  final String name;
  final String family;
  final String region;
  final String states;
  final String materials;
  final String description;
  final String playingTechnique;
  final List<String> traditionIds;
  final double pitchProfile;
  final double resonanceProfile;
  final double tempoRole;
  final double portability;
  final Color accentColor;
  final IconData icon;
  final String? nativeName;
  final String? imagePath;
  final String? history;
  final String? culturalImportance;
  final String? origin;
  final String? occasion;
  final String? trackId;
}

class FolkFestival {
  const FolkFestival({
    required this.id,
    required this.name,
    required this.month,
    required this.season,
    required this.state,
    required this.region,
    required this.theme,
    required this.description,
    required this.musicForms,
    required this.rituals,
    required this.accentColor,
    required this.icon,
  });

  final String id;
  final String name;
  final String month;
  final String season;
  final String state;
  final String region;
  final String theme;
  final String description;
  final List<String> musicForms;
  final List<String> rituals;
  final Color accentColor;
  final IconData icon;
}

class CulturalStory {
  const CulturalStory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.readMinutes,
    required this.region,
    required this.era,
    required this.pullQuote,
    required this.verseOriginal,
    required this.verseTranslation,
    required this.paragraphs,
    required this.relatedTraditionId,
    required this.accentColor,
    required this.icon,
  });

  final String id;
  final String title;
  final String subtitle;
  final int readMinutes;
  final String region;
  final String era;
  final String pullQuote;
  final String verseOriginal;
  final String verseTranslation;
  final List<String> paragraphs;
  final String relatedTraditionId;
  final Color accentColor;
  final IconData icon;
}

class TalaBeat {
  const TalaBeat({
    required this.number,
    required this.bol,
    this.isSam = false,
    this.isTali = false,
    this.isKhali = false,
  });

  final int number;
  final String bol;
  final bool isSam;
  final bool isTali;
  final bool isKhali;
}

class TalaCycle {
  const TalaCycle({
    required this.id,
    required this.name,
    required this.beatsCount,
    required this.division,
    required this.defaultBpm,
    required this.usage,
    required this.description,
    required this.beats,
  });

  final String id;
  final String name;
  final int beatsCount;
  final String division;
  final int defaultBpm;
  final String usage;
  final String description;
  final List<TalaBeat> beats;
}

class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.regionTag,
    this.state = 'All India',
    this.topic = 'Songs',
    this.difficulty = 'Easy',
  });

  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String regionTag;
  final String state;
  final String topic; // Songs | Dances | Instruments
  final String difficulty; // Easy | Medium | Hard
}

class UserPlaylist {
  const UserPlaylist({
    required this.id,
    required this.name,
    required this.description,
    required this.trackIds,
  });

  final String id;
  final String name;
  final String description;
  final List<String> trackIds;

  UserPlaylist copyWith({
    String? name,
    String? description,
    List<String>? trackIds,
  }) {
    return UserPlaylist(
      id: id,
      name: name ?? this.name,
      description: description ?? this.description,
      trackIds: trackIds ?? this.trackIds,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'trackIds': trackIds,
      };

  factory UserPlaylist.fromJson(Map<String, dynamic> json) => UserPlaylist(
        id: json['id'] as String,
        name: json['name'] as String,
        description: (json['description'] as String?) ?? '',
        trackIds: (json['trackIds'] as List<dynamic>? ?? const [])
            .map((e) => e.toString())
            .toList(),
      );
}

class HeritageNote {
  const HeritageNote({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAtIso,
  });

  final String id;
  final String title;
  final String body;
  final String createdAtIso;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'body': body,
        'createdAtIso': createdAtIso,
      };

  factory HeritageNote.fromJson(Map<String, dynamic> json) => HeritageNote(
        id: json['id'] as String,
        title: json['title'] as String,
        body: json['body'] as String,
        createdAtIso: (json['createdAtIso'] as String?) ?? '',
      );
}

class FolkCategory {
  const FolkCategory({
    required this.id,
    required this.label,
    required this.subtitle,
    required this.moodKey,
    required this.accentColor,
    required this.icon,
    required this.imagePath,
  });

  final String id;
  final String label;
  final String subtitle;
  final String moodKey;
  final Color accentColor;
  final IconData icon;
  final String imagePath;
}

class PopularState {
  const PopularState({
    required this.name,
    required this.region,
    required this.tagline,
    required this.signatureForms,
    required this.imagePath,
    required this.accentColor,
  });

  final String name;
  final String region;
  final String tagline;
  final String signatureForms;
  final String imagePath;
  final Color accentColor;
}

class FeaturedArtist {
  const FeaturedArtist({
    required this.id,
    required this.name,
    required this.role,
    required this.state,
    required this.traditionName,
    required this.bio,
    required this.signatureInstrument,
    required this.featuredTrackId,
    required this.imagePath,
    required this.accentColor,
    required this.icon,
  });

  final String id;
  final String name;
  final String role;
  final String state;
  final String traditionName;
  final String bio;
  final String signatureInstrument;
  final String featuredTrackId;
  final String imagePath;
  final Color accentColor;
  final IconData icon;
}

class PerformanceMoment {
  const PerformanceMoment({
    required this.id,
    required this.title,
    required this.location,
    required this.tag,
    required this.caption,
    required this.imagePath,
    required this.accentColor,
  });

  final String id;
  final String title;
  final String location;
  final String tag;
  final String caption;
  final String imagePath;
  final Color accentColor;
}

class TamilNaduFolkForm {
  const TamilNaduFolkForm({
    required this.id,
    required this.name,
    required this.tamilTitle,
    required this.category,
    required this.era,
    required this.originRegions,
    required this.description,
    required this.history,
    required this.instruments,
    required this.occasion,
    required this.imagePath,
    required this.trackIds,
    required this.accentColor,
    required this.icon,
  });

  final String id;
  final String name;
  final String tamilTitle;
  final String category; // Parai Isai | Villupattu | Gaana | Traditional Songs
  final String era;
  final String originRegions;
  final String description;
  final String history;
  final List<String> instruments;
  final String occasion;
  final String imagePath;
  final List<String> trackIds;
  final Color accentColor;
  final IconData icon;
}

class TamilNaduInstrumentShowcase {
  const TamilNaduInstrumentShowcase({
    required this.id,
    required this.name,
    required this.tamilName,
    required this.family,
    required this.regions,
    required this.materials,
    required this.description,
    required this.playingTechnique,
    required this.occasions,
    required this.imagePath,
    required this.trackId,
    required this.pitchProfile,
    required this.resonanceProfile,
    required this.tempoRole,
    required this.portability,
    required this.accentColor,
    required this.icon,
  });

  final String id;
  final String name;
  final String tamilName;
  final String family;
  final String regions;
  final String materials;
  final String description;
  final String playingTechnique;
  final String occasions;
  final String imagePath;
  final String trackId;
  final double pitchProfile;
  final double resonanceProfile;
  final double tempoRole;
  final double portability;
  final Color accentColor;
  final IconData icon;
}

class PunjabFolkForm {
  const PunjabFolkForm({
    required this.id,
    required this.name,
    required this.punjabiTitle,
    required this.category, // Bhangra | Giddha | Boliyan | Punjabi Folk Songs
    required this.era,
    required this.originRegions,
    required this.description,
    required this.history,
    required this.instruments,
    required this.occasion,
    required this.imagePath,
    required this.trackIds,
    required this.accentColor,
    required this.icon,
  });

  final String id;
  final String name;
  final String punjabiTitle;
  final String category;
  final String era;
  final String originRegions;
  final String description;
  final String history;
  final List<String> instruments;
  final String occasion;
  final String imagePath;
  final List<String> trackIds;
  final Color accentColor;
  final IconData icon;
}

class PunjabInstrumentShowcase {
  const PunjabInstrumentShowcase({
    required this.id,
    required this.name,
    required this.punjabiName,
    required this.family,
    required this.origin,
    required this.history,
    required this.usage,
    required this.materials,
    required this.playingTechnique,
    required this.imagePath,
    required this.trackId,
    required this.pitchProfile,
    required this.resonanceProfile,
    required this.tempoRole,
    required this.portability,
    required this.accentColor,
    required this.icon,
  });

  final String id;
  final String name;
  final String punjabiName;
  final String family;
  final String origin;
  final String history;
  final String usage;
  final String materials;
  final String playingTechnique;
  final String imagePath;
  final String trackId;
  final double pitchProfile;
  final double resonanceProfile;
  final double tempoRole;
  final double portability;
  final Color accentColor;
  final IconData icon;
}

class RajasthanFolkForm {
  const RajasthanFolkForm({
    required this.id,
    required this.name,
    required this.hindiTitle,
    required this.category, // Ghoomar | Kalbelia | Manganiyar
    required this.era,
    required this.originRegions,
    required this.description,
    required this.history,
    required this.attireAndCraft,
    required this.instruments,
    required this.occasion,
    required this.imagePath,
    required this.trackIds,
    required this.accentColor,
    required this.icon,
  });

  final String id;
  final String name;
  final String hindiTitle;
  final String category;
  final String era;
  final String originRegions;
  final String description;
  final String history;
  final String attireAndCraft;
  final List<String> instruments;
  final String occasion;
  final String imagePath;
  final List<String> trackIds;
  final Color accentColor;
  final IconData icon;
}

class RajasthanInstrumentShowcase {
  const RajasthanInstrumentShowcase({
    required this.id,
    required this.name,
    required this.hindiName,
    required this.family,
    required this.origin,
    required this.history,
    required this.usage,
    required this.materials,
    required this.playingTechnique,
    required this.imagePath,
    required this.trackId,
    required this.pitchProfile,
    required this.resonanceProfile,
    required this.tempoRole,
    required this.portability,
    required this.accentColor,
    required this.icon,
  });

  final String id;
  final String name;
  final String hindiName;
  final String family;
  final String origin;
  final String history;
  final String usage;
  final String materials;
  final String playingTechnique;
  final String imagePath;
  final String trackId;
  final double pitchProfile;
  final double resonanceProfile;
  final double tempoRole;
  final double portability;
  final Color accentColor;
  final IconData icon;
}

class KeralaShowcaseItem {
  const KeralaShowcaseItem({
    required this.id,
    required this.name,
    required this.malayalamTitle,
    required this.category, // Mappila Pattu | Traditional Folk | Chenda | Maddalam | Idakka
    required this.isInstrument,
    required this.era,
    required this.origin,
    required this.description,
    required this.history,
    required this.details,
    required this.materialsOrInstruments,
    required this.occasion,
    required this.imagePath,
    required this.trackId,
    required this.accentColor,
    required this.icon,
    this.pitchProfile,
    this.resonanceProfile,
    this.tempoRole,
    this.portability,
  });

  final String id;
  final String name;
  final String malayalamTitle;
  final String category;
  final bool isInstrument;
  final String era;
  final String origin;
  final String description;
  final String history;
  final String details;
  final String materialsOrInstruments;
  final String occasion;
  final String imagePath;
  final String trackId;
  final Color accentColor;
  final IconData icon;
  final double? pitchProfile;
  final double? resonanceProfile;
  final double? tempoRole;
  final double? portability;
}

class GujaratShowcaseItem {
  const GujaratShowcaseItem({
    required this.id,
    required this.name,
    required this.gujaratiTitle,
    required this.category, // Garba | Dandiya | Dhol | Pava | Manjira
    required this.isInstrument,
    required this.era,
    required this.origin,
    required this.description,
    required this.history,
    required this.details,
    required this.materialsOrInstruments,
    required this.occasion,
    required this.imagePath,
    required this.trackId,
    required this.accentColor,
    required this.icon,
    this.pitchProfile,
    this.resonanceProfile,
    this.tempoRole,
    this.portability,
  });

  final String id;
  final String name;
  final String gujaratiTitle;
  final String category;
  final bool isInstrument;
  final String era;
  final String origin;
  final String description;
  final String history;
  final String details;
  final String materialsOrInstruments;
  final String occasion;
  final String imagePath;
  final String trackId;
  final Color accentColor;
  final IconData icon;
  final double? pitchProfile;
  final double? resonanceProfile;
  final double? tempoRole;
  final double? portability;
}

class MaharashtraShowcaseItem {
  const MaharashtraShowcaseItem({
    required this.id,
    required this.name,
    required this.marathiTitle,
    required this.category, // Lavani | Powada | Dholki | Lezim | Tutari
    required this.isInstrument,
    required this.era,
    required this.origin,
    required this.description,
    required this.history,
    required this.details,
    required this.materialsOrInstruments,
    required this.occasion,
    required this.imagePath,
    required this.trackId,
    required this.accentColor,
    required this.icon,
    this.pitchProfile,
    this.resonanceProfile,
    this.tempoRole,
    this.portability,
  });

  final String id;
  final String name;
  final String marathiTitle;
  final String category;
  final bool isInstrument;
  final String era;
  final String origin;
  final String description;
  final String history;
  final String details;
  final String materialsOrInstruments;
  final String occasion;
  final String imagePath;
  final String trackId;
  final Color accentColor;
  final IconData icon;
  final double? pitchProfile;
  final double? resonanceProfile;
  final double? tempoRole;
  final double? portability;
}

/// Timeline entry displayed inside a regional state's heritage section.
class RegionalTimelineMilestone {
  const RegionalTimelineMilestone({
    required this.era,
    required this.title,
    required this.detail,
  });

  final String era;
  final String title;
  final String detail;
}

/// Unified showcase card model for a regional folk music form or instrument.
class RegionalHeritageItem {
  const RegionalHeritageItem({
    required this.id,
    required this.name,
    required this.nativeTitle,
    required this.category,
    required this.isInstrument,
    required this.era,
    required this.origin,
    required this.description,
    required this.history,
    required this.details,
    required this.materialsOrInstruments,
    required this.occasion,
    required this.imagePath,
    required this.trackId,
    required this.accentColor,
    required this.icon,
    this.pitchProfile,
    this.resonanceProfile,
    this.tempoRole,
    this.portability,
  });

  final String id;
  final String name;
  final String nativeTitle;
  final String category;
  final bool isInstrument;
  final String era;
  final String origin;
  final String description;
  final String history;
  final String details;
  final String materialsOrInstruments;
  final String occasion;
  final String imagePath;
  final String trackId;
  final Color accentColor;
  final IconData icon;
  final double? pitchProfile;
  final double? resonanceProfile;
  final double? tempoRole;
  final double? portability;
}

/// Full configuration powering a state's separate Folk Music and Instruments screens.
class RegionalStateConfig {
  const RegionalStateConfig({
    required this.id,
    required this.name,
    required this.nativeBadge,
    required this.region,
    required this.tagline,
    required this.signatureForms,
    required this.accentColor,
    required this.folkHeroImage,
    required this.instrumentsHeroImage,
    required this.folkSubtitle,
    required this.instrumentsSubtitle,
    required this.culturalSummary,
    required this.primaryEnsembleTrackId,
    required this.timeline,
    required this.folkForms,
    required this.instruments,
  });

  final String id;
  final String name;
  final String nativeBadge;
  final String region;
  final String tagline;
  final String signatureForms;
  final Color accentColor;
  final String folkHeroImage;
  final String instrumentsHeroImage;
  final String folkSubtitle;
  final String instrumentsSubtitle;
  final String culturalSummary;
  final String primaryEnsembleTrackId;
  final List<RegionalTimelineMilestone> timeline;
  final List<RegionalHeritageItem> folkForms;
  final List<RegionalHeritageItem> instruments;
}
