// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'portal_child.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PortalChild {

 String get studentId; String get enrollmentId; String get name; String get firstName; String get initials; String? get admissionNo; String get batchCode;/// "FS-B · Full Stack Development · Trivandrum"
 String get batchLong;@JsonKey(unknownEnumValue: FeeState.due) FeeState get feeState; int get dueAmount; PayInfo? get pay;
/// Create a copy of PortalChild
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortalChildCopyWith<PortalChild> get copyWith => _$PortalChildCopyWithImpl<PortalChild>(this as PortalChild, _$identity);

  /// Serializes this PortalChild to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PortalChild;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortalChild&&(identical(other.studentId, _this.studentId) || other.studentId == _this.studentId)&&(identical(other.enrollmentId, _this.enrollmentId) || other.enrollmentId == _this.enrollmentId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.initials, _this.initials) || other.initials == _this.initials)&&(identical(other.admissionNo, _this.admissionNo) || other.admissionNo == _this.admissionNo)&&(identical(other.batchCode, _this.batchCode) || other.batchCode == _this.batchCode)&&(identical(other.batchLong, _this.batchLong) || other.batchLong == _this.batchLong)&&(identical(other.feeState, _this.feeState) || other.feeState == _this.feeState)&&(identical(other.dueAmount, _this.dueAmount) || other.dueAmount == _this.dueAmount)&&(identical(other.pay, _this.pay) || other.pay == _this.pay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PortalChild;
  return Object.hash(runtimeType,_this.studentId,_this.enrollmentId,_this.name,_this.firstName,_this.initials,_this.admissionNo,_this.batchCode,_this.batchLong,_this.feeState,_this.dueAmount,_this.pay);
}

@override
String toString() {
  final _this = this as PortalChild;
  return 'PortalChild(studentId: ${_this.studentId}, enrollmentId: ${_this.enrollmentId}, name: ${_this.name}, firstName: ${_this.firstName}, initials: ${_this.initials}, admissionNo: ${_this.admissionNo}, batchCode: ${_this.batchCode}, batchLong: ${_this.batchLong}, feeState: ${_this.feeState}, dueAmount: ${_this.dueAmount}, pay: ${_this.pay})';
}


}

/// @nodoc
abstract mixin class $PortalChildCopyWith<$Res>  {
  factory $PortalChildCopyWith(PortalChild value, $Res Function(PortalChild) _then) = _$PortalChildCopyWithImpl;
@useResult
$Res call({
 String studentId, String enrollmentId, String name, String firstName, String initials, String? admissionNo, String batchCode, String batchLong,@JsonKey(unknownEnumValue: FeeState.due) FeeState feeState, int dueAmount, PayInfo? pay
});


$PayInfoCopyWith<$Res>? get pay;

}
/// @nodoc
class _$PortalChildCopyWithImpl<$Res>
    implements $PortalChildCopyWith<$Res> {
  _$PortalChildCopyWithImpl(this._self, this._then);

  final PortalChild _self;
  final $Res Function(PortalChild) _then;

/// Create a copy of PortalChild
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? studentId = null,Object? enrollmentId = null,Object? name = null,Object? firstName = null,Object? initials = null,Object? admissionNo = freezed,Object? batchCode = null,Object? batchLong = null,Object? feeState = null,Object? dueAmount = null,Object? pay = freezed,}) {
  return _then(PortalChild(
studentId: null == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as String,enrollmentId: null == enrollmentId ? _self.enrollmentId : enrollmentId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,initials: null == initials ? _self.initials : initials // ignore: cast_nullable_to_non_nullable
as String,admissionNo: freezed == admissionNo ? _self.admissionNo : admissionNo // ignore: cast_nullable_to_non_nullable
as String?,batchCode: null == batchCode ? _self.batchCode : batchCode // ignore: cast_nullable_to_non_nullable
as String,batchLong: null == batchLong ? _self.batchLong : batchLong // ignore: cast_nullable_to_non_nullable
as String,feeState: null == feeState ? _self.feeState : feeState // ignore: cast_nullable_to_non_nullable
as FeeState,dueAmount: null == dueAmount ? _self.dueAmount : dueAmount // ignore: cast_nullable_to_non_nullable
as int,pay: freezed == pay ? _self.pay : pay // ignore: cast_nullable_to_non_nullable
as PayInfo?,
  ));
}
/// Create a copy of PortalChild
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PayInfoCopyWith<$Res>? get pay {
    if (_self.pay == null) {
    return null;
  }

  return $PayInfoCopyWith<$Res>(_self.pay!, (value) {
    return _then(_self.copyWith(pay: value));
  });
}
}


/// Adds pattern-matching-related methods to [PortalChild].
extension PortalChildPatterns on PortalChild {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PortalChild value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PortalChild() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PortalChild value)  $default,){
final _that = this;
switch (_that) {
case _PortalChild():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PortalChild value)?  $default,){
final _that = this;
switch (_that) {
case _PortalChild() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String studentId,  String enrollmentId,  String name,  String firstName,  String initials,  String? admissionNo,  String batchCode,  String batchLong, @JsonKey(unknownEnumValue: FeeState.due)  FeeState feeState,  int dueAmount,  PayInfo? pay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PortalChild() when $default != null:
return $default(_that.studentId,_that.enrollmentId,_that.name,_that.firstName,_that.initials,_that.admissionNo,_that.batchCode,_that.batchLong,_that.feeState,_that.dueAmount,_that.pay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String studentId,  String enrollmentId,  String name,  String firstName,  String initials,  String? admissionNo,  String batchCode,  String batchLong, @JsonKey(unknownEnumValue: FeeState.due)  FeeState feeState,  int dueAmount,  PayInfo? pay)  $default,) {final _that = this;
switch (_that) {
case _PortalChild():
return $default(_that.studentId,_that.enrollmentId,_that.name,_that.firstName,_that.initials,_that.admissionNo,_that.batchCode,_that.batchLong,_that.feeState,_that.dueAmount,_that.pay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String studentId,  String enrollmentId,  String name,  String firstName,  String initials,  String? admissionNo,  String batchCode,  String batchLong, @JsonKey(unknownEnumValue: FeeState.due)  FeeState feeState,  int dueAmount,  PayInfo? pay)?  $default,) {final _that = this;
switch (_that) {
case _PortalChild() when $default != null:
return $default(_that.studentId,_that.enrollmentId,_that.name,_that.firstName,_that.initials,_that.admissionNo,_that.batchCode,_that.batchLong,_that.feeState,_that.dueAmount,_that.pay);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PortalChild implements PortalChild {
  const _PortalChild({required this.studentId, required this.enrollmentId, required this.name, required this.firstName, required this.initials, this.admissionNo, required this.batchCode, required this.batchLong, @JsonKey(unknownEnumValue: FeeState.due) required this.feeState, required this.dueAmount, this.pay});
  factory _PortalChild.fromJson(Map<String, dynamic> json) => _$PortalChildFromJson(json);

@override final  String studentId;
@override final  String enrollmentId;
@override final  String name;
@override final  String firstName;
@override final  String initials;
@override final  String? admissionNo;
@override final  String batchCode;
/// "FS-B · Full Stack Development · Trivandrum"
@override final  String batchLong;
@override@JsonKey(unknownEnumValue: FeeState.due) final  FeeState feeState;
@override final  int dueAmount;
@override final  PayInfo? pay;

/// Create a copy of PortalChild
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PortalChildCopyWith<_PortalChild> get copyWith => __$PortalChildCopyWithImpl<_PortalChild>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PortalChildToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PortalChild&&(identical(other.studentId, studentId) || other.studentId == studentId)&&(identical(other.enrollmentId, enrollmentId) || other.enrollmentId == enrollmentId)&&(identical(other.name, name) || other.name == name)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.initials, initials) || other.initials == initials)&&(identical(other.admissionNo, admissionNo) || other.admissionNo == admissionNo)&&(identical(other.batchCode, batchCode) || other.batchCode == batchCode)&&(identical(other.batchLong, batchLong) || other.batchLong == batchLong)&&(identical(other.feeState, feeState) || other.feeState == feeState)&&(identical(other.dueAmount, dueAmount) || other.dueAmount == dueAmount)&&(identical(other.pay, pay) || other.pay == pay));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,studentId,enrollmentId,name,firstName,initials,admissionNo,batchCode,batchLong,feeState,dueAmount,pay);
}

@override
String toString() {
    return 'PortalChild(studentId: $studentId, enrollmentId: $enrollmentId, name: $name, firstName: $firstName, initials: $initials, admissionNo: $admissionNo, batchCode: $batchCode, batchLong: $batchLong, feeState: $feeState, dueAmount: $dueAmount, pay: $pay)';
}


}

/// @nodoc
abstract mixin class _$PortalChildCopyWith<$Res> implements $PortalChildCopyWith<$Res> {
  factory _$PortalChildCopyWith(_PortalChild value, $Res Function(_PortalChild) _then) = __$PortalChildCopyWithImpl;
@override @useResult
$Res call({
 String studentId, String enrollmentId, String name, String firstName, String initials, String? admissionNo, String batchCode, String batchLong,@JsonKey(unknownEnumValue: FeeState.due) FeeState feeState, int dueAmount, PayInfo? pay
});


@override $PayInfoCopyWith<$Res>? get pay;

}
/// @nodoc
class __$PortalChildCopyWithImpl<$Res>
    implements _$PortalChildCopyWith<$Res> {
  __$PortalChildCopyWithImpl(this._self, this._then);

  final _PortalChild _self;
  final $Res Function(_PortalChild) _then;

/// Create a copy of PortalChild
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? studentId = null,Object? enrollmentId = null,Object? name = null,Object? firstName = null,Object? initials = null,Object? admissionNo = freezed,Object? batchCode = null,Object? batchLong = null,Object? feeState = null,Object? dueAmount = null,Object? pay = freezed,}) {
  return _then(_PortalChild(
studentId: null == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as String,enrollmentId: null == enrollmentId ? _self.enrollmentId : enrollmentId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,initials: null == initials ? _self.initials : initials // ignore: cast_nullable_to_non_nullable
as String,admissionNo: freezed == admissionNo ? _self.admissionNo : admissionNo // ignore: cast_nullable_to_non_nullable
as String?,batchCode: null == batchCode ? _self.batchCode : batchCode // ignore: cast_nullable_to_non_nullable
as String,batchLong: null == batchLong ? _self.batchLong : batchLong // ignore: cast_nullable_to_non_nullable
as String,feeState: null == feeState ? _self.feeState : feeState // ignore: cast_nullable_to_non_nullable
as FeeState,dueAmount: null == dueAmount ? _self.dueAmount : dueAmount // ignore: cast_nullable_to_non_nullable
as int,pay: freezed == pay ? _self.pay : pay // ignore: cast_nullable_to_non_nullable
as PayInfo?,
  ));
}

/// Create a copy of PortalChild
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PayInfoCopyWith<$Res>? get pay {
    if (_self.pay == null) {
    return null;
  }

  return $PayInfoCopyWith<$Res>(_self.pay!, (value) {
    return _then(_self.copyWith(pay: value));
  });
}
}

// dart format on
