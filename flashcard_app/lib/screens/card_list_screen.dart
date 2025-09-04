import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:math';
import '../providers/deck_provider.dart';
import '../models/flashcard_models.dart';
import 'study_screen.dart';

class CardListScreen extends ConsumerWidget {
  final String deckId;
  const CardListScreen({Key? key, required this.deckId}) : super(key: key);

  Color _getCardColor(int errorCount) {
    if (errorCount == 0) return Colors.white;
    // Increase red intensity with error count, capping at a visible level
    final intensity = (errorCount * 50).clamp(0, 255);
    return Color.fromARGB(255, 255, 255 - intensity, 255 - intensity);
  }

  void _showAddCardDialog(BuildContext context, WidgetRef ref) {
    final TextEditingController questionController = TextEditingController();
    final TextEditingController answerController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('New Card'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: questionController,
                decoration: const InputDecoration(hintText: "Enter question"),
                autofocus: true,
              ),
              TextField(
                controller: answerController,
                decoration: const InputDecoration(hintText: "Enter answer"),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                if (questionController.text.isNotEmpty && answerController.text.isNotEmpty) {
                  ref.read(deckListProvider.notifier).addCardToDeck(
                        deckId,
                        question: questionController.text,
                        answer: answerController.text,
                      );
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  void _showEditCardDialog(BuildContext context, WidgetRef ref, Flashcard card) {
    final TextEditingController questionController = TextEditingController(text: card.question);
    final TextEditingController answerController = TextEditingController(text: card.answer);
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit Card'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: questionController,
                decoration: const InputDecoration(hintText: "Enter question"),
                autofocus: true,
              ),
              TextField(
                controller: answerController,
                decoration: const InputDecoration(hintText: "Enter answer"),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                if (questionController.text.isNotEmpty && answerController.text.isNotEmpty) {
                  ref.read(deckListProvider.notifier).editCardInDeck(
                        deckId,
                        card.id,
                        newQuestion: questionController.text,
                        newAnswer: answerController.text,
                      );
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deck = ref.watch(deckListProvider).firstWhere((d) => d.id == deckId);

    return Scaffold(
      appBar: AppBar(
        title: Text(deck.title),
        actions: [
          if (deck.cards.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.school),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => StudyScreen(deckId: deck.id),
                  ),
                );
              },
              tooltip: 'Study Deck',
            ),
        ],
      ),
      body: deck.cards.isEmpty
          ? const Center(child: Text('No cards yet. Add one!'))
          : ListView.builder(
              itemCount: deck.cards.length,
              itemBuilder: (context, index) {
                final card = deck.cards[index];
                return Card(
                  margin: const EdgeInsets.all(8.0),
                  color: _getCardColor(card.errorCount),
                  child: ListTile(
                    title: Text(card.question),
                    subtitle: Text(card.answer),
                    trailing: Text('Errors: ${card.errorCount}'),
                    onTap: () => _showEditCardDialog(context, ref, card),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddCardDialog(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }
}
