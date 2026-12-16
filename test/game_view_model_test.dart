import 'package:flutter_test/flutter_test.dart';
import 'package:number_guessing_game/models/difficulty.dart';
import 'package:number_guessing_game/models/game_state.dart';
import 'package:number_guessing_game/viewmodels/game_view_model.dart';

GameViewModel createViewModel({
  int secret = 23,
  Difficulty difficulty = Difficulty.easy,
  int Function(int max)? generator,
}) {
  return GameViewModel(
    initialDifficulty: difficulty,
    randomGenerator: generator ?? ((max) => secret - 1),
  );
}

void main() {
  group('GameViewModel', () {
    test('correct guess wins and consumes an attempt', () {
      final viewModel = createViewModel();

      viewModel.updateInput('23');
      viewModel.submitGuess();

      expect(viewModel.state.status, GameStatus.won);
      expect(viewModel.state.attemptsUsed, 1);
      expect(viewModel.state.remainingAttempts, 4);
      expect(viewModel.state.previousGuesses, [23]);
      expect(viewModel.state.feedback, 'You got it! The number was 23.');
    });

    test('guess too high renders high feedback', () {
      final viewModel = createViewModel();

      viewModel.updateInput('30');
      viewModel.submitGuess();

      expect(viewModel.state.feedback, 'Too high! Try a lower number.');
      expect(viewModel.state.feedbackType, FeedbackType.high);
    });

    test('guess too low renders low feedback', () {
      final viewModel = createViewModel();

      viewModel.updateInput('10');
      viewModel.submitGuess();

      expect(viewModel.state.feedback, 'Too low! Try a higher number.');
      expect(viewModel.state.feedbackType, FeedbackType.low);
    });

    test('empty input is invalid and consumes no attempt', () {
      final viewModel = createViewModel();

      viewModel.submitGuess();

      expect(viewModel.state.validationMessage, 'Please enter a guess.');
      expect(viewModel.state.attemptsUsed, 0);
    });

    test('non-numeric input is invalid and consumes no attempt', () {
      final viewModel = createViewModel();

      viewModel.updateInput('abc');
      viewModel.submitGuess();

      expect(viewModel.state.validationMessage, 'Please enter a whole number.');
      expect(viewModel.state.attemptsUsed, 0);
    });

    test('negative and out-of-range guesses are invalid', () {
      final viewModel = createViewModel();

      viewModel.updateInput('-4');
      viewModel.submitGuess();
      expect(viewModel.state.validationMessage,
          'Negative numbers are not allowed.');

      viewModel.updateInput('51');
      viewModel.submitGuess();
      expect(viewModel.state.validationMessage,
          'Enter a number from 1 to 50.');
      expect(viewModel.state.attemptsUsed, 0);
    });

    test('duplicate guess is invalid and consumes no attempt', () {
      final viewModel = createViewModel();

      viewModel.updateInput('20');
      viewModel.submitGuess();
      viewModel.updateInput('20');
      viewModel.submitGuess();

      expect(viewModel.state.validationMessage, 'You already guessed 20.');
      expect(viewModel.state.attemptsUsed, 1);
      expect(viewModel.state.previousGuesses, [20]);
    });

    test('remaining attempts equal maximum minus attempts used', () {
      final viewModel = createViewModel(difficulty: Difficulty.medium);

      viewModel.updateInput('50');
      viewModel.submitGuess();
      viewModel.updateInput('60');
      viewModel.submitGuess();

      expect(viewModel.state.attemptsUsed, 2);
      expect(viewModel.state.remainingAttempts, 3);
    });

    test('losing condition reveals the secret and ends the game', () {
      final viewModel = createViewModel();

      for (var guess = 1; guess <= 5; guess++) {
        viewModel.updateInput('$guess');
        viewModel.submitGuess();
      }

      expect(viewModel.state.status, GameStatus.lost);
      expect(viewModel.state.remainingAttempts, 0);
      expect(viewModel.state.attemptsUsed, 5);
      expect(viewModel.state.previousGuesses, [1, 2, 3, 4, 5]);
      expect(viewModel.state.feedback, 'Game over! The number was 23.');
    });

    test('restart clears history and resets attempts', () {
      final viewModel = createViewModel();
      viewModel.updateInput('20');
      viewModel.submitGuess();

      viewModel.startNewGame();

      expect(viewModel.state.previousGuesses, isEmpty);
      expect(viewModel.state.attemptsUsed, 0);
      expect(viewModel.state.remainingAttempts, 5);
      expect(viewModel.state.status, GameStatus.playing);
    });

    test('difficulty change starts a matching new game', () {
      final viewModel = createViewModel();

      viewModel.changeDifficulty(Difficulty.hard);

      expect(viewModel.state.difficulty, Difficulty.hard);
      expect(viewModel.state.remainingAttempts, 5);
    });

    test('every difficulty allows at most five attempts', () {
      for (final difficulty in Difficulty.values) {
        final viewModel = createViewModel(difficulty: difficulty);

        expect(viewModel.state.remainingAttempts, 5);
        expect(viewModel.state.difficulty.maxAttempts, 5);
      }
    });

    test('guessing after completion is prevented', () {
      final viewModel = createViewModel();
      viewModel.updateInput('23');
      viewModel.submitGuess();

      viewModel.submitGuess();

      expect(viewModel.state.validationMessage,
          'This game has ended. Start a new game.');
      expect(viewModel.state.attemptsUsed, 1);
    });

    test('new game generates a different secret number', () {
      var call = 0;
      final viewModel = createViewModel(
        generator: (max) {
          call++;
          return call == 1 ? 22 : 23;
        },
      );

      expect(viewModel.state.secretNumber, 23);
      viewModel.startNewGame();
      expect(viewModel.state.secretNumber, 24);
    });
  });
}
