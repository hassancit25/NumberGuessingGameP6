import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:number_guessing_game/models/difficulty.dart';
import 'package:number_guessing_game/models/game_state.dart';
import 'package:number_guessing_game/viewmodels/game_view_model.dart';
import 'package:number_guessing_game/views/game_screen.dart';

Widget testApp(GameViewModel viewModel) {
  return MaterialApp(
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF8B5CF6),
        brightness: Brightness.dark,
      ),
    ),
    home: GameScreen(viewModel: viewModel),
  );
}

void main() {
  testWidgets('main screen renders required controls', (tester) async {
    final viewModel = GameViewModel(
      randomGenerator: (max) => 22,
    );
    await tester.pumpWidget(testApp(viewModel));

    expect(find.text('Guess The Number'), findsOneWidget);
    expect(find.text('Easy'), findsOneWidget);
    expect(find.text('Medium'), findsOneWidget);
    expect(find.text('Hard'), findsOneWidget);
    expect(find.text('1 – 50'), findsOneWidget);
    expect(find.text('Guess'), findsOneWidget);
    expect(find.text('Previous guesses'), findsOneWidget);
  });

  testWidgets('difficulty selection changes range and attempts',
      (tester) async {
    final viewModel = GameViewModel(
      randomGenerator: (max) => 22,
    );
    await tester.pumpWidget(testApp(viewModel));

    await tester.tap(find.text('Medium'));
    await tester.pump();

    expect(find.text('1 – 100'), findsOneWidget);
    expect(viewModel.state.difficulty, Difficulty.medium);
    expect(viewModel.state.remainingAttempts, 5);
  });

  testWidgets('entering and submitting a guess renders feedback',
      (tester) async {
    final viewModel = GameViewModel(
      randomGenerator: (max) => 22,
    );
    await tester.pumpWidget(testApp(viewModel));

    await tester.enterText(find.byType(TextField), '30');
    await tester.tap(find.text('Guess'));
    await tester.pump();

    expect(find.text('Too high! Try a lower number.'), findsOneWidget);
    expect(viewModel.state.previousGuesses, [30]);
  });

  testWidgets('restart interaction clears the current game', (tester) async {
    final viewModel = GameViewModel(
      randomGenerator: (max) => 22,
    );
    await tester.pumpWidget(testApp(viewModel));

    await tester.enterText(find.byType(TextField), '20');
    await tester.tap(find.text('Guess'));
    await tester.pump();
    await tester.ensureVisible(find.text('Restart game'));
    await tester.tap(find.text('Restart game'));
    await tester.pump();

    expect(viewModel.state.attemptsUsed, 0);
    expect(viewModel.state.previousGuesses, isEmpty);
    expect(find.text('No guesses yet'), findsOneWidget);
  });

  testWidgets('fifth incorrect guess ends game and offers a retry',
      (tester) async {
    final viewModel = GameViewModel(
      randomGenerator: (max) => 22,
    );
    await tester.pumpWidget(testApp(viewModel));

    for (var guess = 1; guess <= 5; guess++) {
      await tester.enterText(find.byType(TextField), '$guess');
      await tester.tap(find.text('Guess'));
      await tester.pump();
    }
    await tester.pumpAndSettle();

    expect(viewModel.state.attemptsUsed, 5);
    expect(viewModel.state.remainingAttempts, 0);
    expect(find.text('5 of 5 used'), findsOneWidget);
    expect(find.text('Out of limit'), findsOneWidget);
    expect(find.textContaining('Try again!'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byType(Dialog),
        matching: find.text('Play Again'),
      ),
    );
    await tester.pumpAndSettle();

    expect(viewModel.state.status, GameStatus.playing);
    expect(viewModel.state.attemptsUsed, 0);
    expect(viewModel.state.remainingAttempts, 5);
    expect(find.text('Out of limit'), findsNothing);
  });
}
