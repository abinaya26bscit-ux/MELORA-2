import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/folk_models.dart';
import '../providers/melora_controller.dart';
import '../screens/gujarat_screen.dart';
import '../screens/instrument_detail_screen.dart';
import '../screens/kerala_screen.dart';
import '../screens/maharashtra_screen.dart';
import '../screens/punjab_instruments_screen.dart';
import '../screens/rajasthan_instruments_screen.dart';
import '../screens/regional_instruments_screen.dart';
import '../screens/tamil_nadu_instruments_screen.dart';
import '../services/folk_catalog.dart';
import '../services/regional_heritage_data.dart';
import '../theme/app_colors.dart';
import '../widgets/folk_art_disc.dart';
import '../widgets/folk_cards.dart';
import '../widgets/folk_photo.dart';

/// Dedicated Instruments browser tab featuring search, family & region filters.
class InstrumentsScreen extends StatefulWidget {
  const InstrumentsScreen({super.key});

  @override
  State<InstrumentsScreen> createState() => _InstrumentsScreenState();
}

class _InstrumentsScreenState extends State<InstrumentsScreen> {
  static const List<String> _families = ['All', 'String', 'Percussion', 'Wind'];

  final TextEditingController _searchController = TextEditingController();
  String _selectedRegion = 'All';
  String _selectedFamily = 'All';
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool _matchesFamily(FolkInstrument inst) {
    if (_selectedFamily == 'All') return true;
    final fam = inst.family.toLowerCase();
    return switch (_selectedFamily) {
      'String' => fam.contains('string'),
      'Wind' => fam.contains('wind') || fam.contains('aerophone'),
      'Percussion' =>
        fam.contains('drum') || fam.contains('percussion') || fam.contains('membranophone'),
      _ => true,
    };
  }

  bool _matchesQuery(FolkInstrument inst) {
    final trimmed = _query.trim().toLowerCase();
    if (trimmed.isEmpty) return true;
    final haystack =
        '${inst.name} ${inst.family} ${inst.region} ${inst.states} ${inst.materials} ${inst.description}'
            .toLowerCase();
    return haystack.contains(trimmed);
  }

  @override
  Widget build(BuildContext context) {
    final filtered = FolkCatalog.instruments.where((inst) {
      final regionOk = _selectedRegion == 'All' || inst.region == _selectedRegion;
      return regionOk && _matchesFamily(inst) && _matchesQuery(inst);
    }).toList();

    final spotlights = FolkCatalog.instruments.take(5).toList();

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    MeloraScope.of(context).strings.instrumentsTitle,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'Discover ${FolkCatalog.instruments.length} traditional string, wind & percussion icons',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _searchController,
                    onChanged: (value) => setState(() => _query = value),
                    decoration: InputDecoration(
                      hintText: 'Search Ektara, Kamaicha, Chenda, Bamboo...',
                      prefixIcon: const Icon(Icons.search_rounded, color: AppColors.gold),
                      suffixIcon: _query.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _query = '');
                              },
                              icon: const Icon(Icons.close_rounded, size: 19),
                              tooltip: 'Clear search',
                            )
                          : null,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Dedicated Tamil Nadu Instruments Banner
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
            sliver: SliverToBoxAdapter(
              child: GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const TamilNaduInstrumentsScreen(),
                  ),
                ),
                child: Container(
                  height: 118,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: AppColors.goldBright, width: 1.3),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      const FolkPhoto(
                        assetPath: 'assets/images/tn_inst_thavil.jpg',
                        fallbackColor: AppColors.purpleRoyal,
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Color(0xF0240C38),
                              Color(0xCC3B165A),
                              Color(0x55240C38),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: AppColors.goldBright,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Text(
                                      'தமிழ்நாடு • 5 LIVE INSTRUMENTS',
                                      style: TextStyle(
                                        color: AppColors.purpleDeep,
                                        fontSize: 9,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 0.9,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 7),
                                  const Text(
                                    'Tamil Nadu Instruments',
                                    style: TextStyle(
                                      fontFamily: 'serif',
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.cream,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Parai • Thavil • Nadaswaram • Urumi • Thappu',
                                    style: TextStyle(
                                      color: AppColors.goldSoft.withValues(alpha: 0.92),
                                      fontSize: 10.8,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                color: AppColors.goldBright.withValues(alpha: 0.22),
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.goldBright),
                              ),
                              child: const Icon(Icons.arrow_forward_rounded, color: AppColors.goldBright, size: 19),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Dedicated Punjab Instruments Banner
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            sliver: SliverToBoxAdapter(
              child: GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const PunjabInstrumentsScreen(),
                  ),
                ),
                child: Container(
                  height: 112,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.85), width: 1.2),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      const FolkPhoto(
                        assetPath: 'assets/images/pb_inst_dhol.jpg',
                        fallbackColor: AppColors.marigold,
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Color(0xF0240C38),
                              Color(0xC84D2315),
                              Color(0x44240C38),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: AppColors.goldBright,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Text(
                                      'ਪੰਜਾਬੀ ਸਾਜ਼ • 5 LIVE INSTRUMENTS',
                                      style: TextStyle(
                                        color: AppColors.purpleDeep,
                                        fontSize: 9,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 0.9,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  const Text(
                                    'Punjab Instruments',
                                    style: TextStyle(
                                      fontFamily: 'serif',
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.cream,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Dhol • Tumbi • Algoza • Chimta • Dhad',
                                    style: TextStyle(
                                      color: AppColors.goldSoft.withValues(alpha: 0.92),
                                      fontSize: 10.8,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                color: AppColors.goldBright.withValues(alpha: 0.22),
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.goldBright),
                              ),
                              child: const Icon(Icons.arrow_forward_rounded, color: AppColors.goldBright, size: 19),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Dedicated Rajasthan Instruments Banner
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            sliver: SliverToBoxAdapter(
              child: GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const RajasthanInstrumentsScreen(),
                  ),
                ),
                child: Container(
                  height: 112,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.85), width: 1.2),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      const FolkPhoto(
                        assetPath: 'assets/images/rj_inst_kamaicha.jpg',
                        fallbackColor: AppColors.rosePlum,
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Color(0xF0240C38),
                              Color(0xC8511E39),
                              Color(0x44240C38),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: AppColors.goldBright,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Text(
                                      'राजस्थान • 4 LIVE INSTRUMENTS',
                                      style: TextStyle(
                                        color: AppColors.purpleDeep,
                                        fontSize: 9,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 0.9,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  const Text(
                                    'Rajasthan Instruments',
                                    style: TextStyle(
                                      fontFamily: 'serif',
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.cream,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Khartal • Kamaicha • Ravanhatta • Morchang',
                                    style: TextStyle(
                                      color: AppColors.goldSoft.withValues(alpha: 0.92),
                                      fontSize: 10.6,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                color: AppColors.goldBright.withValues(alpha: 0.22),
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.goldBright),
                              ),
                              child: const Icon(Icons.arrow_forward_rounded, color: AppColors.goldBright, size: 19),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Dedicated Kerala Percussion & Music Banner
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            sliver: SliverToBoxAdapter(
              child: GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const KeralaScreen()),
                ),
                child: Container(
                  height: 112,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.85), width: 1.2),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      const FolkPhoto(
                        assetPath: 'assets/images/kl_idakka.jpg',
                        fallbackColor: AppColors.purpleRoyal,
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Color(0xF0240C38),
                              Color(0xC82E2252),
                              Color(0x44240C38),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: AppColors.goldBright,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Text(
                                      'കേരളം • LIVE DRUMS & FOLK',
                                      style: TextStyle(
                                        color: AppColors.purpleDeep,
                                        fontSize: 9,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 0.9,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  const Text(
                                    'Kerala Music & Drums',
                                    style: TextStyle(
                                      fontFamily: 'serif',
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.cream,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Chenda • Maddalam • Idakka • Mappila Pattu',
                                    style: TextStyle(
                                      color: AppColors.goldSoft.withValues(alpha: 0.92),
                                      fontSize: 10.6,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                color: AppColors.goldBright.withValues(alpha: 0.22),
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.goldBright),
                              ),
                              child: const Icon(Icons.arrow_forward_rounded, color: AppColors.goldBright, size: 19),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Dedicated Gujarat Instruments & Raas Banner
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            sliver: SliverToBoxAdapter(
              child: GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const GujaratScreen()),
                ),
                child: Container(
                  height: 112,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.85), width: 1.2),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      const FolkPhoto(
                        assetPath: 'assets/images/gj_garba.jpg',
                        fallbackColor: AppColors.purpleRoyal,
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Color(0xF0240C38),
                              Color(0xC84D1B5E),
                              Color(0x44240C38),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: AppColors.goldBright,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Text(
                                      'ગુજરાત • LIVE FOLK & RAAS',
                                      style: TextStyle(
                                        color: AppColors.purpleDeep,
                                        fontSize: 9,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 0.9,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  const Text(
                                    'Gujarat Folk & Raas',
                                    style: TextStyle(
                                      fontFamily: 'serif',
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.cream,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Garba • Dandiya • Dhol • Pava • Manjira',
                                    style: TextStyle(
                                      color: AppColors.goldSoft.withValues(alpha: 0.92),
                                      fontSize: 10.6,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                color: AppColors.goldBright.withValues(alpha: 0.22),
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.goldBright),
                              ),
                              child: const Icon(Icons.arrow_forward_rounded, color: AppColors.goldBright, size: 19),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Dedicated Maharashtra Instruments & Heritage Banner
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            sliver: SliverToBoxAdapter(
              child: GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const MaharashtraScreen()),
                ),
                child: Container(
                  height: 112,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.85), width: 1.2),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      const FolkPhoto(
                        assetPath: 'assets/images/mh_lavani.jpg',
                        fallbackColor: AppColors.rosePlum,
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              Color(0xF0240C38),
                              Color(0xC8541D35),
                              Color(0x44240C38),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: AppColors.goldBright,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Text(
                                      'महाराष्ट्र • LIVE FOLK & HORNS',
                                      style: TextStyle(
                                        color: AppColors.purpleDeep,
                                        fontSize: 9,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 0.9,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  const Text(
                                    'Maharashtra Heritage',
                                    style: TextStyle(
                                      fontFamily: 'serif',
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.cream,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Lavani • Powada • Dholki • Lezim • Tutari',
                                    style: TextStyle(
                                      color: AppColors.goldSoft.withValues(alpha: 0.92),
                                      fontSize: 10.6,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                color: AppColors.goldBright.withValues(alpha: 0.22),
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.goldBright),
                              ),
                              child: const Icon(Icons.arrow_forward_rounded, color: AppColors.goldBright, size: 19),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // 7 Additional State Instrument Galleries
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
            sliver: SliverToBoxAdapter(
              child: Text(
                'More State Instrument Galleries',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 132,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: RegionalHeritageData.allStates.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final reg = RegionalHeritageData.allStates[index];
                  return GestureDetector(
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => RegionalInstrumentsScreen(state: reg),
                      ),
                    ),
                    child: Container(
                      width: 178,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.85)),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          FolkPhoto(
                            assetPath: reg.instrumentsHeroImage,
                            fallbackColor: reg.accentColor,
                          ),
                          Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [Color(0x28000000), Color(0xD81B082B)],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  reg.nativeBadge,
                                  style: const TextStyle(
                                    color: AppColors.goldBright,
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                Text(
                                  reg.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: AppColors.cream,
                                    fontFamily: 'serif',
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  reg.instruments.map((i) => i.name).join(' • '),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: AppColors.cream.withValues(alpha: 0.84),
                                    fontSize: 10.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // Spotlight medallion strip
          SliverPadding(
            padding: const EdgeInsets.only(top: 16, bottom: 6),
            sliver: SliverToBoxAdapter(
              child: SizedBox(
                height: 118,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: spotlights.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 14),
                  itemBuilder: (context, index) {
                    final inst = spotlights[index];
                    return GestureDetector(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => InstrumentDetailScreen(instrument: inst),
                        ),
                      ),
                      child: SizedBox(
                        width: 82,
                        child: Column(
                          children: [
                            FolkArtDisc(
                              icon: inst.icon,
                              primaryColor: inst.accentColor,
                              size: 66,
                              petals: 12,
                            ),
                            const SizedBox(height: 7),
                            Text(
                              inst.name,
                              style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 11.5),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                            ),
                            Text(
                              inst.region,
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 10.5),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),

          // Family filter pills
          SliverToBoxAdapter(
            child: SizedBox(
              height: 42,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _families.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final fam = _families[index];
                  return ChoiceChip(
                    label: Text(fam),
                    selected: _selectedFamily == fam,
                    showCheckmark: false,
                    onSelected: (_) => setState(() => _selectedFamily = fam),
                  );
                },
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 8)),

          // Region filter pills
          SliverToBoxAdapter(
            child: SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: AppConstants.regions.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final region = AppConstants.regions[index];
                  return FilterChip(
                    label: Text(region),
                    selected: _selectedRegion == region,
                    showCheckmark: false,
                    onSelected: (_) => setState(() => _selectedRegion = region),
                  );
                },
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 12)),

          if (filtered.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.music_off_rounded,
                        size: 50,
                        color: AppColors.gold.withValues(alpha: 0.7),
                      ),
                      const SizedBox(height: 12),
                      Text('No instruments match', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 6),
                      Text(
                        'Try switching to "All" families or regions.',
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 14),
                      OutlinedButton(
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _query = '';
                            _selectedRegion = 'All';
                            _selectedFamily = 'All';
                          });
                        },
                        child: const Text('Reset filters'),
                      ),
                    ],
                  ),
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
              sliver: SliverList.separated(
                itemCount: filtered.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final instrument = filtered[index];
                  return InstrumentListCard(
                    instrument: instrument,
                    onTap: () {
                      MeloraScope.of(context).recordViewed(
                        kind: 'instrument',
                        id: instrument.id,
                        title: instrument.name,
                        subtitle: instrument.states,
                      );
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => InstrumentDetailScreen(instrument: instrument),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
