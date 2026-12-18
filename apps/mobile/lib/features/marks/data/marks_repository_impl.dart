import '../domain/entities/marks.dart';
import '../domain/marks_repository.dart';
import 'marks_remote_data_source.dart';

class MarksRepositoryImpl implements MarksRepository {
  MarksRepositoryImpl(this._remote);
  final MarksRemoteDataSource _remote;

  @override
  Future<PortalMarks> marks({String? studentId}) => _remote.marks(studentId);
}
