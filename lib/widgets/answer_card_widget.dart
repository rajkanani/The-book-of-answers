import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import '../models/answer.dart';
import '../providers/favorites_provider.dart';
import '../utils/app_localizations.dart';

/// Widget for displaying an answer in a card format (used in favorites and history)
class AnswerCardWidget extends StatelessWidget {
  final Answer answer;
  final VoidCallback? onFavoriteToggle;
  final bool showTimestamp;

  const AnswerCardWidget({
    super.key,
    required this.answer,
    this.onFavoriteToggle,
    this.showTimestamp = false,
  });

  Future<void> _shareAnswer() async {
    HapticFeedback.lightImpact();
    await Share.share(
      answer.text,
      subject: 'From Book of All Answers',
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final isFavorite = favoritesProvider.isFavorite(answer.id);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category and timestamp row
            if (answer.category != null || showTimestamp)
              Row(
                children: [
                  if (answer.category != null)
                    Chip(
                      label: Text(
                        answer.category!,
                        style: const TextStyle(fontSize: 11),
                      ),
                      padding: EdgeInsets.zero,
                    ),
                  const Spacer(),
                  if (showTimestamp && answer.timestamp != null)
                    Text(
                      DateFormat('MMM dd, yyyy HH:mm').format(answer.timestamp!),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                          ),
                    ),
                ],
              ),
            
            if (answer.category != null || showTimestamp)
              const SizedBox(height: 8),
            
            // Answer text
            Text(
              answer.text,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    height: 1.5,
                  ),
            ),
            
            const SizedBox(height: 12),
            
            // Action buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite ? Colors.red : null,
                    size: 20,
                  ),
                  onPressed: () {
                    if (onFavoriteToggle != null) {
                      onFavoriteToggle!();
                    } else {
                      favoritesProvider.toggleFavorite(answer);
                    }
                  },
                  tooltip: isFavorite
                      ? localizations.unfavorite
                      : localizations.favorite,
                ),
                IconButton(
                  icon: const Icon(Icons.share, size: 20),
                  onPressed: _shareAnswer,
                  tooltip: localizations.share,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

