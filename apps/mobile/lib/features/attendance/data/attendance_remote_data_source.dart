import '../../../core/network/api_client.dart';
import '../../../core/network/api_paths.dart';
import '../domain/entities/attendance.dart';

class AttendanceRemoteDataSource {
  AttendanceRemoteDataSource(this._api);
  final ApiClient _api;

  Future<PortalAttendance> attendance(String? studentId) =>
      _api.get(ApiPaths.attendance, (j) => PortalAttendance.fromJson(asJson(j)), query: {'studentId': studentId});
}
