import '../domain/entities/online_test.dart';
import '../domain/tests_repository.dart';
import 'tests_remote_data_source.dart';

class TestsRepositoryImpl implements TestsRepository {
  TestsRepositoryImpl(this._remote);
  final TestsRemoteDataSource _remote;

  @override
  Future<TestsList> list() => _remote.list();

  @override
  Future<StudentTest> get(String testId) => _remote.get(testId);

  @override
  Future<StudentTest> start(String testId) => _remote.start(testId);

  @override
  Future<AnswerSaved> answer(String testId, {required String questionId, required int? option}) => _remote.answer(testId, questionId, option);

  @override
  Future<StudentTest> submit(String testId) => _remote.submit(testId);
}
