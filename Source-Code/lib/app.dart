import 'package:material_ui/material_ui.dart';

import 'core/app_constants.dart';
import 'providers/melora_controller.dart';
import 'screens/explore_screen.dart';
import 'screens/home_screen.dart';
import 'screens/instruments_screen.dart';
import 'screens/quiz_screen.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';
import 'widgets/mini_player_bar.dart';

class MeloraApp extends StatefulWidget {
  const MeloraApp({super.key, this.controller});

  final MeloraController? controller;

  @override
  State<MeloraApp> createState() => _MeloraAppState();
}

class _MeloraAppState extends State<MeloraApp> {
  late final MeloraController _controller;
  late final bool _ownsController;
  final GlobalKey<ExploreScreenState> _exploreKey = GlobalKey<ExploreScreenState>();
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? MeloraController();
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _openExplore({String? region, int? segmentIndex}) {
    setState(() => _selectedIndex = 1);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _exploreKey.currentState?.applyFilter(region: region, segmentIndex: segmentIndex);
    });
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(
        onNavigateToExplore: _openExplore,
        onNavigateToInstruments: () => setState(() => _selectedIndex = 2),
        onNavigateToQuiz: () => setState(() => _selectedIndex = 3),
      ),
      ExploreScreen(key: _exploreKey),
      const InstrumentsScreen(),
      const QuizScreen(isTab: true),
    ];

    return MeloraScope(
      controller: _controller,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return MaterialApp(
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: _controller.themeMode,
            home: Builder(
              builder: (innerContext) {
                final isDark = Theme.of(innerContext).brightness == Brightness.dark;
                return Scaffold(
                  body: Stack(
                    children: [
                      IndexedStack(index: _selectedIndex, children: destinations),
                      const Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: MiniPlayerBar(),
                      ),
                    ],
                  ),
                  bottomNavigationBar: Container(
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(
                          color: isDark ? AppColors.goldHairlineDark : AppColors.creamOutline,
                          width: 1,
                        ),
                      ),
                    ),
                    child: NavigationBar(
                      selectedIndex: _selectedIndex,
                      onDestinationSelected: (index) => setState(() => _selectedIndex = index),
                      destinations: [
                        NavigationDestination(
                          icon: const Icon(Icons.home_outlined),
                          selectedIcon: const Icon(Icons.home_rounded),
                          label: _controller.strings.navHome,
                        ),
                        NavigationDestination(
                          icon: const Icon(Icons.explore_outlined),
                          selectedIcon: const Icon(Icons.explore_rounded),
                          label: _controller.strings.navExplore,
                        ),
                        NavigationDestination(
                          icon: const Icon(Icons.music_note_outlined),
                          selectedIcon: const Icon(Icons.music_note_rounded),
                          label: _controller.strings.navInstruments,
                        ),
                        NavigationDestination(
                          icon: const Icon(Icons.quiz_outlined),
                          selectedIcon: const Icon(Icons.quiz_rounded),
                          label: _controller.strings.navQuiz,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
