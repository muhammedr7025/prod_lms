/// Route paths. Portal paths match the web app's (`/student/…`, `/parent/…`)
/// so links in notifications and alerts open the same screen in the app.
abstract final class Routes {
  static const splash = '/splash';
  static const signIn = '/sign-in';
  static const forcedPassword = '/password';
  static const twoFactor = '/two-factor';
  static const changePassword = '/account/password';
  static const notifications = '/notifications';

  static const student = '/student';
  static const studentTimetable = '/student/timetable';
  static const studentNotes = '/student/notes';
  static const studentWork = '/student/work';
  static const studentTests = '/student/tests';
  static String studentTest(String id) => '/student/tests/$id';
  static const studentMarks = '/student/marks';
  static const studentFees = '/student/fees';

  static const parent = '/parent';
  static const parentAttendance = '/parent/attendance';
  static const parentMarks = '/parent/marks';
  static const parentFees = '/parent/fees';
  static const parentAlerts = '/parent/alerts';

  /// Screens reachable without a session.
  static const public = {splash, signIn};

  /// Gate screens a signed-in person may be held on.
  static const gates = {forcedPassword, twoFactor};
}
