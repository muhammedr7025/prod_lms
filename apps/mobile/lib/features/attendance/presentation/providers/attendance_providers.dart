import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../children/presentation/providers/children_providers.dart';
import '../../data/attendance_remote_data_source.dart';
import '../../data/attendance_repository_impl.dart';
import '../../domain/attendance_repository.dart';
import '../../domain/entities/attendance.dart';

part 'attendance_providers.g.dart';

@Riverpod(keepAlive: true)
AttendanceRepository attendanceRepository(Ref ref) => AttendanceRepositoryImpl(AttendanceRemoteDataSource(ref.watch(apiClientProvider)));

@riverpod
Future<PortalAttendance> portalAttendance(Ref ref) async {
  final studentId = await ref.watch(activeStudentIdProvider.future);
  return ref.watch(attendanceRepositoryProvider).attendance(studentId: studentId);
}
