import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/flashcard_models.dart';
import 'dart:math';

part 'deck_provider.g.dart';

@riverpod
class DeckList extends _$DeckList {
  @override
  List<FlashcardDeck> build() {
    // Initially, return an empty list of decks.
    return [];
  }

  void addDeck(String title, {required String firstQuestion, required String firstAnswer}) {
    final firstCard = Flashcard(id: _generateId(), question: firstQuestion, answer: firstAnswer);
    final newDeck = FlashcardDeck(
      id: _generateId(),
      title: title,
      creationDate: DateTime.now(),
      cards: [firstCard],
    );
    state = [...state, newDeck];
  }

  void addCardToDeck(String deckId, {required String question, required String answer}) {
    state = [
      for (final deck in state)
        if (deck.id == deckId)
          deck.copyWith(
            cards: [
              ...deck.cards,
              Flashcard(id: _generateId(), question: question, answer: answer),
            ],
          )
        else
          deck,
    ];
  }

  void markCardIncorrect(String deckId, String cardId) {
    state = [
      for (final deck in state)
        if (deck.id == deckId)
          deck.copyWith(
            cards: [
              for (final card in deck.cards)
                if (card.id == cardId)
                  card.copyWith(errorCount: card.errorCount + 1)
                else
                  card,
            ],
          )
        else
          deck,
    ];
  }
  
  void resetCardErrorCount(String deckId, String cardId) {
     state = [
      for (final deck in state)
        if (deck.id == deckId)
          deck.copyWith(
            cards: [
              for (final card in deck.cards)
                if (card.id == cardId)
                  card.copyWith(errorCount: 0)
                else
                  card,
            ],
          )
        else
          deck,
    ];
  }

  void editCardInDeck(String deckId, String cardId, {required String newQuestion, required String newAnswer}) {
    state = [
      for (final deck in state)
        if (deck.id == deckId)
          deck.copyWith(
            cards: [
              for (final card in deck.cards)
                if (card.id == cardId)
                  card.copyWith(question: newQuestion, answer: newAnswer)
                else
                  card,
            ],
          )
        else
          deck,
    ];
  }

  String _generateId() {
    return DateTime.now().millisecondsSinceEpoch.toString() + Random().nextInt(9999).toString();
  }
}
