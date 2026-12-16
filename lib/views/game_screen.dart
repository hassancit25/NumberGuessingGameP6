import 'package:material_ui/material_ui.dart';
import 'package:number_guessing_game/viewmodels/game_view_model.dart';
import 'package:number_guessing_game/widgets/attempts_indicator.dart';
import 'package:number_guessing_game/widgets/difficulty_selector.dart';
import 'package:number_guessing_game/widgets/feedback_message.dart';
import 'package:number_guessing_game/widgets/game_header.dart';
import 'package:number_guessing_game/widgets/guess_history.dart';
import 'package:number_guessing_game/widgets/guess_input.dart';
import 'package:number_guessing_game/widgets/result_dialog.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key, required this.viewModel});

  final GameViewModel viewModel;

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final TextEditingController _guessController = TextEditingController();
  bool _dialogVisible = false;

  @override
  void initState() {
    super.initState();
    widget.viewModel.addListener(_handleViewModelChanged);
  }

  @override
  void dispose() {
    widget.viewModel.removeListener(_handleViewModelChanged);
    widget.viewModel.dispose();
    _guessController.dispose();
    super.dispose();
  }

  void _handleViewModelChanged() {
    if (!mounted) {
      return;
    }

    final state = widget.viewModel.state;
    if (state.draftInput.isEmpty && _guessController.text.isNotEmpty) {
      _guessController.clear();
    }

    if (state.isGameEnded && !_dialogVisible) {
      _dialogVisible = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        showDialog<void>(
          context: context,
          barrierDismissible: false,
          builder: (context) => ResultDialog(
            status: state.status,
            secretNumber: state.secretNumber,
            attemptsUsed: state.attemptsUsed,
            onPlayAgain: () {
              Navigator.of(context).pop();
              _restartGame();
            },
          ),
        ).then((_) {
          _dialogVisible = false;
        });
      });
    }
  }

  void _restartGame() {
    FocusScope.of(context).unfocus();
    _guessController.clear();
    widget.viewModel.startNewGame();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 720;
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: EdgeInsets.fromLTRB(
                    wide ? 32 : 20,
                    24,
                    wide ? 32 : 20,
                    32,
                  ),
                  child: ListenableBuilder(
                    listenable: widget.viewModel,
                    builder: (context, _) {
                      final state = widget.viewModel.state;
                      final rangeText =
                          '${state.difficulty.min} – ${state.difficulty.max}';
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const GameHeader(),
                          const SizedBox(height: 24),
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Color(0xFF171E31),
                                  Color(0xFF111729),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.08),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  'DIFFICULTY',
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.48),
                                    fontSize: 11,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 1.4,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                DifficultySelector(
                                  selected: state.difficulty,
                                  onSelected: (difficulty) {
                                    _guessController.clear();
                                    widget.viewModel
                                        .changeDifficulty(difficulty);
                                  },
                                ),
                                const SizedBox(height: 16),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 14,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF0C1020),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'Number range',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Semantics(
                                        label: 'Number range $rangeText',
                                        child: Text(
                                          rangeText,
                                          style: const TextStyle(
                                            color: Color(0xFFC4B5FD),
                                            fontWeight: FontWeight.w900,
                                            fontSize: 18,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),
                          AttemptsIndicator(
                            remaining: state.remainingAttempts,
                            used: state.attemptsUsed,
                            maximum: state.difficulty.maxAttempts,
                          ),
                          const SizedBox(height: 14),
                          GuessInput(
                            controller: _guessController,
                            enabled: !state.isGameEnded,
                            validationMessage: state.validationMessage,
                            onChanged: widget.viewModel.updateInput,
                          ),
                          const SizedBox(height: 12),
                          FilledButton(
                            onPressed: widget.viewModel.canSubmitGuess
                                ? () {
                                    FocusScope.of(context).unfocus();
                                    widget.viewModel.submitGuess();
                                  }
                                : null,
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.send_rounded),
                                SizedBox(width: 8),
                                Text('Guess'),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),
                          FeedbackMessage(
                            message: state.feedback,
                            type: state.feedbackType,
                          ),
                          const SizedBox(height: 14),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFF151B2B),
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.08),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                GuessHistory(
                                  guesses: state.previousGuesses,
                                ),
                                if (state.isGameEnded) ...[
                                  const SizedBox(height: 16),
                                  OutlinedButton.icon(
                                    onPressed: _restartGame,
                                    icon: const Icon(Icons.refresh_rounded),
                                    label: const Text('Play Again'),
                                    style: OutlinedButton.styleFrom(
                                      minimumSize: const Size(48, 52),
                                      side: const BorderSide(
                                        color: Color(0xFF8B5CF6),
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextButton.icon(
                            onPressed: _restartGame,
                            icon: const Icon(Icons.restart_alt_rounded),
                            label: const Text('Restart game'),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
