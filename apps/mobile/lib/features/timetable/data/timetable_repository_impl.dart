import '../domain/entities/timetable.dart';
import '../domain/timetable_repository.dart';
import 'timetable_remote_data_source.dart';

class TimetableRepositoryImpl implements TimetableRepository {
  TimetableRepositoryImpl(this._remote);
  final TimetableRemoteDataSource _remote;

  @override
  Future<PortalTimetable> week({String? studentId, String? week}) => _remote.week(studentId, week);
}
