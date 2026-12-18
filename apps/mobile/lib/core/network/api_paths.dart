/// API paths, mirroring `packages/contracts` (`portalContract`, `portalTestsContract`,
/// `paymentsContract`, `commsContract`, `checkinContract`, `coreContract`,
/// `notificationsContract`, `AUTH_PATHS`). Keep in sync with the contracts.
abstract final class ApiPaths {
  // core
  static const me = '/api/me';
  static const publicConfig = '/api/public/config';
  static const devAccounts = '/api/dev/accounts';
  static const notifications = '/api/notifications';
  static const notificationsReadAll = '/api/notifications/read-all';
  static String notificationRead(String id) => '/api/notifications/${_e(id)}/read';
  static const files = '/api/files';
  static const twoFactorVerify = '/api/2fa/verify';

  // auth (Better Auth)
  static const passwordLogin = '/api/auth/exa/password-login';
  static const demoLogin = '/api/auth/exa/demo-login';
  static const changePassword = '/api/auth/change-password';
  static const sendOtp = '/api/auth/phone-number/send-otp';
  static const verifyOtp = '/api/auth/phone-number/verify';
  static const signOut = '/api/auth/sign-out';

  // portal
  static const children = '/api/portal/children';
  static const home = '/api/portal/home';
  static const timetable = '/api/portal/timetable';
  static const notes = '/api/portal/notes';
  static String openNote(String id) => '/api/portal/notes/${_e(id)}/open';
  static const work = '/api/portal/work';
  static String submitWork(String id) => '/api/portal/work/${_e(id)}/submit';
  static const marks = '/api/portal/marks';
  static const fees = '/api/portal/fees';
  static const attendance = '/api/portal/attendance';
  static const alerts = '/api/portal/alerts';
  static const messages = '/api/portal/messages';
  static const ptm = '/api/portal/ptm';
  static const checkin = '/api/portal/checkin';

  // online tests
  static const tests = '/api/portal/tests';
  static String test(String id) => '/api/portal/tests/${_e(id)}';
  static String testStart(String id) => '/api/portal/tests/${_e(id)}/start';
  static String testAnswers(String id) => '/api/portal/tests/${_e(id)}/answers';
  static String testSubmit(String id) => '/api/portal/tests/${_e(id)}/submit';

  // payments
  static const paymentOrders = '/api/portal/payments/orders';
  static String paymentOrder(String id) => '/api/portal/payments/orders/${_e(id)}';
  static String paymentSandbox(String id) => '/api/portal/payments/orders/${_e(id)}/sandbox';

  // announcements
  static const announcementsFeed = '/api/comms/announcements/feed';
  static String announcementRead(String id) => '/api/comms/announcements/${_e(id)}/read';
  static String announcementAck(String id) => '/api/comms/announcements/${_e(id)}/ack';

  static String _e(String s) => Uri.encodeComponent(s);
}
