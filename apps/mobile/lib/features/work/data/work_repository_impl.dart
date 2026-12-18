import '../domain/entities/work.dart';
import '../domain/work_repository.dart';
import 'work_remote_data_source.dart';

class WorkRepositoryImpl implements WorkRepository {
  WorkRepositoryImpl(this._remote);
  final WorkRemoteDataSource _remote;

  @override
  Future<PortalWork> work() => _remote.work();

  @override
  Future<UploadedFile> upload({required List<int> bytes, required String filename}) => _remote.upload(bytes, filename);

  @override
  Future<WorkItem> submit(String workId, {String? text, String? fileId}) {
    final t = text?.trim();
    return _remote.submit(workId, {if (t != null && t.isNotEmpty) 'text': t, 'fileId': ?fileId});
  }
}
