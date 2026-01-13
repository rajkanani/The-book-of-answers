import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../providers/answer_provider.dart';
import '../providers/language_provider.dart';
import '../providers/history_provider.dart';
import '../utils/app_localizations.dart';
import '../widgets/mystical_book_cover.dart';
import '../widgets/answer_page_widget.dart';

/// Home screen displaying the book icon and handling page opening
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isPageOpen = false;
  String? _lastLanguageCode;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadAnswers();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
    // Reload answers if language changed
    if (_lastLanguageCode != null && _lastLanguageCode != languageProvider.currentLanguageCode) {
      _loadAnswers();
    }
    _lastLanguageCode = languageProvider.currentLanguageCode;
  }

  /// Load answers for current language
  void _loadAnswers() {
    final languageProvider = Provider.of<LanguageProvider>(context, listen: false);
    final answerProvider = Provider.of<AnswerProvider>(context, listen: false);
    answerProvider.loadAnswers(languageProvider.currentLanguageCode);
  }

  /// Handle book tap - open random page
  Future<void> _openRandomPage() async {
    // Haptic feedback
    HapticFeedback.mediumImpact();

    final answerProvider = Provider.of<AnswerProvider>(context, listen: false);
    final historyProvider = Provider.of<HistoryProvider>(context, listen: false);

    // Get random answer
    answerProvider.getRandomAnswer();

    if (answerProvider.currentAnswer != null) {
      // Add to history
      await historyProvider.addToHistory(answerProvider.currentAnswer!);

      // Open page with animation
      setState(() {
        _isPageOpen = true;
      });
    }
  }

  /// Close the page
  void _closePage() {
    setState(() {
      _isPageOpen = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final answerProvider = Provider.of<AnswerProvider>(context);
    final languageProvider = Provider.of<LanguageProvider>(context);

    // Reload answers when language changes or if answers are empty
    if (answerProvider.currentAnswers.isEmpty && !answerProvider.isLoading) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        answerProvider.loadAnswers(languageProvider.currentLanguageCode);
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.appTitle),
        actions: [
          // Favorites button
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.pushNamed(context, '/favorites');
            },
            tooltip: localizations.favorites,
          ),
          // History button
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.pushNamed(context, '/history');
            },
            tooltip: localizations.history,
          ),
          // Settings button
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.pushNamed(context, '/settings');
            },
            tooltip: localizations.settings,
          ),
        ],
      ),
      body: Stack(
        children: [
          // Full screen book cover (fills body area below AppBar)
          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: GestureDetector(
              // Tap gesture
              onTap: _isPageOpen ? null : _openRandomPage,
              // Swipe gesture (any direction)
              onPanEnd: _isPageOpen ? null : (details) {
                // Detect swipe gesture
                final velocity = details.velocity.pixelsPerSecond;
                // Check if swipe is significant (at least 300 pixels per second)
                if (velocity.distance > 300) {
                  _openRandomPage();
                }
              },
              child: MysticalBookCover(
                isOpen: _isPageOpen,
                onTap: null, // Handled by GestureDetector above
              ),
            ),
          ),
          
          // Loading indicator overlay
          if (answerProvider.isLoading)
            const Center(
              child: CircularProgressIndicator(),
            ),
          
          // Error message overlay
          if (answerProvider.error != null && !answerProvider.isLoading)
            Positioned(
              bottom: 100,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.errorContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    answerProvider.error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onErrorContainer,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),

          // Answer page overlay
          if (_isPageOpen && answerProvider.currentAnswer != null)
            AnswerPageWidget(
              answer: answerProvider.currentAnswer!,
              onClose: _closePage,
            ),
        ],
      ),
    );
  }
}

