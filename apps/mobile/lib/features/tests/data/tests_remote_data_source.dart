import '../../../core/network/api_client.dart';
import '../../../core/network/api_paths.dart';
import '../domain/entities/online_test.dart';

class TestsRemoteDataSource {
  TestsRemoteDataSource(this._api);
  final ApiClient _api;

  Future<TestsList> list() => _api.get(ApiPaths.tests, (j) => TestsList.fromJson(asJson(j)));
  Future<StudentTest> get(String id) => _api.get(ApiPaths.test(id), _test);
  Future<StudentTest> start(String id) => _api.post(ApiPaths.testStart(id), _test);
  Future<AnswerSaved> answer(String id, String questionId, int? option) =>
      _api.put(ApiPaths.testAnswers(id), (j) => AnswerSaved.fromJson(asJson(j)), body: {'questionId': questionId, 'option': option});
  Future<StudentTest> submit(String id) => _api.post(ApiPaths.testSubmit(id), _test);

  static StudentTest _test(Object? j) => StudentTest.fromJson(asJson(j));
}
