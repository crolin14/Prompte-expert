class PromptValidationService {
  static bool isValid(String prompt) {
    return prompt.isNotEmpty && prompt.length > 10;
  }
}