import '../../../core/network/api_client.dart';
import '../../../core/network/api_paths.dart';
import '../domain/entities/timetable.dart';

class TimetableRemoteDataSource {
  TimetableRemoteDataSource(this._api);
  final ApiClient _api;

  Future<PortalTimetable> week(String? studentId, String? week) =>
      _api.get(ApiPaths.timetable, (j) => PortalTimetable.fromJson(asJson(j)), query: {'studentId': studentId, 'week': week});
}
