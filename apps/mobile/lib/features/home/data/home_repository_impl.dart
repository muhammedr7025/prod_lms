import '../domain/entities/portal_home.dart';
import '../domain/home_repository.dart';
import 'home_remote_data_source.dart';

class HomeRepositoryImpl implements HomeRepository {
  HomeRepositoryImpl(this._remote);
  final HomeRemoteDataSource _remote;

  @override
  Future<PortalHome> home({String? studentId}) => _remote.home(studentId);

  @override
  Future<CheckInResult> checkIn(String code) => _remote.checkIn(code.trim().toUpperCase());

  @override
  Future<PortalRequestAck> messageTeacher({required String studentId, required String body}) =>
      _remote.message({'studentId': studentId, 'body': body.trim()});

  @override
  Future<PortalRequestAck> requestPtm({required String studentId, required String date, required PtmPart part, String? note}) {
    final n = note?.trim();
    return _remote.ptm({'studentId': studentId, 'date': date, 'part': part.wire, if (n != null && n.isNotEmpty) 'note': n});
  }
}
