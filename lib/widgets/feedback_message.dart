import 'package:material_ui/material_ui.dart';
import 'package:number_guessing_game/models/game_state.dart';

class FeedbackMessage extends StatelessWidget {
  const FeedbackMessage({
    super.key,
    required this.message,
    required this.type,
  });

  final String message;
  final FeedbackType type;

  @override
  Widget build(BuildContext context) {
    final palette = switch (type) {
      FeedbackType.high => (
        const Color(0xFFFFA94D),
        const Color(0xFF2B2117),
        Icons.arrow_upward_rounded,
      ),
      FeedbackType.low => (
        const Color(0xFF60A5FA),
        const Color(0xFF17243A),
        Icons.arrow_downward_rounded,
      ),
      FeedbackType.won => (
        const Color(0xFF34D399),
        const Color(0xFF153128),
        Icons.celebration_rounded,
      ),
      FeedbackType.lost => (
        const Color(0xFFFF5C87),
        const Color(0xFF351827),
        Icons.flag_rounded,
      ),
      FeedbackType.neutral => (
        const Color(0xFFC4B5FD),
        const Color(0xFF1D1A32),
        Icons.sports_esports_rounded,
      ),
    };

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: ScaleTransition(scale: animation, child: child),
      ),
      child: Semantics(
        key: ValueKey('${type.name}:$message'),
        liveRegion: true,
        label: message,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: palette.$2,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: palette.$1.withValues(alpha: 0.35)),
          ),
          child: Row(
            children: [
              Icon(palette.$3, color: palette.$1),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  message,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
