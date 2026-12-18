import '../../../core/network/api_client.dart';
import '../../../core/network/api_paths.dart';
import '../domain/entities/work.dart';

class WorkRemoteDataSource {
  WorkRemoteDataSource(this._api);
  final ApiClient _api;

  Future<PortalWork> work() => _api.get(ApiPaths.work, (j) => PortalWork.fromJson(asJson(j)));

  Future<UploadedFile> upload(List<int> bytes, String filename) =>
      _api.upload(ApiPaths.files, (j) => UploadedFile.fromJson(asJson(j)), bytes: bytes, filename: filename, query: {'purpose': 'submission'});

  Future<WorkItem> submit(String id, Map<String, Object?> body) => _api.post(ApiPaths.submitWork(id), (j) => WorkItem.fromJson(asJson(j)), body: body);
}
