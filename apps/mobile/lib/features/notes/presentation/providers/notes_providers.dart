import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../children/presentation/providers/children_providers.dart';
import '../../data/notes_remote_data_source.dart';
import '../../data/notes_repository_impl.dart';
import '../../domain/entities/notes.dart';
import '../../domain/notes_repository.dart';

part 'notes_providers.g.dart';

@Riverpod(keepAlive: true)
NotesRepository notesRepository(Ref ref) => NotesRepositoryImpl(NotesRemoteDataSource(ref.watch(apiClientProvider)));

@riverpod
Future<PortalNotes> portalNotes(Ref ref) async {
  final studentId = await ref.watch(activeStudentIdProvider.future);
  return ref.watch(notesRepositoryProvider).notes(studentId: studentId);
}
