import 'package:exatech_portal/features/auth/data/auth_repository_impl.dart';
import 'package:exatech_portal/features/auth/data/dtos/me_dto.dart';
import 'package:exatech_portal/features/auth/domain/entities/app_user.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fixtures.dart';

void main() {
  test('a student account opens the student portal', () {
    final user = AuthRepositoryImpl.mapMe(MeDto.fromJson(fixture('me')));
    expect(user.role, PortalRole.student);
    expect(user.firstName, 'Anjali');
    expect(user.scopeLabel, 'DM-A');
  });

  test('a parent account opens the parent portal', () {
    final user = AuthRepositoryImpl.mapMe(MeDto.fromJson(fixture('me_parent')));
    expect(user.role, PortalRole.parent);
    expect(user.scopeLabel, '2 children');
  });

  test('staff accounts are refused with a clear message', () {
    final json = fixture('me');
    json['membership'] = {...json['membership'] as Map<String, dynamic>, 'roleKey': 'finance', 'roleLabel': 'Finance'};
    expect(
      () => AuthRepositoryImpl.mapMe(MeDto.fromJson(json)),
      throwsA(isA<UnsupportedRoleException>().having((e) => e.message, 'message', contains('web app'))),
    );
  });

  test('the forced password flag carries over', () {
    final json = {...fixture('me'), 'mustChangePassword': true};
    expect(AuthRepositoryImpl.mapMe(MeDto.fromJson(json)).mustChangePassword, isTrue);
  });
}
