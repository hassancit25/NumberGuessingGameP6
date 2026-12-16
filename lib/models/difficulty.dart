enum Difficulty {
  easy('Easy', 1, 50, 5),
  medium('Medium', 1, 100, 5),
  hard('Hard', 1, 200, 5);

  const Difficulty(this.label, this.min, this.max, this.maxAttempts);

  final String label;
  final int min;
  final int max;
  final int maxAttempts;
}
