// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'me_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MeDto _$MeDtoFromJson(Map<String, dynamic> json) => _MeDto(
  user: MeUserDto.fromJson(json['user'] as Map<String, dynamic>),
  membership: MeMembershipDto.fromJson(
    json['membership'] as Map<String, dynamic>,
  ),
  institution: MeInstitutionDto.fromJson(
    json['institution'] as Map<String, dynamic>,
  ),
  impersonation: json['impersonation'] == null
      ? null
      : MeImpersonationDto.fromJson(
          json['impersonation'] as Map<String, dynamic>,
        ),
  readOnly: json['readOnly'] as bool? ?? false,
  needs2faEnrollment: json['needs2faEnrollment'] as bool? ?? false,
  mustChangePassword: json['mustChangePassword'] as bool? ?? false,
  demoMode: json['demoMode'] as bool? ?? false,
);

Map<String, dynamic> _$MeDtoToJson(_MeDto instance) => <String, dynamic>{
  'user': instance.user.toJson(),
  'membership': instance.membership.toJson(),
  'institution': instance.institution.toJson(),
  'impersonation': instance.impersonation?.toJson(),
  'readOnly': instance.readOnly,
  'needs2faEnrollment': instance.needs2faEnrollment,
  'mustChangePassword': instance.mustChangePassword,
  'demoMode': instance.demoMode,
};

_MeUserDto _$MeUserDtoFromJson(Map<String, dynamic> json) => _MeUserDto(
  id: json['id'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  phone: json['phone'] as String?,
  initials: json['initials'] as String,
  kind: json['kind'] as String,
  twoFactorEnabled: json['twoFactorEnabled'] as bool? ?? false,
);

Map<String, dynamic> _$MeUserDtoToJson(_MeUserDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'phone': instance.phone,
      'initials': instance.initials,
      'kind': instance.kind,
      'twoFactorEnabled': instance.twoFactorEnabled,
    };

_MeMembershipDto _$MeMembershipDtoFromJson(Map<String, dynamic> json) =>
    _MeMembershipDto(
      id: json['id'] as String,
      roleKey: json['roleKey'] as String,
      roleLabel: json['roleLabel'] as String,
      scopeLabel: json['scopeLabel'] as String,
      surface: json['surface'] as String,
      permissions:
          (json['permissions'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$MeMembershipDtoToJson(_MeMembershipDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'roleKey': instance.roleKey,
      'roleLabel': instance.roleLabel,
      'scopeLabel': instance.scopeLabel,
      'surface': instance.surface,
      'permissions': instance.permissions,
    };

_MeInstitutionDto _$MeInstitutionDtoFromJson(Map<String, dynamic> json) =>
    _MeInstitutionDto(
      id: json['id'] as String,
      name: json['name'] as String,
      brandColor: json['brandColor'] as String,
    );

Map<String, dynamic> _$MeInstitutionDtoToJson(_MeInstitutionDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'brandColor': instance.brandColor,
    };

_MeImpersonationDto _$MeImpersonationDtoFromJson(Map<String, dynamic> json) =>
    _MeImpersonationDto(
      byName: json['byName'] as String,
      expiresAt: DateTime.parse(json['expiresAt'] as String),
    );

Map<String, dynamic> _$MeImpersonationDtoToJson(_MeImpersonationDto instance) =>
    <String, dynamic>{
      'byName': instance.byName,
      'expiresAt': instance.expiresAt.toIso8601String(),
    };

_DemoAccountDto _$DemoAccountDtoFromJson(Map<String, dynamic> json) =>
    _DemoAccountDto(
      email: json['email'] as String,
      name: json['name'] as String,
      roleKey: json['roleKey'] as String,
      label: json['label'] as String,
      scope: json['scope'] as String,
    );

Map<String, dynamic> _$DemoAccountDtoToJson(_DemoAccountDto instance) =>
    <String, dynamic>{
      'email': instance.email,
      'name': instance.name,
      'roleKey': instance.roleKey,
      'label': instance.label,
      'scope': instance.scope,
    };
