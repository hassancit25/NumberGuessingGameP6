import 'package:material_ui/material_ui.dart';
import 'package:number_guessing_game/core/constants/app_constants.dart';

class GameHeader extends StatelessWidget {
  const GameHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF8B5CF6), Color(0xFF3B82F6)],
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.auto_awesome, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Guess The Number',
                style: textTheme.headlineMedium?.copyWith(
                  fontSize: 27,
                  color: Colors.white,
                ),
                semanticsLabel: 'Guess The Number',
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          AppConstants.instruction,
          style: textTheme.bodyLarge?.copyWith(
            color: Colors.white.withValues(alpha: 0.68),
          ),
        ),
      ],
    );
  }
}
