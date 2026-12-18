import '../domain/attendance_repository.dart';
import '../domain/entities/attendance.dart';
import 'attendance_remote_data_source.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {
  AttendanceRepositoryImpl(this._remote);
  final AttendanceRemoteDataSource _remote;

  @override
  Future<PortalAttendance> attendance({String? studentId}) => _remote.attendance(studentId);
}
