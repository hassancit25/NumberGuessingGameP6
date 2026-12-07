enum Difficulty {
  easy('Easy', 1, 50, 10),
  medium('Medium', 1, 100, 7),
  hard('Hard', 1, 200, 5);

  const Difficulty(this.label, this.min, this.max, this.maxAttempts);

  final String label;
  final int min;
  final int max;
  final int maxAttempts;
}
