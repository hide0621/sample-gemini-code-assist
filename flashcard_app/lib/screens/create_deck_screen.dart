import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/deck_provider.dart';

class CreateDeckScreen extends ConsumerWidget {
  const CreateDeckScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final TextEditingController titleController = TextEditingController();
    final TextEditingController questionController = TextEditingController();
    final TextEditingController answerController = TextEditingController();

    void saveDeck() {
      if (titleController.text.isNotEmpty &&
          questionController.text.isNotEmpty &&
          answerController.text.isNotEmpty) {
        ref.read(deckListProvider.notifier).addDeck(
              titleController.text,
              firstQuestion: questionController.text,
              firstAnswer: answerController.text,
            );
        Navigator.of(context).pop();
      } else {
        // Optional: Show a snackbar or some feedback to the user
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please fill all fields')),
        );
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create New Deck'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Deck Title', border: OutlineInputBorder()),
              autofocus: true,
            ),
            const SizedBox(height: 16.0),
            TextField(
              controller: questionController,
              decoration: const InputDecoration(labelText: 'First Question', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16.0),
            TextField(
              controller: answerController,
              decoration: const InputDecoration(labelText: 'First Answer', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 32.0),
            ElevatedButton(
              onPressed: saveDeck,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                textStyle: const TextStyle(fontSize: 18),
              ),
              child: const Text('Save Deck'),
            ),
          ],
        ),
      ),
    );
  }
}
