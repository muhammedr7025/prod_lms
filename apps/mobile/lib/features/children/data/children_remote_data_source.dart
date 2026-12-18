import '../../../core/network/api_client.dart';
import '../../../core/network/api_paths.dart';
import '../domain/entities/portal_child.dart';

class ChildrenRemoteDataSource {
  ChildrenRemoteDataSource(this._api);
  final ApiClient _api;

  Future<List<PortalChild>> children() => _api.get(
        ApiPaths.children,
        (j) => (asJson(j)['items']! as List<Object?>).map((e) => PortalChild.fromJson(asJson(e))).toList(),
      );
}
