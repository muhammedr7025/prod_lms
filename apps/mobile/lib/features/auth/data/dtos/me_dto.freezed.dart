// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'me_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MeDto {

 MeUserDto get user; MeMembershipDto get membership; MeInstitutionDto get institution; MeImpersonationDto? get impersonation; bool get readOnly; bool get needs2faEnrollment; bool get mustChangePassword; bool get demoMode;
/// Create a copy of MeDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeDtoCopyWith<MeDto> get copyWith => _$MeDtoCopyWithImpl<MeDto>(this as MeDto, _$identity);

  /// Serializes this MeDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeDto&&(identical(other.user, _this.user) || other.user == _this.user)&&(identical(other.membership, _this.membership) || other.membership == _this.membership)&&(identical(other.institution, _this.institution) || other.institution == _this.institution)&&(identical(other.impersonation, _this.impersonation) || other.impersonation == _this.impersonation)&&(identical(other.readOnly, _this.readOnly) || other.readOnly == _this.readOnly)&&(identical(other.needs2faEnrollment, _this.needs2faEnrollment) || other.needs2faEnrollment == _this.needs2faEnrollment)&&(identical(other.mustChangePassword, _this.mustChangePassword) || other.mustChangePassword == _this.mustChangePassword)&&(identical(other.demoMode, _this.demoMode) || other.demoMode == _this.demoMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeDto;
  return Object.hash(runtimeType,_this.user,_this.membership,_this.institution,_this.impersonation,_this.readOnly,_this.needs2faEnrollment,_this.mustChangePassword,_this.demoMode);
}

@override
String toString() {
  final _this = this as MeDto;
  return 'MeDto(user: ${_this.user}, membership: ${_this.membership}, institution: ${_this.institution}, impersonation: ${_this.impersonation}, readOnly: ${_this.readOnly}, needs2faEnrollment: ${_this.needs2faEnrollment}, mustChangePassword: ${_this.mustChangePassword}, demoMode: ${_this.demoMode})';
}


}

/// @nodoc
abstract mixin class $MeDtoCopyWith<$Res>  {
  factory $MeDtoCopyWith(MeDto value, $Res Function(MeDto) _then) = _$MeDtoCopyWithImpl;
@useResult
$Res call({
 MeUserDto user, MeMembershipDto membership, MeInstitutionDto institution, MeImpersonationDto? impersonation, bool readOnly, bool needs2faEnrollment, bool mustChangePassword, bool demoMode
});


$MeUserDtoCopyWith<$Res> get user;$MeMembershipDtoCopyWith<$Res> get membership;$MeInstitutionDtoCopyWith<$Res> get institution;$MeImpersonationDtoCopyWith<$Res>? get impersonation;

}
/// @nodoc
class _$MeDtoCopyWithImpl<$Res>
    implements $MeDtoCopyWith<$Res> {
  _$MeDtoCopyWithImpl(this._self, this._then);

  final MeDto _self;
  final $Res Function(MeDto) _then;

/// Create a copy of MeDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = null,Object? membership = null,Object? institution = null,Object? impersonation = freezed,Object? readOnly = null,Object? needs2faEnrollment = null,Object? mustChangePassword = null,Object? demoMode = null,}) {
  return _then(MeDto(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as MeUserDto,membership: null == membership ? _self.membership : membership // ignore: cast_nullable_to_non_nullable
as MeMembershipDto,institution: null == institution ? _self.institution : institution // ignore: cast_nullable_to_non_nullable
as MeInstitutionDto,impersonation: freezed == impersonation ? _self.impersonation : impersonation // ignore: cast_nullable_to_non_nullable
as MeImpersonationDto?,readOnly: null == readOnly ? _self.readOnly : readOnly // ignore: cast_nullable_to_non_nullable
as bool,needs2faEnrollment: null == needs2faEnrollment ? _self.needs2faEnrollment : needs2faEnrollment // ignore: cast_nullable_to_non_nullable
as bool,mustChangePassword: null == mustChangePassword ? _self.mustChangePassword : mustChangePassword // ignore: cast_nullable_to_non_nullable
as bool,demoMode: null == demoMode ? _self.demoMode : demoMode // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of MeDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MeUserDtoCopyWith<$Res> get user {
  
  return $MeUserDtoCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of MeDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MeMembershipDtoCopyWith<$Res> get membership {
  
  return $MeMembershipDtoCopyWith<$Res>(_self.membership, (value) {
    return _then(_self.copyWith(membership: value));
  });
}/// Create a copy of MeDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MeInstitutionDtoCopyWith<$Res> get institution {
  
  return $MeInstitutionDtoCopyWith<$Res>(_self.institution, (value) {
    return _then(_self.copyWith(institution: value));
  });
}/// Create a copy of MeDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MeImpersonationDtoCopyWith<$Res>? get impersonation {
    if (_self.impersonation == null) {
    return null;
  }

  return $MeImpersonationDtoCopyWith<$Res>(_self.impersonation!, (value) {
    return _then(_self.copyWith(impersonation: value));
  });
}
}


/// Adds pattern-matching-related methods to [MeDto].
extension MeDtoPatterns on MeDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeDto value)  $default,){
final _that = this;
switch (_that) {
case _MeDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeDto value)?  $default,){
final _that = this;
switch (_that) {
case _MeDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MeUserDto user,  MeMembershipDto membership,  MeInstitutionDto institution,  MeImpersonationDto? impersonation,  bool readOnly,  bool needs2faEnrollment,  bool mustChangePassword,  bool demoMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeDto() when $default != null:
return $default(_that.user,_that.membership,_that.institution,_that.impersonation,_that.readOnly,_that.needs2faEnrollment,_that.mustChangePassword,_that.demoMode);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MeUserDto user,  MeMembershipDto membership,  MeInstitutionDto institution,  MeImpersonationDto? impersonation,  bool readOnly,  bool needs2faEnrollment,  bool mustChangePassword,  bool demoMode)  $default,) {final _that = this;
switch (_that) {
case _MeDto():
return $default(_that.user,_that.membership,_that.institution,_that.impersonation,_that.readOnly,_that.needs2faEnrollment,_that.mustChangePassword,_that.demoMode);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MeUserDto user,  MeMembershipDto membership,  MeInstitutionDto institution,  MeImpersonationDto? impersonation,  bool readOnly,  bool needs2faEnrollment,  bool mustChangePassword,  bool demoMode)?  $default,) {final _that = this;
switch (_that) {
case _MeDto() when $default != null:
return $default(_that.user,_that.membership,_that.institution,_that.impersonation,_that.readOnly,_that.needs2faEnrollment,_that.mustChangePassword,_that.demoMode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeDto implements MeDto {
  const _MeDto({required this.user, required this.membership, required this.institution, this.impersonation, this.readOnly = false, this.needs2faEnrollment = false, this.mustChangePassword = false, this.demoMode = false});
  factory _MeDto.fromJson(Map<String, dynamic> json) => _$MeDtoFromJson(json);

@override final  MeUserDto user;
@override final  MeMembershipDto membership;
@override final  MeInstitutionDto institution;
@override final  MeImpersonationDto? impersonation;
@override@JsonKey() final  bool readOnly;
@override@JsonKey() final  bool needs2faEnrollment;
@override@JsonKey() final  bool mustChangePassword;
@override@JsonKey() final  bool demoMode;

/// Create a copy of MeDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeDtoCopyWith<_MeDto> get copyWith => __$MeDtoCopyWithImpl<_MeDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeDto&&(identical(other.user, user) || other.user == user)&&(identical(other.membership, membership) || other.membership == membership)&&(identical(other.institution, institution) || other.institution == institution)&&(identical(other.impersonation, impersonation) || other.impersonation == impersonation)&&(identical(other.readOnly, readOnly) || other.readOnly == readOnly)&&(identical(other.needs2faEnrollment, needs2faEnrollment) || other.needs2faEnrollment == needs2faEnrollment)&&(identical(other.mustChangePassword, mustChangePassword) || other.mustChangePassword == mustChangePassword)&&(identical(other.demoMode, demoMode) || other.demoMode == demoMode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,user,membership,institution,impersonation,readOnly,needs2faEnrollment,mustChangePassword,demoMode);
}

@override
String toString() {
    return 'MeDto(user: $user, membership: $membership, institution: $institution, impersonation: $impersonation, readOnly: $readOnly, needs2faEnrollment: $needs2faEnrollment, mustChangePassword: $mustChangePassword, demoMode: $demoMode)';
}


}

/// @nodoc
abstract mixin class _$MeDtoCopyWith<$Res> implements $MeDtoCopyWith<$Res> {
  factory _$MeDtoCopyWith(_MeDto value, $Res Function(_MeDto) _then) = __$MeDtoCopyWithImpl;
@override @useResult
$Res call({
 MeUserDto user, MeMembershipDto membership, MeInstitutionDto institution, MeImpersonationDto? impersonation, bool readOnly, bool needs2faEnrollment, bool mustChangePassword, bool demoMode
});


@override $MeUserDtoCopyWith<$Res> get user;@override $MeMembershipDtoCopyWith<$Res> get membership;@override $MeInstitutionDtoCopyWith<$Res> get institution;@override $MeImpersonationDtoCopyWith<$Res>? get impersonation;

}
/// @nodoc
class __$MeDtoCopyWithImpl<$Res>
    implements _$MeDtoCopyWith<$Res> {
  __$MeDtoCopyWithImpl(this._self, this._then);

  final _MeDto _self;
  final $Res Function(_MeDto) _then;

/// Create a copy of MeDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = null,Object? membership = null,Object? institution = null,Object? impersonation = freezed,Object? readOnly = null,Object? needs2faEnrollment = null,Object? mustChangePassword = null,Object? demoMode = null,}) {
  return _then(_MeDto(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as MeUserDto,membership: null == membership ? _self.membership : membership // ignore: cast_nullable_to_non_nullable
as MeMembershipDto,institution: null == institution ? _self.institution : institution // ignore: cast_nullable_to_non_nullable
as MeInstitutionDto,impersonation: freezed == impersonation ? _self.impersonation : impersonation // ignore: cast_nullable_to_non_nullable
as MeImpersonationDto?,readOnly: null == readOnly ? _self.readOnly : readOnly // ignore: cast_nullable_to_non_nullable
as bool,needs2faEnrollment: null == needs2faEnrollment ? _self.needs2faEnrollment : needs2faEnrollment // ignore: cast_nullable_to_non_nullable
as bool,mustChangePassword: null == mustChangePassword ? _self.mustChangePassword : mustChangePassword // ignore: cast_nullable_to_non_nullable
as bool,demoMode: null == demoMode ? _self.demoMode : demoMode // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of MeDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MeUserDtoCopyWith<$Res> get user {
  
  return $MeUserDtoCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of MeDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MeMembershipDtoCopyWith<$Res> get membership {
  
  return $MeMembershipDtoCopyWith<$Res>(_self.membership, (value) {
    return _then(_self.copyWith(membership: value));
  });
}/// Create a copy of MeDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MeInstitutionDtoCopyWith<$Res> get institution {
  
  return $MeInstitutionDtoCopyWith<$Res>(_self.institution, (value) {
    return _then(_self.copyWith(institution: value));
  });
}/// Create a copy of MeDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MeImpersonationDtoCopyWith<$Res>? get impersonation {
    if (_self.impersonation == null) {
    return null;
  }

  return $MeImpersonationDtoCopyWith<$Res>(_self.impersonation!, (value) {
    return _then(_self.copyWith(impersonation: value));
  });
}
}


/// @nodoc
mixin _$MeUserDto {

 String get id; String get name; String get email; String? get phone; String get initials;/// staff | student | guardian
 String get kind; bool get twoFactorEnabled;
/// Create a copy of MeUserDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeUserDtoCopyWith<MeUserDto> get copyWith => _$MeUserDtoCopyWithImpl<MeUserDto>(this as MeUserDto, _$identity);

  /// Serializes this MeUserDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeUserDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeUserDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.initials, _this.initials) || other.initials == _this.initials)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.twoFactorEnabled, _this.twoFactorEnabled) || other.twoFactorEnabled == _this.twoFactorEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeUserDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.email,_this.phone,_this.initials,_this.kind,_this.twoFactorEnabled);
}

@override
String toString() {
  final _this = this as MeUserDto;
  return 'MeUserDto(id: ${_this.id}, name: ${_this.name}, email: ${_this.email}, phone: ${_this.phone}, initials: ${_this.initials}, kind: ${_this.kind}, twoFactorEnabled: ${_this.twoFactorEnabled})';
}


}

/// @nodoc
abstract mixin class $MeUserDtoCopyWith<$Res>  {
  factory $MeUserDtoCopyWith(MeUserDto value, $Res Function(MeUserDto) _then) = _$MeUserDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String email, String? phone, String initials, String kind, bool twoFactorEnabled
});




}
/// @nodoc
class _$MeUserDtoCopyWithImpl<$Res>
    implements $MeUserDtoCopyWith<$Res> {
  _$MeUserDtoCopyWithImpl(this._self, this._then);

  final MeUserDto _self;
  final $Res Function(MeUserDto) _then;

/// Create a copy of MeUserDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? email = null,Object? phone = freezed,Object? initials = null,Object? kind = null,Object? twoFactorEnabled = null,}) {
  return _then(MeUserDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,initials: null == initials ? _self.initials : initials // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,twoFactorEnabled: null == twoFactorEnabled ? _self.twoFactorEnabled : twoFactorEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MeUserDto].
extension MeUserDtoPatterns on MeUserDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeUserDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeUserDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeUserDto value)  $default,){
final _that = this;
switch (_that) {
case _MeUserDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeUserDto value)?  $default,){
final _that = this;
switch (_that) {
case _MeUserDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String email,  String? phone,  String initials,  String kind,  bool twoFactorEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeUserDto() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.phone,_that.initials,_that.kind,_that.twoFactorEnabled);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String email,  String? phone,  String initials,  String kind,  bool twoFactorEnabled)  $default,) {final _that = this;
switch (_that) {
case _MeUserDto():
return $default(_that.id,_that.name,_that.email,_that.phone,_that.initials,_that.kind,_that.twoFactorEnabled);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String email,  String? phone,  String initials,  String kind,  bool twoFactorEnabled)?  $default,) {final _that = this;
switch (_that) {
case _MeUserDto() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.phone,_that.initials,_that.kind,_that.twoFactorEnabled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeUserDto implements MeUserDto {
  const _MeUserDto({required this.id, required this.name, required this.email, this.phone, required this.initials, required this.kind, this.twoFactorEnabled = false});
  factory _MeUserDto.fromJson(Map<String, dynamic> json) => _$MeUserDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  String email;
@override final  String? phone;
@override final  String initials;
/// staff | student | guardian
@override final  String kind;
@override@JsonKey() final  bool twoFactorEnabled;

/// Create a copy of MeUserDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeUserDtoCopyWith<_MeUserDto> get copyWith => __$MeUserDtoCopyWithImpl<_MeUserDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeUserDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeUserDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.initials, initials) || other.initials == initials)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.twoFactorEnabled, twoFactorEnabled) || other.twoFactorEnabled == twoFactorEnabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,email,phone,initials,kind,twoFactorEnabled);
}

@override
String toString() {
    return 'MeUserDto(id: $id, name: $name, email: $email, phone: $phone, initials: $initials, kind: $kind, twoFactorEnabled: $twoFactorEnabled)';
}


}

/// @nodoc
abstract mixin class _$MeUserDtoCopyWith<$Res> implements $MeUserDtoCopyWith<$Res> {
  factory _$MeUserDtoCopyWith(_MeUserDto value, $Res Function(_MeUserDto) _then) = __$MeUserDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String email, String? phone, String initials, String kind, bool twoFactorEnabled
});




}
/// @nodoc
class __$MeUserDtoCopyWithImpl<$Res>
    implements _$MeUserDtoCopyWith<$Res> {
  __$MeUserDtoCopyWithImpl(this._self, this._then);

  final _MeUserDto _self;
  final $Res Function(_MeUserDto) _then;

/// Create a copy of MeUserDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? email = null,Object? phone = freezed,Object? initials = null,Object? kind = null,Object? twoFactorEnabled = null,}) {
  return _then(_MeUserDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,initials: null == initials ? _self.initials : initials // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,twoFactorEnabled: null == twoFactorEnabled ? _self.twoFactorEnabled : twoFactorEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$MeMembershipDto {

 String get id;/// student | parent | teacher | …
 String get roleKey; String get roleLabel; String get scopeLabel;/// staff | portal
 String get surface; List<String> get permissions;
/// Create a copy of MeMembershipDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeMembershipDtoCopyWith<MeMembershipDto> get copyWith => _$MeMembershipDtoCopyWithImpl<MeMembershipDto>(this as MeMembershipDto, _$identity);

  /// Serializes this MeMembershipDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeMembershipDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeMembershipDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.roleKey, _this.roleKey) || other.roleKey == _this.roleKey)&&(identical(other.roleLabel, _this.roleLabel) || other.roleLabel == _this.roleLabel)&&(identical(other.scopeLabel, _this.scopeLabel) || other.scopeLabel == _this.scopeLabel)&&(identical(other.surface, _this.surface) || other.surface == _this.surface)&&const DeepCollectionEquality().equals(other.permissions, _this.permissions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeMembershipDto;
  return Object.hash(runtimeType,_this.id,_this.roleKey,_this.roleLabel,_this.scopeLabel,_this.surface,const DeepCollectionEquality().hash(_this.permissions));
}

@override
String toString() {
  final _this = this as MeMembershipDto;
  return 'MeMembershipDto(id: ${_this.id}, roleKey: ${_this.roleKey}, roleLabel: ${_this.roleLabel}, scopeLabel: ${_this.scopeLabel}, surface: ${_this.surface}, permissions: ${_this.permissions})';
}


}

/// @nodoc
abstract mixin class $MeMembershipDtoCopyWith<$Res>  {
  factory $MeMembershipDtoCopyWith(MeMembershipDto value, $Res Function(MeMembershipDto) _then) = _$MeMembershipDtoCopyWithImpl;
@useResult
$Res call({
 String id, String roleKey, String roleLabel, String scopeLabel, String surface, List<String> permissions
});




}
/// @nodoc
class _$MeMembershipDtoCopyWithImpl<$Res>
    implements $MeMembershipDtoCopyWith<$Res> {
  _$MeMembershipDtoCopyWithImpl(this._self, this._then);

  final MeMembershipDto _self;
  final $Res Function(MeMembershipDto) _then;

/// Create a copy of MeMembershipDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? roleKey = null,Object? roleLabel = null,Object? scopeLabel = null,Object? surface = null,Object? permissions = null,}) {
  return _then(MeMembershipDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,roleKey: null == roleKey ? _self.roleKey : roleKey // ignore: cast_nullable_to_non_nullable
as String,roleLabel: null == roleLabel ? _self.roleLabel : roleLabel // ignore: cast_nullable_to_non_nullable
as String,scopeLabel: null == scopeLabel ? _self.scopeLabel : scopeLabel // ignore: cast_nullable_to_non_nullable
as String,surface: null == surface ? _self.surface : surface // ignore: cast_nullable_to_non_nullable
as String,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [MeMembershipDto].
extension MeMembershipDtoPatterns on MeMembershipDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeMembershipDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeMembershipDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeMembershipDto value)  $default,){
final _that = this;
switch (_that) {
case _MeMembershipDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeMembershipDto value)?  $default,){
final _that = this;
switch (_that) {
case _MeMembershipDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String roleKey,  String roleLabel,  String scopeLabel,  String surface,  List<String> permissions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeMembershipDto() when $default != null:
return $default(_that.id,_that.roleKey,_that.roleLabel,_that.scopeLabel,_that.surface,_that.permissions);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String roleKey,  String roleLabel,  String scopeLabel,  String surface,  List<String> permissions)  $default,) {final _that = this;
switch (_that) {
case _MeMembershipDto():
return $default(_that.id,_that.roleKey,_that.roleLabel,_that.scopeLabel,_that.surface,_that.permissions);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String roleKey,  String roleLabel,  String scopeLabel,  String surface,  List<String> permissions)?  $default,) {final _that = this;
switch (_that) {
case _MeMembershipDto() when $default != null:
return $default(_that.id,_that.roleKey,_that.roleLabel,_that.scopeLabel,_that.surface,_that.permissions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeMembershipDto implements MeMembershipDto {
  const _MeMembershipDto({required this.id, required this.roleKey, required this.roleLabel, required this.scopeLabel, required this.surface,  List<String> permissions = const <String>[]}): _permissions = permissions;
  factory _MeMembershipDto.fromJson(Map<String, dynamic> json) => _$MeMembershipDtoFromJson(json);

@override final  String id;
/// student | parent | teacher | …
@override final  String roleKey;
@override final  String roleLabel;
@override final  String scopeLabel;
/// staff | portal
@override final  String surface;
 final  List<String> _permissions;
@override@JsonKey() List<String> get permissions {
  if (_permissions is EqualUnmodifiableListView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_permissions);
}


/// Create a copy of MeMembershipDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeMembershipDtoCopyWith<_MeMembershipDto> get copyWith => __$MeMembershipDtoCopyWithImpl<_MeMembershipDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeMembershipDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeMembershipDto&&(identical(other.id, id) || other.id == id)&&(identical(other.roleKey, roleKey) || other.roleKey == roleKey)&&(identical(other.roleLabel, roleLabel) || other.roleLabel == roleLabel)&&(identical(other.scopeLabel, scopeLabel) || other.scopeLabel == scopeLabel)&&(identical(other.surface, surface) || other.surface == surface)&&const DeepCollectionEquality().equals(other.permissions, _permissions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,roleKey,roleLabel,scopeLabel,surface,const DeepCollectionEquality().hash(_permissions));
}

@override
String toString() {
    return 'MeMembershipDto(id: $id, roleKey: $roleKey, roleLabel: $roleLabel, scopeLabel: $scopeLabel, surface: $surface, permissions: $permissions)';
}


}

/// @nodoc
abstract mixin class _$MeMembershipDtoCopyWith<$Res> implements $MeMembershipDtoCopyWith<$Res> {
  factory _$MeMembershipDtoCopyWith(_MeMembershipDto value, $Res Function(_MeMembershipDto) _then) = __$MeMembershipDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String roleKey, String roleLabel, String scopeLabel, String surface, List<String> permissions
});




}
/// @nodoc
class __$MeMembershipDtoCopyWithImpl<$Res>
    implements _$MeMembershipDtoCopyWith<$Res> {
  __$MeMembershipDtoCopyWithImpl(this._self, this._then);

  final _MeMembershipDto _self;
  final $Res Function(_MeMembershipDto) _then;

/// Create a copy of MeMembershipDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? roleKey = null,Object? roleLabel = null,Object? scopeLabel = null,Object? surface = null,Object? permissions = null,}) {
  return _then(_MeMembershipDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,roleKey: null == roleKey ? _self.roleKey : roleKey // ignore: cast_nullable_to_non_nullable
as String,roleLabel: null == roleLabel ? _self.roleLabel : roleLabel // ignore: cast_nullable_to_non_nullable
as String,scopeLabel: null == scopeLabel ? _self.scopeLabel : scopeLabel // ignore: cast_nullable_to_non_nullable
as String,surface: null == surface ? _self.surface : surface // ignore: cast_nullable_to_non_nullable
as String,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$MeInstitutionDto {

 String get id; String get name; String get brandColor;
/// Create a copy of MeInstitutionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeInstitutionDtoCopyWith<MeInstitutionDto> get copyWith => _$MeInstitutionDtoCopyWithImpl<MeInstitutionDto>(this as MeInstitutionDto, _$identity);

  /// Serializes this MeInstitutionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeInstitutionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeInstitutionDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.brandColor, _this.brandColor) || other.brandColor == _this.brandColor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeInstitutionDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.brandColor);
}

@override
String toString() {
  final _this = this as MeInstitutionDto;
  return 'MeInstitutionDto(id: ${_this.id}, name: ${_this.name}, brandColor: ${_this.brandColor})';
}


}

/// @nodoc
abstract mixin class $MeInstitutionDtoCopyWith<$Res>  {
  factory $MeInstitutionDtoCopyWith(MeInstitutionDto value, $Res Function(MeInstitutionDto) _then) = _$MeInstitutionDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String brandColor
});




}
/// @nodoc
class _$MeInstitutionDtoCopyWithImpl<$Res>
    implements $MeInstitutionDtoCopyWith<$Res> {
  _$MeInstitutionDtoCopyWithImpl(this._self, this._then);

  final MeInstitutionDto _self;
  final $Res Function(MeInstitutionDto) _then;

/// Create a copy of MeInstitutionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? brandColor = null,}) {
  return _then(MeInstitutionDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,brandColor: null == brandColor ? _self.brandColor : brandColor // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MeInstitutionDto].
extension MeInstitutionDtoPatterns on MeInstitutionDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeInstitutionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeInstitutionDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeInstitutionDto value)  $default,){
final _that = this;
switch (_that) {
case _MeInstitutionDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeInstitutionDto value)?  $default,){
final _that = this;
switch (_that) {
case _MeInstitutionDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String brandColor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeInstitutionDto() when $default != null:
return $default(_that.id,_that.name,_that.brandColor);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String brandColor)  $default,) {final _that = this;
switch (_that) {
case _MeInstitutionDto():
return $default(_that.id,_that.name,_that.brandColor);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String brandColor)?  $default,) {final _that = this;
switch (_that) {
case _MeInstitutionDto() when $default != null:
return $default(_that.id,_that.name,_that.brandColor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeInstitutionDto implements MeInstitutionDto {
  const _MeInstitutionDto({required this.id, required this.name, required this.brandColor});
  factory _MeInstitutionDto.fromJson(Map<String, dynamic> json) => _$MeInstitutionDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  String brandColor;

/// Create a copy of MeInstitutionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeInstitutionDtoCopyWith<_MeInstitutionDto> get copyWith => __$MeInstitutionDtoCopyWithImpl<_MeInstitutionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeInstitutionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeInstitutionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.brandColor, brandColor) || other.brandColor == brandColor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,brandColor);
}

@override
String toString() {
    return 'MeInstitutionDto(id: $id, name: $name, brandColor: $brandColor)';
}


}

/// @nodoc
abstract mixin class _$MeInstitutionDtoCopyWith<$Res> implements $MeInstitutionDtoCopyWith<$Res> {
  factory _$MeInstitutionDtoCopyWith(_MeInstitutionDto value, $Res Function(_MeInstitutionDto) _then) = __$MeInstitutionDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String brandColor
});




}
/// @nodoc
class __$MeInstitutionDtoCopyWithImpl<$Res>
    implements _$MeInstitutionDtoCopyWith<$Res> {
  __$MeInstitutionDtoCopyWithImpl(this._self, this._then);

  final _MeInstitutionDto _self;
  final $Res Function(_MeInstitutionDto) _then;

/// Create a copy of MeInstitutionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? brandColor = null,}) {
  return _then(_MeInstitutionDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,brandColor: null == brandColor ? _self.brandColor : brandColor // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$MeImpersonationDto {

 String get byName; DateTime get expiresAt;
/// Create a copy of MeImpersonationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MeImpersonationDtoCopyWith<MeImpersonationDto> get copyWith => _$MeImpersonationDtoCopyWithImpl<MeImpersonationDto>(this as MeImpersonationDto, _$identity);

  /// Serializes this MeImpersonationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MeImpersonationDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MeImpersonationDto&&(identical(other.byName, _this.byName) || other.byName == _this.byName)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MeImpersonationDto;
  return Object.hash(runtimeType,_this.byName,_this.expiresAt);
}

@override
String toString() {
  final _this = this as MeImpersonationDto;
  return 'MeImpersonationDto(byName: ${_this.byName}, expiresAt: ${_this.expiresAt})';
}


}

/// @nodoc
abstract mixin class $MeImpersonationDtoCopyWith<$Res>  {
  factory $MeImpersonationDtoCopyWith(MeImpersonationDto value, $Res Function(MeImpersonationDto) _then) = _$MeImpersonationDtoCopyWithImpl;
@useResult
$Res call({
 String byName, DateTime expiresAt
});




}
/// @nodoc
class _$MeImpersonationDtoCopyWithImpl<$Res>
    implements $MeImpersonationDtoCopyWith<$Res> {
  _$MeImpersonationDtoCopyWithImpl(this._self, this._then);

  final MeImpersonationDto _self;
  final $Res Function(MeImpersonationDto) _then;

/// Create a copy of MeImpersonationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? byName = null,Object? expiresAt = null,}) {
  return _then(MeImpersonationDto(
byName: null == byName ? _self.byName : byName // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [MeImpersonationDto].
extension MeImpersonationDtoPatterns on MeImpersonationDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MeImpersonationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MeImpersonationDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MeImpersonationDto value)  $default,){
final _that = this;
switch (_that) {
case _MeImpersonationDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MeImpersonationDto value)?  $default,){
final _that = this;
switch (_that) {
case _MeImpersonationDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String byName,  DateTime expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MeImpersonationDto() when $default != null:
return $default(_that.byName,_that.expiresAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String byName,  DateTime expiresAt)  $default,) {final _that = this;
switch (_that) {
case _MeImpersonationDto():
return $default(_that.byName,_that.expiresAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String byName,  DateTime expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _MeImpersonationDto() when $default != null:
return $default(_that.byName,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MeImpersonationDto implements MeImpersonationDto {
  const _MeImpersonationDto({required this.byName, required this.expiresAt});
  factory _MeImpersonationDto.fromJson(Map<String, dynamic> json) => _$MeImpersonationDtoFromJson(json);

@override final  String byName;
@override final  DateTime expiresAt;

/// Create a copy of MeImpersonationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MeImpersonationDtoCopyWith<_MeImpersonationDto> get copyWith => __$MeImpersonationDtoCopyWithImpl<_MeImpersonationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MeImpersonationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MeImpersonationDto&&(identical(other.byName, byName) || other.byName == byName)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,byName,expiresAt);
}

@override
String toString() {
    return 'MeImpersonationDto(byName: $byName, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$MeImpersonationDtoCopyWith<$Res> implements $MeImpersonationDtoCopyWith<$Res> {
  factory _$MeImpersonationDtoCopyWith(_MeImpersonationDto value, $Res Function(_MeImpersonationDto) _then) = __$MeImpersonationDtoCopyWithImpl;
@override @useResult
$Res call({
 String byName, DateTime expiresAt
});




}
/// @nodoc
class __$MeImpersonationDtoCopyWithImpl<$Res>
    implements _$MeImpersonationDtoCopyWith<$Res> {
  __$MeImpersonationDtoCopyWithImpl(this._self, this._then);

  final _MeImpersonationDto _self;
  final $Res Function(_MeImpersonationDto) _then;

/// Create a copy of MeImpersonationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? byName = null,Object? expiresAt = null,}) {
  return _then(_MeImpersonationDto(
byName: null == byName ? _self.byName : byName // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$DemoAccountDto {

 String get email; String get name; String get roleKey; String get label; String get scope;
/// Create a copy of DemoAccountDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DemoAccountDtoCopyWith<DemoAccountDto> get copyWith => _$DemoAccountDtoCopyWithImpl<DemoAccountDto>(this as DemoAccountDto, _$identity);

  /// Serializes this DemoAccountDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DemoAccountDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DemoAccountDto&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.roleKey, _this.roleKey) || other.roleKey == _this.roleKey)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.scope, _this.scope) || other.scope == _this.scope));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DemoAccountDto;
  return Object.hash(runtimeType,_this.email,_this.name,_this.roleKey,_this.label,_this.scope);
}

@override
String toString() {
  final _this = this as DemoAccountDto;
  return 'DemoAccountDto(email: ${_this.email}, name: ${_this.name}, roleKey: ${_this.roleKey}, label: ${_this.label}, scope: ${_this.scope})';
}


}

/// @nodoc
abstract mixin class $DemoAccountDtoCopyWith<$Res>  {
  factory $DemoAccountDtoCopyWith(DemoAccountDto value, $Res Function(DemoAccountDto) _then) = _$DemoAccountDtoCopyWithImpl;
@useResult
$Res call({
 String email, String name, String roleKey, String label, String scope
});




}
/// @nodoc
class _$DemoAccountDtoCopyWithImpl<$Res>
    implements $DemoAccountDtoCopyWith<$Res> {
  _$DemoAccountDtoCopyWithImpl(this._self, this._then);

  final DemoAccountDto _self;
  final $Res Function(DemoAccountDto) _then;

/// Create a copy of DemoAccountDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,Object? name = null,Object? roleKey = null,Object? label = null,Object? scope = null,}) {
  return _then(DemoAccountDto(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,roleKey: null == roleKey ? _self.roleKey : roleKey // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DemoAccountDto].
extension DemoAccountDtoPatterns on DemoAccountDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DemoAccountDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DemoAccountDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DemoAccountDto value)  $default,){
final _that = this;
switch (_that) {
case _DemoAccountDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DemoAccountDto value)?  $default,){
final _that = this;
switch (_that) {
case _DemoAccountDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String email,  String name,  String roleKey,  String label,  String scope)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DemoAccountDto() when $default != null:
return $default(_that.email,_that.name,_that.roleKey,_that.label,_that.scope);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String email,  String name,  String roleKey,  String label,  String scope)  $default,) {final _that = this;
switch (_that) {
case _DemoAccountDto():
return $default(_that.email,_that.name,_that.roleKey,_that.label,_that.scope);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String email,  String name,  String roleKey,  String label,  String scope)?  $default,) {final _that = this;
switch (_that) {
case _DemoAccountDto() when $default != null:
return $default(_that.email,_that.name,_that.roleKey,_that.label,_that.scope);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DemoAccountDto implements DemoAccountDto {
  const _DemoAccountDto({required this.email, required this.name, required this.roleKey, required this.label, required this.scope});
  factory _DemoAccountDto.fromJson(Map<String, dynamic> json) => _$DemoAccountDtoFromJson(json);

@override final  String email;
@override final  String name;
@override final  String roleKey;
@override final  String label;
@override final  String scope;

/// Create a copy of DemoAccountDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DemoAccountDtoCopyWith<_DemoAccountDto> get copyWith => __$DemoAccountDtoCopyWithImpl<_DemoAccountDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DemoAccountDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DemoAccountDto&&(identical(other.email, email) || other.email == email)&&(identical(other.name, name) || other.name == name)&&(identical(other.roleKey, roleKey) || other.roleKey == roleKey)&&(identical(other.label, label) || other.label == label)&&(identical(other.scope, scope) || other.scope == scope));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,email,name,roleKey,label,scope);
}

@override
String toString() {
    return 'DemoAccountDto(email: $email, name: $name, roleKey: $roleKey, label: $label, scope: $scope)';
}


}

/// @nodoc
abstract mixin class _$DemoAccountDtoCopyWith<$Res> implements $DemoAccountDtoCopyWith<$Res> {
  factory _$DemoAccountDtoCopyWith(_DemoAccountDto value, $Res Function(_DemoAccountDto) _then) = __$DemoAccountDtoCopyWithImpl;
@override @useResult
$Res call({
 String email, String name, String roleKey, String label, String scope
});




}
/// @nodoc
class __$DemoAccountDtoCopyWithImpl<$Res>
    implements _$DemoAccountDtoCopyWith<$Res> {
  __$DemoAccountDtoCopyWithImpl(this._self, this._then);

  final _DemoAccountDto _self;
  final $Res Function(_DemoAccountDto) _then;

/// Create a copy of DemoAccountDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,Object? name = null,Object? roleKey = null,Object? label = null,Object? scope = null,}) {
  return _then(_DemoAccountDto(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,roleKey: null == roleKey ? _self.roleKey : roleKey // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
