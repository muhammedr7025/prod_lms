import '../../../core/network/api_client.dart';
import '../../../core/network/api_paths.dart';
import '../domain/entities/marks.dart';

class MarksRemoteDataSource {
  MarksRemoteDataSource(this._api);
  final ApiClient _api;

  Future<PortalMarks> marks(String? studentId) => _api.get(ApiPaths.marks, (j) => PortalMarks.fromJson(asJson(j)), query: {'studentId': studentId});
}
