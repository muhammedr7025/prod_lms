import 'package:freezed_annotation/freezed_annotation.dart';

part 'me_dto.freezed.dart';
part 'me_dto.g.dart';

/// `GET /api/me` (`zMe` in packages/contracts/src/modules/core.ts). Only the
/// fields the portal app uses are required; the rest are tolerated.
@freezed
abstract class MeDto with _$MeDto {
  const factory MeDto({
    required MeUserDto user,
    required MeMembershipDto membership,
    required MeInstitutionDto institution,
    MeImpersonationDto? impersonation,
    @Default(false) bool readOnly,
    @Default(false) bool needs2faEnrollment,
    @Default(false) bool mustChangePassword,
    @Default(false) bool demoMode,
  }) = _MeDto;

  factory MeDto.fromJson(Map<String, dynamic> json) => _$MeDtoFromJson(json);
}

@freezed
abstract class MeUserDto with _$MeUserDto {
  const factory MeUserDto({
    required String id,
    required String name,
    required String email,
    String? phone,
    required String initials,
    /// staff | student | guardian
    required String kind,
    @Default(false) bool twoFactorEnabled,
  }) = _MeUserDto;

  factory MeUserDto.fromJson(Map<String, dynamic> json) => _$MeUserDtoFromJson(json);
}

@freezed
abstract class MeMembershipDto with _$MeMembershipDto {
  const factory MeMembershipDto({
    required String id,
    /// student | parent | teacher | …
    required String roleKey,
    required String roleLabel,
    required String scopeLabel,
    /// staff | portal
    required String surface,
    @Default(<String>[]) List<String> permissions,
  }) = _MeMembershipDto;

  factory MeMembershipDto.fromJson(Map<String, dynamic> json) => _$MeMembershipDtoFromJson(json);
}

@freezed
abstract class MeInstitutionDto with _$MeInstitutionDto {
  const factory MeInstitutionDto({required String id, required String name, required String brandColor}) = _MeInstitutionDto;

  factory MeInstitutionDto.fromJson(Map<String, dynamic> json) => _$MeInstitutionDtoFromJson(json);
}

@freezed
abstract class MeImpersonationDto with _$MeImpersonationDto {
  const factory MeImpersonationDto({required String byName, required DateTime expiresAt}) = _MeImpersonationDto;

  factory MeImpersonationDto.fromJson(Map<String, dynamic> json) => _$MeImpersonationDtoFromJson(json);
}

/// `GET /api/dev/accounts` (DEMO_MODE only).
@freezed
abstract class DemoAccountDto with _$DemoAccountDto {
  const factory DemoAccountDto({required String email, required String name, required String roleKey, required String label, required String scope}) = _DemoAccountDto;

  factory DemoAccountDto.fromJson(Map<String, dynamic> json) => _$DemoAccountDtoFromJson(json);
}
