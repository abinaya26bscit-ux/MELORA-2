import 'package:material_ui/material_ui.dart';

import '../models/folk_models.dart';
import '../providers/melora_controller.dart';
import '../services/folk_catalog.dart';
import '../services/regional_heritage_data.dart';
import '../theme/app_colors.dart';
import '../widgets/folk_photo.dart';
import '../widgets/gold_divider.dart';
import '../widgets/now_playing_sheet.dart';
import '../widgets/waveform_bars.dart';
import 'gujarat_screen.dart';
import 'instrument_detail_screen.dart';
import 'kerala_screen.dart';
import 'maharashtra_screen.dart';
import 'punjab_instruments_screen.dart';
import 'punjab_screen.dart';
import 'rajasthan_instruments_screen.dart';
import 'rajasthan_screen.dart';
import 'regional_folk_screen.dart';
import 'regional_instruments_screen.dart';
import 'tamil_nadu_instruments_screen.dart';
import 'tamil_nadu_screen.dart';
import 'tradition_detail_screen.dart';

/// Unified State Cultural Hub opened from Explore state cards, presenting
/// each state's Folk Music, Dances, Instruments, Photos, and Cultural Information
/// in five clean tabs, with deep-links to dedicated state screens.
class StateCultureScreen extends StatelessWidget {
  const StateCultureScreen({
    super.key,
    required this.state,
  });

  final PopularState state;

  void _openDedicatedFolk(BuildContext context) {
    final name = state.name;
    Widget? target;
    if (name == 'Tamil Nadu') {
      target = const TamilNaduScreen();
    } else if (name == 'Punjab') {
      target = const PunjabScreen();
    } else if (name == 'Rajasthan') {
      target = const RajasthanScreen();
    } else if (name == 'Kerala') {
      target = const KeralaScreen();
    } else if (name == 'Gujarat') {
      target = const GujaratScreen();
    } else if (name == 'Maharashtra') {
      target = const MaharashtraScreen();
    } else {
      final reg = RegionalHeritageData.byName(name);
      if (reg != null) target = RegionalFolkScreen(state: reg);
    }
    if (target != null) {
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => target!));
    }
  }

  void _openDedicatedInstruments(BuildContext context) {
    final name = state.name;
    Widget? target;
    if (name == 'Tamil Nadu') {
      target = const TamilNaduInstrumentsScreen();
    } else if (name == 'Punjab') {
      target = const PunjabInstrumentsScreen();
    } else if (name == 'Rajasthan') {
      target = const RajasthanInstrumentsScreen();
    } else if (name == 'Kerala') {
      target = const KeralaScreen();
    } else if (name == 'Gujarat') {
      target = const GujaratScreen();
    } else if (name == 'Maharashtra') {
      target = const MaharashtraScreen();
    } else {
      final reg = RegionalHeritageData.byName(name);
      if (reg != null) target = RegionalInstrumentsScreen(state: reg);
    }
    if (target != null) {
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => target!));
    }
  }

  List<FolkTrack> _tracksForState() {
    final target = state.name.toLowerCase();
    return FolkCatalog.tracks
        .where((t) => t.state.toLowerCase().contains(target) || target.contains(t.state.toLowerCase()))
        .toList();
  }

  List<FolkTradition> _traditionsForState() {
    final target = state.name.toLowerCase();
    return FolkCatalog.traditions
        .where((t) => t.state.toLowerCase().contains(target) || target.contains(t.state.toLowerCase()))
        .toList();
  }

  List<FolkFestival> _festivalsForState() {
    final target = state.name.toLowerCase();
    return FolkCatalog.festivals
        .where((f) => f.state.toLowerCase().contains(target) || target.contains(f.state.toLowerCase()))
        .toList();
  }

  List<FolkInstrument> _instrumentsForState(RegionalStateConfig? regional) {
    final items = <FolkInstrument>[];
    if (regional != null) {
      for (final inst in regional.instruments) {
        items.add(
          FolkInstrument(
            id: inst.id,
            name: inst.name,
            nativeName: inst.nativeTitle,
            family: inst.category,
            region: regional.region,
            states: '${regional.name} (${inst.origin})',
            origin: inst.origin,
            occasion: inst.occasion,
            materials: inst.materialsOrInstruments,
            description: inst.description,
            history: inst.history,
            playingTechnique: inst.details,
            culturalImportance:
                '${inst.occasion}. Anchored in the living heritage of ${regional.name}.',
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
      return items;
    }

    final target = state.name.toLowerCase();
    if (state.name == 'Tamil Nadu') {
      for (final i in FolkCatalog.tamilNaduInstruments) {
        items.add(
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
    } else if (state.name == 'Punjab') {
      for (final i in FolkCatalog.punjabInstruments) {
        items.add(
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
    } else if (state.name == 'Rajasthan') {
      for (final i in FolkCatalog.rajasthanInstruments) {
        items.add(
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
    } else if (state.name == 'Kerala') {
      for (final i in FolkCatalog.keralaItems.where((e) => e.isInstrument)) {
        items.add(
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
    } else if (state.name == 'Gujarat') {
      for (final i in FolkCatalog.gujaratItems.where((e) => e.isInstrument)) {
        items.add(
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
    } else if (state.name == 'Maharashtra') {
      for (final i in FolkCatalog.maharashtraItems.where((e) => e.isInstrument)) {
        items.add(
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
    }

    if (items.isEmpty) {
      return FolkCatalog.instruments
          .where((i) => i.states.toLowerCase().contains(target))
          .toList();
    }
    return items;
  }

  List<_DanceInfo> _dancesForState(
    RegionalStateConfig? regional,
    List<FolkTradition> traditions,
  ) {
    final dances = <_DanceInfo>[];
    if (regional != null) {
      for (final f in regional.folkForms) {
        dances.add(
          _DanceInfo(
            title: f.name,
            subtitle: f.nativeTitle,
            description: f.description,
            occasion: f.occasion,
            imagePath: f.imagePath,
            accentColor: f.accentColor,
          ),
        );
      }
      return dances;
    }

    if (state.name == 'Tamil Nadu') {
      for (final f in FolkCatalog.tamilNaduForms) {
        dances.add(
          _DanceInfo(
            title: f.name,
            subtitle: f.tamilTitle,
            description: f.description,
            occasion: f.occasion,
            imagePath: f.imagePath,
            accentColor: f.accentColor,
          ),
        );
      }
    } else if (state.name == 'Punjab') {
      for (final f in FolkCatalog.punjabForms) {
        dances.add(
          _DanceInfo(
            title: f.name,
            subtitle: f.punjabiTitle,
            description: f.description,
            occasion: f.occasion,
            imagePath: f.imagePath,
            accentColor: f.accentColor,
          ),
        );
      }
    } else if (state.name == 'Rajasthan') {
      for (final f in FolkCatalog.rajasthanForms) {
        dances.add(
          _DanceInfo(
            title: f.name,
            subtitle: f.hindiTitle,
            description: f.description,
            occasion: f.occasion,
            imagePath: f.imagePath,
            accentColor: f.accentColor,
          ),
        );
      }
    } else if (state.name == 'Kerala') {
      for (final f in FolkCatalog.keralaItems.where((e) => !e.isInstrument)) {
        dances.add(
          _DanceInfo(
            title: f.name,
            subtitle: f.malayalamTitle,
            description: f.description,
            occasion: f.occasion,
            imagePath: f.imagePath,
            accentColor: f.accentColor,
          ),
        );
      }
    } else if (state.name == 'Gujarat') {
      for (final f in FolkCatalog.gujaratItems.where((e) => !e.isInstrument)) {
        dances.add(
          _DanceInfo(
            title: f.name,
            subtitle: f.gujaratiTitle,
            description: f.description,
            occasion: f.occasion,
            imagePath: f.imagePath,
            accentColor: f.accentColor,
          ),
        );
      }
    } else if (state.name == 'Maharashtra') {
      for (final f in FolkCatalog.maharashtraItems.where((e) => !e.isInstrument)) {
        dances.add(
          _DanceInfo(
            title: f.name,
            subtitle: f.marathiTitle,
            description: f.description,
            occasion: f.occasion,
            imagePath: f.imagePath,
            accentColor: f.accentColor,
          ),
        );
      }
    }

    if (dances.isEmpty) {
      for (final t in traditions) {
        dances.add(
          _DanceInfo(
            title: t.name,
            subtitle: t.category,
            description: t.description,
            occasion: t.occasion,
            imagePath: state.imagePath,
            accentColor: t.accentColor,
          ),
        );
      }
    }
    return dances;
  }

  List<_PhotoEntry> _photosForState(
    List<_DanceInfo> dances,
    List<FolkInstrument> instruments,
  ) {
    final seen = <String>{};
    final out = <_PhotoEntry>[];
    void add(String path, String caption) {
      if (path.isEmpty || seen.contains(path)) return;
      seen.add(path);
      out.add(_PhotoEntry(path: path, caption: caption));
    }

    add(state.imagePath, '${state.name} Heritage');
    for (final d in dances) {
      add(d.imagePath, d.title);
    }
    for (final i in instruments) {
      if (i.imagePath != null) add(i.imagePath!, i.name);
    }
    return out;
  }

  void _openPhotoDialog(BuildContext context, _PhotoEntry entry) {
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.92),
      builder: (dialogCtx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(12),
        child: Stack(
          children: [
            Center(
              child: InteractiveViewer(
                minScale: 0.8,
                maxScale: 3.5,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: FolkPhoto(
                    assetPath: entry.path,
                    fallbackColor: state.accentColor,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: IconButton.filled(
                onPressed: () => Navigator.of(dialogCtx).pop(),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.black.withValues(alpha: 0.65),
                  foregroundColor: AppColors.cream,
                ),
                icon: const Icon(Icons.close_rounded),
                tooltip: 'Close photo',
              ),
            ),
            Positioned(
              bottom: 14,
              left: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.62),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  '${entry.caption} • ${state.name}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.cream,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = MeloraScope.of(context);
    final regional = RegionalHeritageData.byName(state.name);
    final tracks = _tracksForState();
    final traditions = _traditionsForState();
    final festivals = _festivalsForState();
    final instruments = _instrumentsForState(regional);
    final dances = _dancesForState(regional, traditions);
    final photos = _photosForState(dances, instruments);

    return DefaultTabController(
      length: 5,
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, _) => [
            SliverAppBar(
              expandedHeight: 248,
              pinned: true,
              backgroundColor: AppColors.purpleDeep,
              foregroundColor: AppColors.cream,
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    FolkPhoto(
                      assetPath: state.imagePath,
                      fallbackColor: state.accentColor,
                    ),
                    Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0x551B082B),
                            Color(0x881B082B),
                            Color(0xF01B082B),
                          ],
                          stops: [0.0, 0.45, 1.0],
                        ),
                      ),
                    ),
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 46, 20, 56),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.goldBright,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Text(
                                '${state.region.toUpperCase()} INDIA  •  ${regional?.nativeBadge ?? 'LIVING HERITAGE'}',
                                style: const TextStyle(
                                  color: AppColors.purpleDeep,
                                  fontSize: 9.8,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.9,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              state.name,
                              style: const TextStyle(
                                fontFamily: 'serif',
                                fontSize: 30,
                                fontWeight: FontWeight.w700,
                                color: AppColors.cream,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              state.signatureForms,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: AppColors.goldSoft.withValues(alpha: 0.94),
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              bottom: const TabBar(
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                indicatorColor: AppColors.goldBright,
                indicatorWeight: 3,
                labelColor: AppColors.goldBright,
                unselectedLabelColor: AppColors.cream,
                tabs: [
                  Tab(text: 'Folk Music'),
                  Tab(text: 'Dances'),
                  Tab(text: 'Instruments'),
                  Tab(text: 'Photos'),
                  Tab(text: 'Culture'),
                ],
              ),
            ),
          ],
          body: TabBarView(
            children: [
              // 1. FOLK MUSIC TAB
              ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                children: [
                  ElevatedButton.icon(
                    onPressed: () => _openDedicatedFolk(context),
                    icon: const Icon(Icons.open_in_new_rounded, size: 18),
                    label: Text('Open Full ${state.name} Folk Music Page'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.purpleRoyal,
                      foregroundColor: AppColors.goldBright,
                    ),
                  ),
                  const SizedBox(height: 14),
                  if (tracks.isEmpty)
                    const Text('No audio samples available for this state yet.')
                  else
                    for (final track in tracks) ...[
                      _StateTrackCard(
                        track: track,
                        queue: tracks,
                        controller: controller,
                      ),
                      const SizedBox(height: 10),
                    ],
                ],
              ),

              // 2. DANCES TAB
              ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                itemCount: dances.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (context, idx) {
                  final d = dances[idx];
                  return Card(
                    clipBehavior: Clip.antiAlias,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 168,
                          width: double.infinity,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              FolkPhoto(assetPath: d.imagePath, fallbackColor: d.accentColor),
                              Container(
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [Color(0x18000000), Color(0xBB1B082B)],
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 10,
                                left: 14,
                                right: 14,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      d.subtitle,
                                      style: const TextStyle(
                                        color: AppColors.goldBright,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      d.title,
                                      style: const TextStyle(
                                        color: AppColors.cream,
                                        fontFamily: 'serif',
                                        fontSize: 20,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                d.description,
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.44),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Occasion: ${d.occasion}',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppColors.gold,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              // 3. INSTRUMENTS TAB
              ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                children: [
                  OutlinedButton.icon(
                    onPressed: () => _openDedicatedInstruments(context),
                    icon: const Icon(Icons.music_note_rounded, size: 18),
                    label: Text('Open Full ${state.name} Instruments Gallery'),
                  ),
                  const SizedBox(height: 14),
                  for (final inst in instruments) ...[
                    Card(
                      clipBehavior: Clip.antiAlias,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                      child: InkWell(
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => InstrumentDetailScreen(
                              instrument: inst,
                              queue: tracks,
                            ),
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(14),
                                child: SizedBox(
                                  width: 72,
                                  height: 72,
                                  child: FolkPhoto(
                                    assetPath: inst.imagePath ?? state.imagePath,
                                    fallbackColor: inst.accentColor,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      inst.name,
                                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                            fontWeight: FontWeight.w700,
                                          ),
                                    ),
                                    if (inst.nativeName != null)
                                      Text(
                                        inst.nativeName!,
                                        style: const TextStyle(
                                          color: AppColors.gold,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    const SizedBox(height: 3),
                                    Text(
                                      inst.family,
                                      style: Theme.of(context).textTheme.bodySmall,
                                    ),
                                    Text(
                                      inst.materials,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(context).textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: () => controller.toggleFavorite('inst_${inst.id}'),
                                icon: Icon(
                                  controller.isFavorite('inst_${inst.id}')
                                      ? Icons.favorite_rounded
                                      : Icons.favorite_border_rounded,
                                  color: controller.isFavorite('inst_${inst.id}')
                                      ? const Color(0xFFD93855)
                                      : AppColors.gold,
                                ),
                                tooltip: controller.isFavorite('inst_${inst.id}')
                                    ? 'Remove instrument from favorites'
                                    : 'Save instrument to favorites',
                                visualDensity: VisualDensity.compact,
                              ),
                              const Icon(Icons.chevron_right_rounded, color: AppColors.gold),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ],
              ),

              // 4. PHOTOS TAB
              GridView.builder(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.05,
                ),
                itemCount: photos.length,
                itemBuilder: (context, idx) {
                  final entry = photos[idx];
                  return GestureDetector(
                    onTap: () => _openPhotoDialog(context, entry),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          FolkPhoto(assetPath: entry.path, fallbackColor: state.accentColor),
                          Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [Color(0x00000000), Color(0xC01B082B)],
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 8,
                            left: 10,
                            right: 10,
                            child: Text(
                              entry.caption,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: AppColors.cream,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              // 5. CULTURE TAB
              ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'About ${state.name}',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            regional?.culturalSummary ??
                                '${state.tagline}. Explore ${state.name}’s signature folk forms — ${state.signatureForms} — spanning songs, dances, handmade instruments, and seasonal community festivals.',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.5),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Region: ${state.region} India  •  Signature Forms: ${state.signatureForms}',
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.gold,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (regional != null && regional.timeline.isNotEmpty) ...[
                    const GoldDivider(),
                    Text(
                      'Heritage Timeline',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 10),
                    for (final m in regional.timeline)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 9,
                              height: 9,
                              margin: const EdgeInsets.only(top: 5),
                              decoration: const BoxDecoration(
                                color: AppColors.goldBright,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${m.era} — ${m.title}',
                                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    m.detail,
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.4),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                  if (traditions.isNotEmpty) ...[
                    const GoldDivider(),
                    Text(
                      'Featured Traditions',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 8),
                    for (final t in traditions)
                      Card(
                        child: ListTile(
                          leading: Icon(t.icon, color: AppColors.gold),
                          title: Text(t.name),
                          subtitle: Text(t.subtitle, maxLines: 1, overflow: TextOverflow.ellipsis),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => TraditionDetailScreen(tradition: t),
                            ),
                          ),
                        ),
                      ),
                  ],
                  if (festivals.isNotEmpty) ...[
                    const GoldDivider(),
                    Text(
                      'Key Festivals',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 8),
                    for (final f in festivals)
                      Card(
                        child: ListTile(
                          leading: Icon(f.icon, color: AppColors.gold),
                          title: Text(f.name),
                          subtitle: Text('${f.month} • ${f.theme}'),
                        ),
                      ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StateTrackCard extends StatelessWidget {
  const _StateTrackCard({
    required this.track,
    required this.queue,
    required this.controller,
  });

  final FolkTrack track;
  final List<FolkTrack> queue;
  final MeloraController controller;

  @override
  Widget build(BuildContext context) {
    final isCurrent = controller.currentTrack?.id == track.id;
    final isPlaying = isCurrent && controller.isPlaying;
    final isPaused = isCurrent && controller.isPaused;
    final progress = isCurrent ? controller.playbackProgress : 0.0;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: isCurrent ? AppColors.goldBright : AppColors.gold.withValues(alpha: 0.25),
          width: isCurrent ? 1.5 : 1.0,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                IconButton.filled(
                  onPressed: () {
                    if (isCurrent) {
                      controller.togglePlayPause();
                    } else {
                      controller.playTrack(track, queue: queue);
                    }
                  },
                  tooltip: isPlaying
                      ? 'Pause'
                      : isPaused
                          ? 'Resume'
                          : 'Play',
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.purpleRoyal,
                    foregroundColor: AppColors.goldBright,
                  ),
                  icon: Icon(isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded),
                ),
                if (isCurrent)
                  IconButton(
                    onPressed: controller.isStopped ? null : controller.stopPlayback,
                    tooltip: 'Stop',
                    icon: const Icon(Icons.stop_circle_outlined),
                    visualDensity: VisualDensity.compact,
                  ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        track.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      Text(
                        '${track.state} • ${isCurrent ? controller.playbackStatusLabel : '${track.formattedDuration} • ${track.traditionName}'}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                SizedBox(
                  width: 28,
                  child: WaveformBars(
                    isPlaying: isPlaying,
                    progress: progress,
                    activeColor: track.accentColor,
                    inactiveColor: track.accentColor.withValues(alpha: 0.25),
                    barCount: 5,
                    height: 20,
                  ),
                ),
                IconButton(
                  onPressed: () => controller.toggleFavorite(track.id),
                  icon: Icon(
                    controller.isFavorite(track.id)
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    color: controller.isFavorite(track.id)
                        ? const Color(0xFFD93855)
                        : AppColors.purpleRoyal.withValues(alpha: 0.72),
                    size: 20,
                  ),
                  tooltip: controller.isFavorite(track.id)
                      ? 'Remove song from favorites'
                      : 'Save song to favorites',
                  visualDensity: VisualDensity.compact,
                ),
                IconButton(
                  onPressed: () {
                    if (!isCurrent) controller.playTrack(track, queue: queue);
                    showNowPlayingSheet(context);
                  },
                  icon: const Icon(Icons.open_in_full_rounded, size: 18),
                  tooltip: 'Open player',
                ),
              ],
            ),
            if (isCurrent)
              Slider(
                value: progress,
                onChanged: controller.seekToFraction,
                activeColor: AppColors.purpleRoyal,
                inactiveColor: AppColors.gold.withValues(alpha: 0.35),
              ),
          ],
        ),
      ),
    );
  }
}

class _DanceInfo {
  const _DanceInfo({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.occasion,
    required this.imagePath,
    required this.accentColor,
  });

  final String title;
  final String subtitle;
  final String description;
  final String occasion;
  final String imagePath;
  final Color accentColor;
}

class _PhotoEntry {
  const _PhotoEntry({required this.path, required this.caption});

  final String path;
  final String caption;
}
