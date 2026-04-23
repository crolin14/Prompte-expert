class PromptScoringService {
  static const double baseScore = 50.0;
  static const double maxScore = 100.0;

  static double calculateScore(String prompt, String jobType) {
    double score = baseScore;
    if (prompt.length > 50) score += 10;
    if (prompt.length > 100) score += 10;
    return score.clamp(0.0, maxScore);
  }
}