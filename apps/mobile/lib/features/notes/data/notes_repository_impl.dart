import '../domain/entities/notes.dart';
import '../domain/notes_repository.dart';
import 'notes_remote_data_source.dart';

class NotesRepositoryImpl implements NotesRepository {
  NotesRepositoryImpl(this._remote);
  final NotesRemoteDataSource _remote;

  @override
  Future<PortalNotes> notes({String? studentId}) => _remote.notes(studentId);

  @override
  Future<NoteOpen> open(String noteId) => _remote.open(noteId);
}
