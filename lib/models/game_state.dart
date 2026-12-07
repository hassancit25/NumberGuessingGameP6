import 'package:flutter/foundation.dart';
import 'package:number_guessing_game/models/difficulty.dart';

enum GameStatus { playing, won, lost }

enum FeedbackType { neutral, high, low, won, lost }

@immutable
class GameState {
  const GameState({
    required this.difficulty,
    required this.secretNumber,
    required this.remainingAttempts,
    required this.attemptsUsed,
    required this.previousGuesses,
    required this.status,
    required this.feedback,
    required this.feedbackType,
    required this.draftInput,
    required this.validationMessage,
  });

  final Difficulty difficulty;
  final int secretNumber;
  final int remainingAttempts;
  final int attemptsUsed;
  final List<int> previousGuesses;
  final GameStatus status;
  final String feedback;
  final FeedbackType feedbackType;
  final String draftInput;
  final String? validationMessage;

  bool get isGameEnded => status != GameStatus.playing;

  GameState copyWith({
    Difficulty? difficulty,
    int? secretNumber,
    int? remainingAttempts,
    int? attemptsUsed,
    List<int>? previousGuesses,
    GameStatus? status,
    String? feedback,
    FeedbackType? feedbackType,
    String? draftInput,
    Object? validationMessage = _notProvided,
  }) {
    return GameState(
      difficulty: difficulty ?? this.difficulty,
      secretNumber: secretNumber ?? this.secretNumber,
      remainingAttempts: remainingAttempts ?? this.remainingAttempts,
      attemptsUsed: attemptsUsed ?? this.attemptsUsed,
      previousGuesses: previousGuesses ?? this.previousGuesses,
      status: status ?? this.status,
      feedback: feedback ?? this.feedback,
      feedbackType: feedbackType ?? this.feedbackType,
      draftInput: draftInput ?? this.draftInput,
      validationMessage: identical(validationMessage, _notProvided)
          ? this.validationMessage
          : validationMessage as String?,
    );
  }
}

const Object _notProvided = Object();
