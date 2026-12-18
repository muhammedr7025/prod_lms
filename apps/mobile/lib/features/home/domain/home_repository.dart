import 'entities/portal_home.dart';

/// Part of day for a PTM request (`PTM_PARTS`).
enum PtmPart {
  morning('morning', 'Morning', '9–12'),
  afternoon('afternoon', 'Afternoon', '12–4'),
  evening('evening', 'Evening', '4–6');

  const PtmPart(this.wire, this.label, this.hours);
  final String wire;
  final String label;
  final String hours;
}

abstract interface class HomeRepository {
  Future<PortalHome> home({String? studentId});

  /// QR self check-in with the teacher's rotating code.
  Future<CheckInResult> checkIn(String code);

  /// Parent → class teacher (moderated).
  Future<PortalRequestAck> messageTeacher({required String studentId, required String body});

  Future<PortalRequestAck> requestPtm({required String studentId, required String date, required PtmPart part, String? note});
}
