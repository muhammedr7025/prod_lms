import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../children/presentation/providers/children_providers.dart';
import '../../data/marks_remote_data_source.dart';
import '../../data/marks_repository_impl.dart';
import '../../domain/entities/marks.dart';
import '../../domain/marks_repository.dart';

part 'marks_providers.g.dart';

@Riverpod(keepAlive: true)
MarksRepository marksRepository(Ref ref) => MarksRepositoryImpl(MarksRemoteDataSource(ref.watch(apiClientProvider)));

@riverpod
Future<PortalMarks> portalMarks(Ref ref) async {
  final studentId = await ref.watch(activeStudentIdProvider.future);
  return ref.watch(marksRepositoryProvider).marks(studentId: studentId);
}
