import 'entities/attendance.dart';

abstract interface class AttendanceRepository {
  Future<PortalAttendance> attendance({String? studentId});
}
