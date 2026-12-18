import 'entities/marks.dart';

abstract interface class MarksRepository {
  Future<PortalMarks> marks({String? studentId});
}
