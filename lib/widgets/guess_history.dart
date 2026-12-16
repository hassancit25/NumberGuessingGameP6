import 'package:material_ui/material_ui.dart';

class GuessHistory extends StatelessWidget {
  const GuessHistory({
    super.key,
    required this.guesses,
  });

  final List<int> guesses;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Previous guesses',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 10),
        if (guesses.isEmpty)
          Text(
            'No guesses yet',
            style: TextStyle(color: Colors.white.withValues(alpha: 0.45)),
          )
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: guesses
                .map(
                  (guess) => Chip(
                    label: Text(
                      '$guess',
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    backgroundColor: const Color(0xFF20283A),
                    side: BorderSide(
                      color: Colors.white.withValues(alpha: 0.08),
                    ),
                  ),
                )
                .toList(),
          ),
      ],
    );
  }
}
