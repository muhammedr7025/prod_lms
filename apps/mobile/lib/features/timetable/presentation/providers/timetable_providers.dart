import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../children/presentation/providers/children_providers.dart';
import '../../data/timetable_remote_data_source.dart';
import '../../data/timetable_repository_impl.dart';
import '../../domain/entities/timetable.dart';
import '../../domain/timetable_repository.dart';

part 'timetable_providers.g.dart';

@Riverpod(keepAlive: true)
TimetableRepository timetableRepository(Ref ref) => TimetableRepositoryImpl(TimetableRemoteDataSource(ref.watch(apiClientProvider)));

/// A week of the timetable; `week == null` is the current week.
@riverpod
Future<PortalTimetable> portalTimetable(Ref ref, {String? week}) async {
  final studentId = await ref.watch(activeStudentIdProvider.future);
  return ref.watch(timetableRepositoryProvider).week(studentId: studentId, week: week);
}
