import 'package:material_ui/material_ui.dart';

import '../models/folk_models.dart';
import '../services/melora_search_service.dart';
import '../theme/app_colors.dart';
import '../widgets/search_results_panel.dart';

/// Dedicated full-screen universal search across songs, states, instruments, dances & artists.
class GlobalSearchScreen extends StatefulWidget {
  const GlobalSearchScreen({
    super.key,
    required this.onSelectState,
  });

  final void Function(PopularState state) onSelectState;

  @override
  State<GlobalSearchScreen> createState() => _GlobalSearchScreenState();
}

class _GlobalSearchScreenState extends State<GlobalSearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _applySuggestion(String text) {
    _controller.text = text;
    _controller.selection = TextSelection.fromPosition(TextPosition(offset: text.length));
    setState(() => _query = text);
  }

  @override
  Widget build(BuildContext context) {
    final results = MeloraSearchService.search(_query);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.only(right: 16),
          child: TextField(
            controller: _controller,
            autofocus: true,
            textInputAction: TextInputAction.search,
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: 'Songs, states, instruments, dances, artists...',
              prefixIcon: const Icon(Icons.search_rounded, color: AppColors.gold),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      onPressed: () {
                        _controller.clear();
                        setState(() => _query = '');
                      },
                      icon: const Icon(Icons.close_rounded, size: 19),
                      tooltip: 'Clear search',
                    )
                  : null,
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            ),
          ),
        ),
      ),
      body: _query.trim().isEmpty
          ? ListView(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 40),
              children: [
                Text(
                  'Search MELORA',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 5),
                Text(
                  'Find Indian folk songs, states, traditional instruments, dances, and featured artists instantly.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 18),
                Text(
                  'POPULAR SEARCHES',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.gold),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: MeloraSearchService.suggestedQueries
                      .map(
                        (item) => ActionChip(
                          avatar: const Icon(Icons.trending_up_rounded, size: 16, color: AppColors.gold),
                          label: Text(item),
                          onPressed: () => _applySuggestion(item),
                        ),
                      )
                      .toList(),
                ),
              ],
            )
          : SearchResultsPanel(
              results: results,
              onSelectState: (state) {
                Navigator.of(context).pop();
                widget.onSelectState(state);
              },
              onClearSearch: () {
                _controller.clear();
                setState(() => _query = '');
              },
            ),
    );
  }
}
