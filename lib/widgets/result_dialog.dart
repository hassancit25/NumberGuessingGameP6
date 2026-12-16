import 'package:material_ui/material_ui.dart';
import 'package:number_guessing_game/models/game_state.dart';

class ResultDialog extends StatelessWidget {
  const ResultDialog({
    super.key,
    required this.status,
    required this.secretNumber,
    required this.attemptsUsed,
    required this.onPlayAgain,
  });

  final GameStatus status;
  final int secretNumber;
  final int attemptsUsed;
  final VoidCallback onPlayAgain;

  @override
  Widget build(BuildContext context) {
    final won = status == GameStatus.won;
    final accent = won
        ? const Color(0xFF34D399)
        : const Color(0xFFFF5C87);
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      backgroundColor: const Color(0xFF151B2B),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.14),
                shape: BoxShape.circle,
              ),
              child: Icon(
                won ? Icons.emoji_events_rounded : Icons.sports_score_rounded,
                color: accent,
                size: 38,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              won ? 'You guessed it!' : 'Out of limit',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              won
                  ? 'You found $secretNumber in $attemptsUsed attempts.'
                  : 'You used all $attemptsUsed attempts. Try again! '
                        'The secret number was $secretNumber.',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.68),
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: onPlayAgain,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Play Again'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
