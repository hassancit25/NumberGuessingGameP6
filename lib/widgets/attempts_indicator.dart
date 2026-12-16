import 'package:material_ui/material_ui.dart';

class AttemptsIndicator extends StatelessWidget {
  const AttemptsIndicator({
    super.key,
    required this.remaining,
    required this.used,
    required this.maximum,
  });

  final int remaining;
  final int used;
  final int maximum;

  @override
  Widget build(BuildContext context) {
    final progress = used / maximum;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF151B2B),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Attempts',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              Semantics(
                label: '$remaining attempts remaining',
                child: Text(
                  '$remaining remaining',
                  style: const TextStyle(
                    color: Color(0xFFC4B5FD),
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: 1 - progress,
              minHeight: 8,
              backgroundColor: Colors.white.withValues(alpha: 0.08),
              color: remaining <= 2
                  ? const Color(0xFFFF5C87)
                  : const Color(0xFF8B5CF6),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '$used of $maximum used',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.55),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
