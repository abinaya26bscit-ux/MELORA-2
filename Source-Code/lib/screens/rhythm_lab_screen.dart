import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../models/folk_models.dart';
import '../services/folk_catalog.dart';
import '../theme/app_colors.dart';

/// Interactive visual Rhythm & Tala cycle studio.
class RhythmLabScreen extends StatefulWidget {
  const RhythmLabScreen({super.key});

  @override
  State<RhythmLabScreen> createState() => _RhythmLabScreenState();
}

class _RhythmLabScreenState extends State<RhythmLabScreen> {
  int _selectedIndex = 0;
  int _activeBeat = -1;
  bool _running = false;
  late double _bpm;
  Timer? _timer;

  TalaCycle get _tala => FolkCatalog.talas[_selectedIndex];

  @override
  void initState() {
    super.initState();
    _bpm = FolkCatalog.talas[_selectedIndex].defaultBpm.toDouble();
  }

  void _selectTala(int index) {
    _stop();
    setState(() {
      _selectedIndex = index;
      _bpm = FolkCatalog.talas[index].defaultBpm.toDouble();
      _activeBeat = -1;
    });
  }

  void _togglePlay() {
    if (_running) {
      _stop();
    } else {
      _start();
    }
  }

  void _start() {
    _timer?.cancel();
    setState(() {
      _running = true;
      _activeBeat = 0;
    });
    final intervalMs = (60000 / _bpm).round().clamp(240, 1200);
    _timer = Timer.periodic(Duration(milliseconds: intervalMs), (_) {
      if (!mounted) return;
      setState(() {
        _activeBeat = (_activeBeat + 1) % _tala.beatsCount;
      });
    });
  }

  void _stop() {
    _timer?.cancel();
    setState(() {
      _running = false;
    });
  }

  void _updateBpm(double newBpm) {
    setState(() => _bpm = newBpm);
    if (_running) {
      _start();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentBol = _activeBeat >= 0 && _activeBeat < _tala.beats.length
        ? _tala.beats[_activeBeat]
        : null;

    return Scaffold(
      appBar: AppBar(title: const Text('Rhythm & Tala Lab')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
        children: [
          Text(
            'Tap a rhythm cycle below to study its spoken syllables ("bols"), clap accents ("Tali"), and open wave beats ("Khali").',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          // Tala selector pills
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: FolkCatalog.talas.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final item = FolkCatalog.talas[index];
                return ChoiceChip(
                  label: Text('${item.name} (${item.beatsCount})'),
                  selected: _selectedIndex == index,
                  showCheckmark: false,
                  onSelected: (_) => _selectTala(index),
                );
              },
            ),
          ),
          const SizedBox(height: 18),

          // Active Tala Display Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: AppColors.royalHeroGradient,
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: AppColors.goldBright.withValues(alpha: 0.5)),
            ),
            child: Column(
              children: [
                Text(
                  _tala.name,
                  style: const TextStyle(
                    fontFamily: 'serif',
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: AppColors.cream,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${_tala.beatsCount} beats  •  Division ${_tala.division}',
                  style: const TextStyle(color: AppColors.goldBright, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 16),
                // Giant active Bol pulse
                AnimatedContainer(
                  duration: const Duration(milliseconds: 140),
                  width: 96,
                  height: 96,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: currentBol?.isSam == true
                        ? AppColors.goldAccentGradient
                        : null,
                    color: currentBol == null
                        ? Colors.white.withValues(alpha: 0.08)
                        : currentBol.isSam
                            ? null
                            : currentBol.isKhali
                                ? AppColors.purpleSurfaceDark
                                : AppColors.goldBright.withValues(alpha: 0.25),
                    border: Border.all(
                      color: currentBol?.isSam == true
                          ? AppColors.cream
                          : AppColors.goldBright,
                      width: _running ? 2.5 : 1.2,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        currentBol?.bol ?? 'Sam',
                        style: TextStyle(
                          fontFamily: 'serif',
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: currentBol?.isSam == true ? AppColors.purpleDeep : AppColors.cream,
                        ),
                      ),
                      if (currentBol != null)
                        Text(
                          currentBol.isSam
                              ? 'BEAT 1 • SAM'
                              : currentBol.isKhali
                                  ? 'KHALI (0)'
                                  : currentBol.isTali
                                      ? 'TALI (×)'
                                      : 'BEAT ${currentBol.number}',
                          style: TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.8,
                            color: currentBol.isSam ? AppColors.purpleDeep : AppColors.goldSoft,
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                // Interactive beat grid
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: List.generate(_tala.beats.length, (idx) {
                    final beat = _tala.beats[idx];
                    final active = _activeBeat == idx;
                    return GestureDetector(
                      onTap: () => setState(() => _activeBeat = idx),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 120),
                        width: 66,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: active
                              ? AppColors.goldBright
                              : beat.isKhali
                                  ? Colors.white.withValues(alpha: 0.06)
                                  : Colors.white.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: beat.isSam
                                ? AppColors.goldBright
                                : active
                                    ? AppColors.cream
                                    : Colors.white.withValues(alpha: 0.2),
                            width: beat.isSam || active ? 1.8 : 1,
                          ),
                        ),
                        child: Column(
                          children: [
                            Text(
                              '${beat.number}',
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: active ? AppColors.purpleDeep : AppColors.goldSoft,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              beat.bol,
                              style: TextStyle(
                                fontFamily: 'serif',
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: active ? AppColors.purpleDeep : AppColors.cream,
                              ),
                            ),
                            Text(
                              beat.isSam
                                  ? 'SAM'
                                  : beat.isKhali
                                      ? '0'
                                      : beat.isTali
                                          ? '+'
                                          : '·',
                              style: TextStyle(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w700,
                                color: active ? AppColors.purpleDeep : AppColors.goldBright,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 20),
                // Tempo Slider
                Row(
                  children: [
                    const Text('Tempo', style: TextStyle(color: AppColors.cream, fontWeight: FontWeight.w600)),
                    Expanded(
                      child: Slider(
                        value: _bpm,
                        min: 60,
                        max: 160,
                        divisions: 20,
                        activeColor: AppColors.goldBright,
                        inactiveColor: Colors.white.withValues(alpha: 0.2),
                        onChanged: _updateBpm,
                      ),
                    ),
                    Text(
                      '${_bpm.round()} BPM',
                      style: const TextStyle(color: AppColors.goldBright, fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _togglePlay,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.goldBright,
                      foregroundColor: AppColors.purpleDeep,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    icon: Icon(_running ? Icons.stop_rounded : Icons.play_arrow_rounded),
                    label: Text(_running ? 'Stop Rhythm Cycle' : 'Start Visual Beat Loop'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Card(
            color: isDark ? null : AppColors.creamParchment.withValues(alpha: 0.8),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('About ${_tala.name}', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text(_tala.description, style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 10),
                  Text(
                    'Heard in: ${_tala.usage}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: isDark ? AppColors.goldBright : AppColors.purpleRoyal,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
