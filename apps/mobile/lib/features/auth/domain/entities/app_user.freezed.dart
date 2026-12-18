// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppUser {

 String get id; String get name; String get email; String get initials; PortalRole get role; String get roleLabel;/// "DM-A" / "2 children"
 String get scopeLabel; String get institutionName; bool get readOnly;/// "Viewing as … (read-only)" banner when a Super Admin impersonates.
 String? get impersonatedBy; bool get mustChangePassword; bool get twoFactorEnabled; bool get demoMode;
/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppUserCopyWith<AppUser> get copyWith => _$AppUserCopyWithImpl<AppUser>(this as AppUser, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppUser;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppUser&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.initials, _this.initials) || other.initials == _this.initials)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.roleLabel, _this.roleLabel) || other.roleLabel == _this.roleLabel)&&(identical(other.scopeLabel, _this.scopeLabel) || other.scopeLabel == _this.scopeLabel)&&(identical(other.institutionName, _this.institutionName) || other.institutionName == _this.institutionName)&&(identical(other.readOnly, _this.readOnly) || other.readOnly == _this.readOnly)&&(identical(other.impersonatedBy, _this.impersonatedBy) || other.impersonatedBy == _this.impersonatedBy)&&(identical(other.mustChangePassword, _this.mustChangePassword) || other.mustChangePassword == _this.mustChangePassword)&&(identical(other.twoFactorEnabled, _this.twoFactorEnabled) || other.twoFactorEnabled == _this.twoFactorEnabled)&&(identical(other.demoMode, _this.demoMode) || other.demoMode == _this.demoMode));
}


@override
int get hashCode {
  final _this = this as AppUser;
  return Object.hash(runtimeType,_this.id,_this.name,_this.email,_this.initials,_this.role,_this.roleLabel,_this.scopeLabel,_this.institutionName,_this.readOnly,_this.impersonatedBy,_this.mustChangePassword,_this.twoFactorEnabled,_this.demoMode);
}

@override
String toString() {
  final _this = this as AppUser;
  return 'AppUser(id: ${_this.id}, name: ${_this.name}, email: ${_this.email}, initials: ${_this.initials}, role: ${_this.role}, roleLabel: ${_this.roleLabel}, scopeLabel: ${_this.scopeLabel}, institutionName: ${_this.institutionName}, readOnly: ${_this.readOnly}, impersonatedBy: ${_this.impersonatedBy}, mustChangePassword: ${_this.mustChangePassword}, twoFactorEnabled: ${_this.twoFactorEnabled}, demoMode: ${_this.demoMode})';
}


}

/// @nodoc
abstract mixin class $AppUserCopyWith<$Res>  {
  factory $AppUserCopyWith(AppUser value, $Res Function(AppUser) _then) = _$AppUserCopyWithImpl;
@useResult
$Res call({
 String id, String name, String email, String initials, PortalRole role, String roleLabel, String scopeLabel, String institutionName, bool readOnly, String? impersonatedBy, bool mustChangePassword, bool twoFactorEnabled, bool demoMode
});




}
/// @nodoc
class _$AppUserCopyWithImpl<$Res>
    implements $AppUserCopyWith<$Res> {
  _$AppUserCopyWithImpl(this._self, this._then);

  final AppUser _self;
  final $Res Function(AppUser) _then;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? email = null,Object? initials = null,Object? role = null,Object? roleLabel = null,Object? scopeLabel = null,Object? institutionName = null,Object? readOnly = null,Object? impersonatedBy = freezed,Object? mustChangePassword = null,Object? twoFactorEnabled = null,Object? demoMode = null,}) {
  return _then(AppUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,initials: null == initials ? _self.initials : initials // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as PortalRole,roleLabel: null == roleLabel ? _self.roleLabel : roleLabel // ignore: cast_nullable_to_non_nullable
as String,scopeLabel: null == scopeLabel ? _self.scopeLabel : scopeLabel // ignore: cast_nullable_to_non_nullable
as String,institutionName: null == institutionName ? _self.institutionName : institutionName // ignore: cast_nullable_to_non_nullable
as String,readOnly: null == readOnly ? _self.readOnly : readOnly // ignore: cast_nullable_to_non_nullable
as bool,impersonatedBy: freezed == impersonatedBy ? _self.impersonatedBy : impersonatedBy // ignore: cast_nullable_to_non_nullable
as String?,mustChangePassword: null == mustChangePassword ? _self.mustChangePassword : mustChangePassword // ignore: cast_nullable_to_non_nullable
as bool,twoFactorEnabled: null == twoFactorEnabled ? _self.twoFactorEnabled : twoFactorEnabled // ignore: cast_nullable_to_non_nullable
as bool,demoMode: null == demoMode ? _self.demoMode : demoMode // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AppUser].
extension AppUserPatterns on AppUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppUser value)  $default,){
final _that = this;
switch (_that) {
case _AppUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppUser value)?  $default,){
final _that = this;
switch (_that) {
case _AppUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String email,  String initials,  PortalRole role,  String roleLabel,  String scopeLabel,  String institutionName,  bool readOnly,  String? impersonatedBy,  bool mustChangePassword,  bool twoFactorEnabled,  bool demoMode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppUser() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.initials,_that.role,_that.roleLabel,_that.scopeLabel,_that.institutionName,_that.readOnly,_that.impersonatedBy,_that.mustChangePassword,_that.twoFactorEnabled,_that.demoMode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String email,  String initials,  PortalRole role,  String roleLabel,  String scopeLabel,  String institutionName,  bool readOnly,  String? impersonatedBy,  bool mustChangePassword,  bool twoFactorEnabled,  bool demoMode)  $default,) {final _that = this;
switch (_that) {
case _AppUser():
return $default(_that.id,_that.name,_that.email,_that.initials,_that.role,_that.roleLabel,_that.scopeLabel,_that.institutionName,_that.readOnly,_that.impersonatedBy,_that.mustChangePassword,_that.twoFactorEnabled,_that.demoMode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String email,  String initials,  PortalRole role,  String roleLabel,  String scopeLabel,  String institutionName,  bool readOnly,  String? impersonatedBy,  bool mustChangePassword,  bool twoFactorEnabled,  bool demoMode)?  $default,) {final _that = this;
switch (_that) {
case _AppUser() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.initials,_that.role,_that.roleLabel,_that.scopeLabel,_that.institutionName,_that.readOnly,_that.impersonatedBy,_that.mustChangePassword,_that.twoFactorEnabled,_that.demoMode);case _:
  return null;

}
}

}

/// @nodoc


class _AppUser extends AppUser {
  const _AppUser({required this.id, required this.name, required this.email, required this.initials, required this.role, required this.roleLabel, required this.scopeLabel, required this.institutionName, this.readOnly = false, this.impersonatedBy, this.mustChangePassword = false, this.twoFactorEnabled = false, this.demoMode = false}): super._();
  

@override final  String id;
@override final  String name;
@override final  String email;
@override final  String initials;
@override final  PortalRole role;
@override final  String roleLabel;
/// "DM-A" / "2 children"
@override final  String scopeLabel;
@override final  String institutionName;
@override@JsonKey() final  bool readOnly;
/// "Viewing as … (read-only)" banner when a Super Admin impersonates.
@override final  String? impersonatedBy;
@override@JsonKey() final  bool mustChangePassword;
@override@JsonKey() final  bool twoFactorEnabled;
@override@JsonKey() final  bool demoMode;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppUserCopyWith<_AppUser> get copyWith => __$AppUserCopyWithImpl<_AppUser>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppUser&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.initials, initials) || other.initials == initials)&&(identical(other.role, role) || other.role == role)&&(identical(other.roleLabel, roleLabel) || other.roleLabel == roleLabel)&&(identical(other.scopeLabel, scopeLabel) || other.scopeLabel == scopeLabel)&&(identical(other.institutionName, institutionName) || other.institutionName == institutionName)&&(identical(other.readOnly, readOnly) || other.readOnly == readOnly)&&(identical(other.impersonatedBy, impersonatedBy) || other.impersonatedBy == impersonatedBy)&&(identical(other.mustChangePassword, mustChangePassword) || other.mustChangePassword == mustChangePassword)&&(identical(other.twoFactorEnabled, twoFactorEnabled) || other.twoFactorEnabled == twoFactorEnabled)&&(identical(other.demoMode, demoMode) || other.demoMode == demoMode));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,email,initials,role,roleLabel,scopeLabel,institutionName,readOnly,impersonatedBy,mustChangePassword,twoFactorEnabled,demoMode);
}

@override
String toString() {
    return 'AppUser(id: $id, name: $name, email: $email, initials: $initials, role: $role, roleLabel: $roleLabel, scopeLabel: $scopeLabel, institutionName: $institutionName, readOnly: $readOnly, impersonatedBy: $impersonatedBy, mustChangePassword: $mustChangePassword, twoFactorEnabled: $twoFactorEnabled, demoMode: $demoMode)';
}


}

/// @nodoc
abstract mixin class _$AppUserCopyWith<$Res> implements $AppUserCopyWith<$Res> {
  factory _$AppUserCopyWith(_AppUser value, $Res Function(_AppUser) _then) = __$AppUserCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String email, String initials, PortalRole role, String roleLabel, String scopeLabel, String institutionName, bool readOnly, String? impersonatedBy, bool mustChangePassword, bool twoFactorEnabled, bool demoMode
});




}
/// @nodoc
class __$AppUserCopyWithImpl<$Res>
    implements _$AppUserCopyWith<$Res> {
  __$AppUserCopyWithImpl(this._self, this._then);

  final _AppUser _self;
  final $Res Function(_AppUser) _then;

/// Create a copy of AppUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? email = null,Object? initials = null,Object? role = null,Object? roleLabel = null,Object? scopeLabel = null,Object? institutionName = null,Object? readOnly = null,Object? impersonatedBy = freezed,Object? mustChangePassword = null,Object? twoFactorEnabled = null,Object? demoMode = null,}) {
  return _then(_AppUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,initials: null == initials ? _self.initials : initials // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as PortalRole,roleLabel: null == roleLabel ? _self.roleLabel : roleLabel // ignore: cast_nullable_to_non_nullable
as String,scopeLabel: null == scopeLabel ? _self.scopeLabel : scopeLabel // ignore: cast_nullable_to_non_nullable
as String,institutionName: null == institutionName ? _self.institutionName : institutionName // ignore: cast_nullable_to_non_nullable
as String,readOnly: null == readOnly ? _self.readOnly : readOnly // ignore: cast_nullable_to_non_nullable
as bool,impersonatedBy: freezed == impersonatedBy ? _self.impersonatedBy : impersonatedBy // ignore: cast_nullable_to_non_nullable
as String?,mustChangePassword: null == mustChangePassword ? _self.mustChangePassword : mustChangePassword // ignore: cast_nullable_to_non_nullable
as bool,twoFactorEnabled: null == twoFactorEnabled ? _self.twoFactorEnabled : twoFactorEnabled // ignore: cast_nullable_to_non_nullable
as bool,demoMode: null == demoMode ? _self.demoMode : demoMode // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$DemoPersona {

 String get email; String get name; String get label; String get scope;
/// Create a copy of DemoPersona
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DemoPersonaCopyWith<DemoPersona> get copyWith => _$DemoPersonaCopyWithImpl<DemoPersona>(this as DemoPersona, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DemoPersona;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DemoPersona&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.scope, _this.scope) || other.scope == _this.scope));
}


@override
int get hashCode {
  final _this = this as DemoPersona;
  return Object.hash(runtimeType,_this.email,_this.name,_this.label,_this.scope);
}

@override
String toString() {
  final _this = this as DemoPersona;
  return 'DemoPersona(email: ${_this.email}, name: ${_this.name}, label: ${_this.label}, scope: ${_this.scope})';
}


}

/// @nodoc
abstract mixin class $DemoPersonaCopyWith<$Res>  {
  factory $DemoPersonaCopyWith(DemoPersona value, $Res Function(DemoPersona) _then) = _$DemoPersonaCopyWithImpl;
@useResult
$Res call({
 String email, String name, String label, String scope
});




}
/// @nodoc
class _$DemoPersonaCopyWithImpl<$Res>
    implements $DemoPersonaCopyWith<$Res> {
  _$DemoPersonaCopyWithImpl(this._self, this._then);

  final DemoPersona _self;
  final $Res Function(DemoPersona) _then;

/// Create a copy of DemoPersona
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,Object? name = null,Object? label = null,Object? scope = null,}) {
  return _then(DemoPersona(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DemoPersona].
extension DemoPersonaPatterns on DemoPersona {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DemoPersona value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DemoPersona() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DemoPersona value)  $default,){
final _that = this;
switch (_that) {
case _DemoPersona():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DemoPersona value)?  $default,){
final _that = this;
switch (_that) {
case _DemoPersona() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String email,  String name,  String label,  String scope)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DemoPersona() when $default != null:
return $default(_that.email,_that.name,_that.label,_that.scope);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String email,  String name,  String label,  String scope)  $default,) {final _that = this;
switch (_that) {
case _DemoPersona():
return $default(_that.email,_that.name,_that.label,_that.scope);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String email,  String name,  String label,  String scope)?  $default,) {final _that = this;
switch (_that) {
case _DemoPersona() when $default != null:
return $default(_that.email,_that.name,_that.label,_that.scope);case _:
  return null;

}
}

}

/// @nodoc


class _DemoPersona implements DemoPersona {
  const _DemoPersona({required this.email, required this.name, required this.label, required this.scope});
  

@override final  String email;
@override final  String name;
@override final  String label;
@override final  String scope;

/// Create a copy of DemoPersona
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DemoPersonaCopyWith<_DemoPersona> get copyWith => __$DemoPersonaCopyWithImpl<_DemoPersona>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DemoPersona&&(identical(other.email, email) || other.email == email)&&(identical(other.name, name) || other.name == name)&&(identical(other.label, label) || other.label == label)&&(identical(other.scope, scope) || other.scope == scope));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email,name,label,scope);
}

@override
String toString() {
    return 'DemoPersona(email: $email, name: $name, label: $label, scope: $scope)';
}


}

/// @nodoc
abstract mixin class _$DemoPersonaCopyWith<$Res> implements $DemoPersonaCopyWith<$Res> {
  factory _$DemoPersonaCopyWith(_DemoPersona value, $Res Function(_DemoPersona) _then) = __$DemoPersonaCopyWithImpl;
@override @useResult
$Res call({
 String email, String name, String label, String scope
});




}
/// @nodoc
class __$DemoPersonaCopyWithImpl<$Res>
    implements _$DemoPersonaCopyWith<$Res> {
  __$DemoPersonaCopyWithImpl(this._self, this._then);

  final _DemoPersona _self;
  final $Res Function(_DemoPersona) _then;

/// Create a copy of DemoPersona
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,Object? name = null,Object? label = null,Object? scope = null,}) {
  return _then(_DemoPersona(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
