import '../../../core/storage/key_value_store.dart';
import '../domain/children_repository.dart';
import '../domain/entities/portal_child.dart';
import 'children_remote_data_source.dart';

class ChildrenRepositoryImpl implements ChildrenRepository {
  ChildrenRepositoryImpl(this._remote, this._store);
  final ChildrenRemoteDataSource _remote;
  final KeyValueStore _store;

  static String _key(String userId) => 'exa.portal.child.$userId';

  @override
  Future<List<PortalChild>> children() => _remote.children();

  @override
  Future<String?> rememberedChildId(String userId) => _store.read(_key(userId));

  @override
  Future<void> rememberChild(String userId, String studentId) => _store.write(_key(userId), studentId);
}
