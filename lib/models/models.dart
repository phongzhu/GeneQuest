class Lesson {
  const Lesson(
    this.title,
    this.description,
    this.difficulty,
    this.minutes,
    this.progress,
    this.content,
  );
  final String title, description, difficulty, content;
  final int minutes;
  final double progress;
}

class QuizQuestion {
  const QuizQuestion(
    this.question,
    this.options,
    this.answer,
    this.explanation,
  );
  final String question, answer, explanation;
  final List<String> options;
}

class QuizActivity {
  QuizActivity({required this.title, required this.questions});
  String title;
  final List<QuizQuestion> questions;
}

class LessonSection {
  const LessonSection(this.title, this.content, {this.example});
  final String title;
  final String content;
  final String? example;
}

enum SimulationKind { basic, abo, condition }

class PunnettResult {
  const PunnettResult(this.cells, this.genotypes, this.phenotypes);
  final List<String> cells;
  final Map<String, int> genotypes, phenotypes;
}
