import '../../../core/network/api_client.dart';
import '../../../core/network/api_paths.dart';
import '../domain/entities/notes.dart';

class NotesRemoteDataSource {
  NotesRemoteDataSource(this._api);
  final ApiClient _api;

  Future<PortalNotes> notes(String? studentId) => _api.get(ApiPaths.notes, (j) => PortalNotes.fromJson(asJson(j)), query: {'studentId': studentId});
  Future<NoteOpen> open(String id) => _api.post(ApiPaths.openNote(id), (j) => NoteOpen.fromJson(asJson(j)));
}
