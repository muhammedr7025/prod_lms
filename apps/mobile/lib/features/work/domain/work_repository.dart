import 'entities/work.dart';

abstract interface class WorkRepository {
  Future<PortalWork> work();

  /// Stores a file for a submission (validated by the server by content).
  Future<UploadedFile> upload({required List<int> bytes, required String filename});

  /// Submits text and/or an uploaded file; returns the updated item.
  Future<WorkItem> submit(String workId, {String? text, String? fileId});
}
