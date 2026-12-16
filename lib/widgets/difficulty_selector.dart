import 'package:material_ui/material_ui.dart';
import 'package:number_guessing_game/models/difficulty.dart';

class DifficultySelector extends StatelessWidget {
  const DifficultySelector({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final Difficulty selected;
  final ValueChanged<Difficulty> onSelected;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Difficulty',
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SegmentedButton<Difficulty>(
            segments: Difficulty.values
                .map(
                  (difficulty) => ButtonSegment<Difficulty>(
                    value: difficulty,
                    label: Text(difficulty.label),
                  ),
                )
                .toList(),
            selected: <Difficulty>{selected},
            showSelectedIcon: false,
            onSelectionChanged: (selection) {
              onSelected(selection.first);
            },
            style: ButtonStyle(
              visualDensity: VisualDensity.compact,
              minimumSize: WidgetStatePropertyAll(
                Size(constraints.maxWidth / 3 - 8, 48),
              ),
              side: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return const BorderSide(color: Color(0xFF8B5CF6), width: 2);
                }
                return BorderSide(color: Colors.white.withValues(alpha: 0.10));
              }),
            ),
          );
        },
      ),
    );
  }
}
