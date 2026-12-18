import 'entities/online_test.dart';

/// Online MCQ tests (`portalTestsContract`). The server enforces the window,
/// the deadline and one attempt; the client only reflects it.
abstract interface class TestsRepository {
  Future<TestsList> list();
  Future<StudentTest> get(String testId);
  Future<StudentTest> start(String testId);

  /// Saves one answer (`null` clears it). Called on every tap.
  Future<AnswerSaved> answer(String testId, {required String questionId, required int? option});
  Future<StudentTest> submit(String testId);
}
