import 'entities/notes.dart';

abstract interface class NotesRepository {
  Future<PortalNotes> notes({String? studentId});

  /// Re-checks access on the server and returns a short-lived signed URL.
  Future<NoteOpen> open(String noteId);
}
