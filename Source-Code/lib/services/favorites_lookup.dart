import '../models/folk_models.dart';
import 'folk_catalog.dart';
import 'regional_heritage_data.dart';

/// Unified resolver returning every core and state-specific [FolkInstrument]
/// so favorites saved with `inst_<id>` always reappear after app restarts.
abstract final class FavoritesLookup {
  static List<FolkInstrument> get allInstruments {
    final seen = <String>{};
    final out = <FolkInstrument>[];

    void add(FolkInstrument inst) {
      if (seen.add(inst.id)) out.add(inst);
    }

    // 1. Core 10 catalog instruments
    for (final inst in FolkCatalog.instruments) {
      add(inst);
    }

    // 2. Seven additional regional states (21 instruments)
    for (final state in RegionalHeritageData.allStates) {
      for (final inst in state.instruments) {
        add(
          FolkInstrument(
            id: inst.id,
            name: inst.name,
            nativeName: inst.nativeTitle,
            family: inst.category,
            region: state.region,
            states: '${state.name} (${inst.origin})',
            origin: inst.origin,
            occasion: inst.occasion,
            materials: inst.materialsOrInstruments,
            description: inst.description,
            history: inst.history,
            playingTechnique: inst.details,
            culturalImportance:
                '${inst.occasion}. Anchored in the living heritage of ${state.name}.',
            imagePath: inst.imagePath,
            trackId: inst.trackId,
            traditionIds: const [],
            pitchProfile: inst.pitchProfile ?? 0.6,
            resonanceProfile: inst.resonanceProfile ?? 0.7,
            tempoRole: inst.tempoRole ?? 0.7,
            portability: inst.portability ?? 0.7,
            accentColor: inst.accentColor,
            icon: inst.icon,
          ),
        );
      }
    }

    // 3. Dedicated Tamil Nadu, Punjab, Rajasthan, Kerala, Gujarat, Maharashtra instruments
    for (final i in FolkCatalog.tamilNaduInstruments) {
      add(
        FolkInstrument(
          id: i.id,
          name: i.name,
          nativeName: i.tamilName,
          family: i.family,
          region: 'South',
          states: 'Tamil Nadu (${i.regions})',
          origin: i.regions,
          occasion: i.occasions,
          materials: i.materials,
          description: i.description,
          history: 'Traditional Tamil Nadu instrument celebrated across ${i.regions}.',
          playingTechnique: i.playingTechnique,
          culturalImportance: 'Essential to ${i.occasions} in Tamil Nadu.',
          imagePath: i.imagePath,
          trackId: i.trackId,
          traditionIds: const ['karagattam'],
          pitchProfile: i.pitchProfile,
          resonanceProfile: i.resonanceProfile,
          tempoRole: i.tempoRole,
          portability: i.portability,
          accentColor: i.accentColor,
          icon: i.icon,
        ),
      );
    }

    for (final i in FolkCatalog.punjabInstruments) {
      add(
        FolkInstrument(
          id: i.id,
          name: i.name,
          nativeName: i.punjabiName,
          family: i.family,
          region: 'North',
          states: 'Punjab (${i.origin})',
          origin: i.origin,
          occasion: i.usage,
          materials: i.materials,
          description: i.history,
          history: i.history,
          playingTechnique: i.playingTechnique,
          culturalImportance: '${i.usage}. Heart of Punjabi harvest celebrations.',
          imagePath: i.imagePath,
          trackId: i.trackId,
          traditionIds: const ['bhangra'],
          pitchProfile: i.pitchProfile,
          resonanceProfile: i.resonanceProfile,
          tempoRole: i.tempoRole,
          portability: i.portability,
          accentColor: i.accentColor,
          icon: i.icon,
        ),
      );
    }

    for (final i in FolkCatalog.rajasthanInstruments) {
      add(
        FolkInstrument(
          id: i.id,
          name: i.name,
          nativeName: i.hindiName,
          family: i.family,
          region: 'West',
          states: 'Rajasthan (${i.origin})',
          origin: i.origin,
          occasion: i.usage,
          materials: i.materials,
          description: i.history,
          history: i.history,
          playingTechnique: i.playingTechnique,
          culturalImportance: '${i.usage}. Iconic voice of Rajasthan’s desert heritage.',
          imagePath: i.imagePath,
          trackId: i.trackId,
          traditionIds: const ['manganiyar'],
          pitchProfile: i.pitchProfile,
          resonanceProfile: i.resonanceProfile,
          tempoRole: i.tempoRole,
          portability: i.portability,
          accentColor: i.accentColor,
          icon: i.icon,
        ),
      );
    }

    for (final i in FolkCatalog.keralaItems.where((e) => e.isInstrument)) {
      add(
        FolkInstrument(
          id: i.id,
          name: i.name,
          nativeName: i.malayalamTitle,
          family: i.category,
          region: 'South',
          states: 'Kerala (${i.origin})',
          origin: i.origin,
          occasion: i.occasion,
          materials: i.materialsOrInstruments,
          description: i.description,
          history: i.history,
          playingTechnique: i.details,
          culturalImportance: '${i.occasion}. Vital to Kerala’s living heritage.',
          imagePath: i.imagePath,
          trackId: i.trackId,
          traditionIds: const ['sopana'],
          pitchProfile: i.pitchProfile ?? 0.6,
          resonanceProfile: i.resonanceProfile ?? 0.7,
          tempoRole: i.tempoRole ?? 0.7,
          portability: i.portability ?? 0.7,
          accentColor: i.accentColor,
          icon: i.icon,
        ),
      );
    }

    for (final i in FolkCatalog.gujaratItems.where((e) => e.isInstrument)) {
      add(
        FolkInstrument(
          id: i.id,
          name: i.name,
          nativeName: i.gujaratiTitle,
          family: i.category,
          region: 'West',
          states: 'Gujarat (${i.origin})',
          origin: i.origin,
          occasion: i.occasion,
          materials: i.materialsOrInstruments,
          description: i.description,
          history: i.history,
          playingTechnique: i.details,
          culturalImportance: '${i.occasion}. Heart of Navratri & Garba nights.',
          imagePath: i.imagePath,
          trackId: i.trackId,
          traditionIds: const ['garba'],
          pitchProfile: i.pitchProfile ?? 0.6,
          resonanceProfile: i.resonanceProfile ?? 0.7,
          tempoRole: i.tempoRole ?? 0.7,
          portability: i.portability ?? 0.7,
          accentColor: i.accentColor,
          icon: i.icon,
        ),
      );
    }

    for (final i in FolkCatalog.maharashtraItems.where((e) => e.isInstrument)) {
      add(
        FolkInstrument(
          id: i.id,
          name: i.name,
          nativeName: i.marathiTitle,
          family: i.category,
          region: 'West',
          states: 'Maharashtra (${i.origin})',
          origin: i.origin,
          occasion: i.occasion,
          materials: i.materialsOrInstruments,
          description: i.description,
          history: i.history,
          playingTechnique: i.details,
          culturalImportance: '${i.occasion}. Emblem of Maharashtra folk pride.',
          imagePath: i.imagePath,
          trackId: i.trackId,
          traditionIds: const ['lavani'],
          pitchProfile: i.pitchProfile ?? 0.6,
          resonanceProfile: i.resonanceProfile ?? 0.7,
          tempoRole: i.tempoRole ?? 0.7,
          portability: i.portability ?? 0.7,
          accentColor: i.accentColor,
          icon: i.icon,
        ),
      );
    }

    return out;
  }
}
