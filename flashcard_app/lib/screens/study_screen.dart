import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/deck_provider.dart';
import '../models/flashcard_models.dart';

class StudyScreen extends ConsumerStatefulWidget {
  final String deckId;
  const StudyScreen({Key? key, required this.deckId}) : super(key: key);

  @override
  _StudyScreenState createState() => _StudyScreenState();
}

class _StudyScreenState extends ConsumerState<StudyScreen> {
  int _currentIndex = 0;
  bool _showAnswer = false;
  late List<Flashcard> _shuffledCards;

  @override
  void initState() {
    super.initState();
    // Shuffle the cards when the screen is first initialized.
    final deck = ref.read(deckListProvider).firstWhere((d) => d.id == widget.deckId);
    _shuffledCards = List.from(deck.cards)..shuffle();
  }

  void _handleAnswer(bool correct) {
    final card = _shuffledCards[_currentIndex];

    if (correct) {
      ref.read(deckListProvider.notifier).resetCardErrorCount(widget.deckId, card.id);
    } else {
      ref.read(deckListProvider.notifier).markCardIncorrect(widget.deckId, card.id);
    }

    setState(() {
      _showAnswer = false;
      if (_currentIndex < _shuffledCards.length - 1) {
        _currentIndex++;
      } else {
        // End of the deck
        _currentIndex = -1; // Sentinel value to show summary
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final deck = ref.watch(deckListProvider).firstWhere((d) => d.id == widget.deckId);

    if (_currentIndex == -1 || _shuffledCards.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text('Study Complete')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('You have finished this deck!', style: TextStyle(fontSize: 22)),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Back to Deck'),
              ),
            ],
          ),
        ),
      );
    }

    final card = _shuffledCards[_currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text('Studying: ${deck.title}'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4.0),
          child: LinearProgressIndicator(
            value: (_currentIndex + 1) / _shuffledCards.length,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            Text('Card ${_currentIndex + 1} of ${_shuffledCards.length}', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 20),
            Card(
              elevation: 4.0,
              margin: const EdgeInsets.all(16.0),
              child: AspectRatio(
                aspectRatio: 5 / 3,
                child: Center(
                  child: Text(
                    _showAnswer ? card.answer : card.question,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 24.0),
                  ),
                ),
              ),
            ),
            const Spacer(),
            if (!_showAnswer)
              ElevatedButton(
                onPressed: () => setState(() => _showAnswer = true),
                child: const Text('Show Answer'),
              )
            else
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () => _handleAnswer(false),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                    child: const Text('Incorrect', style: TextStyle(color: Colors.white)),
                  ),
                  ElevatedButton(
                    onPressed: () => _handleAnswer(true),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    child: const Text('Correct', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
