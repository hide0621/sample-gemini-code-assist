import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../providers/deck_provider.dart';
import '../models/flashcard_models.dart';
import 'card_list_screen.dart';
import 'create_deck_screen.dart'; // Import the new screen

class DeckListScreen extends ConsumerWidget {
  const DeckListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<FlashcardDeck> decks = ref.watch(deckListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flashcard Decks'),
      ),
      body: decks.isEmpty
          ? const Center(child: Text('No decks yet. Add one!'))
          : ListView.builder(
              itemCount: decks.length,
              itemBuilder: (context, index) {
                final deck = decks[index];
                return Card(
                  margin: const EdgeInsets.all(8.0),
                  child: ListTile(
                    title: Text(deck.title),
                    subtitle: Text('Created: ${DateFormat.yMMMd().format(deck.creationDate)}'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => CardListScreen(deckId: deck.id),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const CreateDeckScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
