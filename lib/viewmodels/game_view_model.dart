import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:number_guessing_game/core/constants/app_constants.dart';
import 'package:number_guessing_game/models/difficulty.dart';
import 'package:number_guessing_game/models/game_state.dart';

class GameViewModel extends ChangeNotifier {
  GameViewModel({
    Random? random,
    int Function(int max)? randomGenerator,
    Difficulty initialDifficulty = Difficulty.easy,
  }) : _randomGenerator =
           randomGenerator ?? ((max) => (random ?? Random()).nextInt(max)),
       _difficulty = initialDifficulty {
    startNewGame();
  }

  final int Function(int max) _randomGenerator;
  Difficulty _difficulty;
  int? _previousSecret;
  late GameState _state;

  GameState get state => _state;

  void startNewGame({Difficulty? difficulty}) {
    if (difficulty != null) {
      _difficulty = difficulty;
    }

    final previousSecret = _previousSecret;
    var secret =
        _difficulty.min +
        _randomGenerator(_difficulty.max - _difficulty.min + 1);
    if (secret == previousSecret) {
      secret = secret == _difficulty.max
          ? _difficulty.min
          : secret + 1;
    }
    _previousSecret = secret;

    _state = GameState(
      difficulty: _difficulty,
      secretNumber: secret,
      remainingAttempts: _difficulty.maxAttempts,
      attemptsUsed: 0,
      previousGuesses: const <int>[],
      status: GameStatus.playing,
      feedback: 'Make your first guess!',
      feedbackType: FeedbackType.neutral,
      draftInput: '',
      validationMessage: null,
    );
    notifyListeners();
  }

  void changeDifficulty(Difficulty difficulty) {
    startNewGame(difficulty: difficulty);
  }

  void updateInput(String input) {
    final validation = _validateInput(input, includeEmpty: false);
    _state = _state.copyWith(
      draftInput: input,
      validationMessage: validation,
    );
    notifyListeners();
  }

  bool get canSubmitGuess {
    if (_state.isGameEnded) {
      return false;
    }
    return _validateInput(_state.draftInput, includeEmpty: false) == null;
  }

  void submitGuess() {
    final validation = _validateInput(
      _state.draftInput,
      includeEmpty: true,
    );
    if (validation != null) {
      _state = _state.copyWith(validationMessage: validation);
      notifyListeners();
      return;
    }
    if (_state.isGameEnded) {
      _state = _state.copyWith(
        validationMessage: 'This game has ended. Start a new game.',
      );
      notifyListeners();
      return;
    }

    final guess = int.parse(_state.draftInput.trim());
    final attemptsUsed = _state.attemptsUsed + 1;
    final remainingAttempts =
        _state.difficulty.maxAttempts - attemptsUsed;
    final guesses = List<int>.from(_state.previousGuesses)..add(guess);

    if (guess == _state.secretNumber) {
      _state = _state.copyWith(
        remainingAttempts: remainingAttempts,
        attemptsUsed: attemptsUsed,
        previousGuesses: guesses,
        status: GameStatus.won,
        feedback: 'You got it! The number was ${_state.secretNumber}.',
        feedbackType: FeedbackType.won,
        draftInput: '',
        validationMessage: null,
      );
    } else if (remainingAttempts == 0) {
      _state = _state.copyWith(
        remainingAttempts: 0,
        attemptsUsed: attemptsUsed,
        previousGuesses: guesses,
        status: GameStatus.lost,
        feedback: 'Game over! The number was ${_state.secretNumber}.',
        feedbackType: FeedbackType.lost,
        draftInput: '',
        validationMessage: null,
      );
    } else if (guess > _state.secretNumber) {
      _state = _state.copyWith(
        remainingAttempts: remainingAttempts,
        attemptsUsed: attemptsUsed,
        previousGuesses: guesses,
        feedback: AppConstants.tooHigh,
        feedbackType: FeedbackType.high,
        draftInput: '',
        validationMessage: null,
      );
    } else {
      _state = _state.copyWith(
        remainingAttempts: remainingAttempts,
        attemptsUsed: attemptsUsed,
        previousGuesses: guesses,
        feedback: AppConstants.tooLow,
        feedbackType: FeedbackType.low,
        draftInput: '',
        validationMessage: null,
      );
    }
    notifyListeners();
  }

  String? _validateInput(String input, {required bool includeEmpty}) {
    if (_state.isGameEnded) {
      return 'This game has ended. Start a new game.';
    }

    final text = input.trim();
    if (text.isEmpty) {
      return includeEmpty ? 'Please enter a guess.' : null;
    }
    final guess = int.tryParse(text);
    if (guess == null) {
      return 'Please enter a whole number.';
    }
    if (guess < 0) {
      return 'Negative numbers are not allowed.';
    }
    if (guess < _state.difficulty.min || guess > _state.difficulty.max) {
      return 'Enter a number from ${_state.difficulty.min} '
          'to ${_state.difficulty.max}.';
    }
    if (_state.previousGuesses.contains(guess)) {
      return 'You already guessed $guess.';
    }
    return null;
  }
}
