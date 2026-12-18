import 'entities/timetable.dart';

abstract interface class TimetableRepository {
  /// The week containing [week] (any date, `YYYY-MM-DD`), or the current week.
  Future<PortalTimetable> week({String? studentId, String? week});
}
