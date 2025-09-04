import 'package:flutter/foundation.dart';

@immutable
class Flashcard {
  final String id;
  final String question;
  final String answer;
  final int errorCount;

  const Flashcard({
    required this.id,
    required this.question,
    required this.answer,
    this.errorCount = 0,
  });

  Flashcard copyWith({String? question, String? answer, int? errorCount}) {
    return Flashcard(
      id: id,
      question: question ?? this.question,
      answer: answer ?? this.answer,
      errorCount: errorCount ?? this.errorCount,
    );
  }
}

@immutable
class FlashcardDeck {
  final String id;
  final String title;
  final DateTime creationDate;
  final List<Flashcard> cards;

  const FlashcardDeck({
    required this.id,
    required this.title,
    required this.creationDate,
    this.cards = const [],
  });

  FlashcardDeck copyWith({String? title, List<Flashcard>? cards}) {
    return FlashcardDeck(
      id: id,
      title: title ?? this.title,
      creationDate: creationDate,
      cards: cards ?? this.cards,
    );
  }
}
