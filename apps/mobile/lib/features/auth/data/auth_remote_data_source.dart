import '../../../core/network/api_client.dart';
import '../../../core/network/api_paths.dart';
import 'dtos/me_dto.dart';

/// HTTP calls for authentication. Better Auth sets/clears the session cookie
/// in its responses; the cookie interceptor stores it.
class AuthRemoteDataSource {
  AuthRemoteDataSource(this._api);
  final ApiClient _api;

  Future<MeDto> me() => _api.get(ApiPaths.me, (j) => MeDto.fromJson(asJson(j)));

  Future<void> passwordLogin(String identifier, String password) =>
      _api.post(ApiPaths.passwordLogin, ignoreBody, body: {'identifier': identifier, 'password': password});

  Future<void> demoLogin(String email) => _api.post(ApiPaths.demoLogin, ignoreBody, body: {'email': email});

  Future<void> sendOtp(String phone) => _api.post(ApiPaths.sendOtp, ignoreBody, body: {'phoneNumber': phone});

  Future<void> verifyOtp(String phone, String code) => _api.post(ApiPaths.verifyOtp, ignoreBody, body: {'phoneNumber': phone, 'code': code});

  Future<void> changePassword(String current, String next) =>
      _api.post(ApiPaths.changePassword, ignoreBody, body: {'currentPassword': current, 'newPassword': next});

  Future<void> verifyTwoFactor(String code) => _api.post(ApiPaths.twoFactorVerify, ignoreBody, body: {'code': code});

  Future<void> signOut() => _api.post(ApiPaths.signOut, ignoreBody);

  Future<bool> serverDemoMode() => _api.get(ApiPaths.publicConfig, (j) => asJson(j)['demoMode'] == true);

  Future<List<DemoAccountDto>> demoAccounts() =>
      _api.get(ApiPaths.devAccounts, (j) => (j! as List<Object?>).map((e) => DemoAccountDto.fromJson(asJson(e))).toList());
}
