import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import '../utils/app_localizations.dart';
import '../widgets/answer_card_widget.dart';

/// Screen displaying favorite answers
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final favoritesProvider = Provider.of<FavoritesProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.favorites),
        actions: [
          if (favoritesProvider.hasFavorites)
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text(localizations.clearFavorites),
                    content: Text('Are you sure you want to clear all favorites?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () {
                          favoritesProvider.clearFavorites();
                          Navigator.pop(context);
                        },
                        child: const Text('Clear'),
                      ),
                    ],
                  ),
                );
              },
              tooltip: localizations.clearFavorites,
            ),
        ],
      ),
      body: favoritesProvider.hasFavorites
          ? ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: favoritesProvider.favoritesCount,
              itemBuilder: (context, index) {
                final answer = favoritesProvider.favorites[index];
                return AnswerCardWidget(
                  answer: answer,
                  onFavoriteToggle: () {
                    favoritesProvider.toggleFavorite(answer);
                  },
                );
              },
            )
          : Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 64,
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    localizations.noFavorites,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                        ),
                  ),
                ],
              ),
            ),
    );
  }
}

