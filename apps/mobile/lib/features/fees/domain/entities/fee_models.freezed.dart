// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fee_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FeeCard {

@JsonKey(unknownEnumValue: FeeState.due) FeeState get state;/// "₹15,000 overdue" / "All fees cleared"
 String get headline; String get sub; int get amount;
/// Create a copy of FeeCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeeCardCopyWith<FeeCard> get copyWith => _$FeeCardCopyWithImpl<FeeCard>(this as FeeCard, _$identity);

  /// Serializes this FeeCard to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FeeCard;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeeCard&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.headline, _this.headline) || other.headline == _this.headline)&&(identical(other.sub, _this.sub) || other.sub == _this.sub)&&(identical(other.amount, _this.amount) || other.amount == _this.amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FeeCard;
  return Object.hash(runtimeType,_this.state,_this.headline,_this.sub,_this.amount);
}

@override
String toString() {
  final _this = this as FeeCard;
  return 'FeeCard(state: ${_this.state}, headline: ${_this.headline}, sub: ${_this.sub}, amount: ${_this.amount})';
}


}

/// @nodoc
abstract mixin class $FeeCardCopyWith<$Res>  {
  factory $FeeCardCopyWith(FeeCard value, $Res Function(FeeCard) _then) = _$FeeCardCopyWithImpl;
@useResult
$Res call({
@JsonKey(unknownEnumValue: FeeState.due) FeeState state, String headline, String sub, int amount
});




}
/// @nodoc
class _$FeeCardCopyWithImpl<$Res>
    implements $FeeCardCopyWith<$Res> {
  _$FeeCardCopyWithImpl(this._self, this._then);

  final FeeCard _self;
  final $Res Function(FeeCard) _then;

/// Create a copy of FeeCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? state = null,Object? headline = null,Object? sub = null,Object? amount = null,}) {
  return _then(FeeCard(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as FeeState,headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,sub: null == sub ? _self.sub : sub // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FeeCard].
extension FeeCardPatterns on FeeCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeeCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeeCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeeCard value)  $default,){
final _that = this;
switch (_that) {
case _FeeCard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeeCard value)?  $default,){
final _that = this;
switch (_that) {
case _FeeCard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: FeeState.due)  FeeState state,  String headline,  String sub,  int amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeeCard() when $default != null:
return $default(_that.state,_that.headline,_that.sub,_that.amount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: FeeState.due)  FeeState state,  String headline,  String sub,  int amount)  $default,) {final _that = this;
switch (_that) {
case _FeeCard():
return $default(_that.state,_that.headline,_that.sub,_that.amount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(unknownEnumValue: FeeState.due)  FeeState state,  String headline,  String sub,  int amount)?  $default,) {final _that = this;
switch (_that) {
case _FeeCard() when $default != null:
return $default(_that.state,_that.headline,_that.sub,_that.amount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FeeCard implements FeeCard {
  const _FeeCard({@JsonKey(unknownEnumValue: FeeState.due) required this.state, required this.headline, required this.sub, required this.amount});
  factory _FeeCard.fromJson(Map<String, dynamic> json) => _$FeeCardFromJson(json);

@override@JsonKey(unknownEnumValue: FeeState.due) final  FeeState state;
/// "₹15,000 overdue" / "All fees cleared"
@override final  String headline;
@override final  String sub;
@override final  int amount;

/// Create a copy of FeeCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeeCardCopyWith<_FeeCard> get copyWith => __$FeeCardCopyWithImpl<_FeeCard>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FeeCardToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeeCard&&(identical(other.state, state) || other.state == state)&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.sub, sub) || other.sub == sub)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,state,headline,sub,amount);
}

@override
String toString() {
    return 'FeeCard(state: $state, headline: $headline, sub: $sub, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$FeeCardCopyWith<$Res> implements $FeeCardCopyWith<$Res> {
  factory _$FeeCardCopyWith(_FeeCard value, $Res Function(_FeeCard) _then) = __$FeeCardCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(unknownEnumValue: FeeState.due) FeeState state, String headline, String sub, int amount
});




}
/// @nodoc
class __$FeeCardCopyWithImpl<$Res>
    implements _$FeeCardCopyWith<$Res> {
  __$FeeCardCopyWithImpl(this._self, this._then);

  final _FeeCard _self;
  final $Res Function(_FeeCard) _then;

/// Create a copy of FeeCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? state = null,Object? headline = null,Object? sub = null,Object? amount = null,}) {
  return _then(_FeeCard(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as FeeState,headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,sub: null == sub ? _self.sub : sub // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$PayInfo {

 String get studentId; String get studentName; String get firstName; String get instalmentLabel;/// "Instalment 2 · ₹15,000"
 String get title;/// "due 10 Oct · 1 day overdue"
 String get dueLine; bool get overdue; int get nextDue; int get full; int get minPartial;/// razorpay | sandbox
 String get gateway; String get gatewayLabel;
/// Create a copy of PayInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PayInfoCopyWith<PayInfo> get copyWith => _$PayInfoCopyWithImpl<PayInfo>(this as PayInfo, _$identity);

  /// Serializes this PayInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PayInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PayInfo&&(identical(other.studentId, _this.studentId) || other.studentId == _this.studentId)&&(identical(other.studentName, _this.studentName) || other.studentName == _this.studentName)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.instalmentLabel, _this.instalmentLabel) || other.instalmentLabel == _this.instalmentLabel)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.dueLine, _this.dueLine) || other.dueLine == _this.dueLine)&&(identical(other.overdue, _this.overdue) || other.overdue == _this.overdue)&&(identical(other.nextDue, _this.nextDue) || other.nextDue == _this.nextDue)&&(identical(other.full, _this.full) || other.full == _this.full)&&(identical(other.minPartial, _this.minPartial) || other.minPartial == _this.minPartial)&&(identical(other.gateway, _this.gateway) || other.gateway == _this.gateway)&&(identical(other.gatewayLabel, _this.gatewayLabel) || other.gatewayLabel == _this.gatewayLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PayInfo;
  return Object.hash(runtimeType,_this.studentId,_this.studentName,_this.firstName,_this.instalmentLabel,_this.title,_this.dueLine,_this.overdue,_this.nextDue,_this.full,_this.minPartial,_this.gateway,_this.gatewayLabel);
}

@override
String toString() {
  final _this = this as PayInfo;
  return 'PayInfo(studentId: ${_this.studentId}, studentName: ${_this.studentName}, firstName: ${_this.firstName}, instalmentLabel: ${_this.instalmentLabel}, title: ${_this.title}, dueLine: ${_this.dueLine}, overdue: ${_this.overdue}, nextDue: ${_this.nextDue}, full: ${_this.full}, minPartial: ${_this.minPartial}, gateway: ${_this.gateway}, gatewayLabel: ${_this.gatewayLabel})';
}


}

/// @nodoc
abstract mixin class $PayInfoCopyWith<$Res>  {
  factory $PayInfoCopyWith(PayInfo value, $Res Function(PayInfo) _then) = _$PayInfoCopyWithImpl;
@useResult
$Res call({
 String studentId, String studentName, String firstName, String instalmentLabel, String title, String dueLine, bool overdue, int nextDue, int full, int minPartial, String gateway, String gatewayLabel
});




}
/// @nodoc
class _$PayInfoCopyWithImpl<$Res>
    implements $PayInfoCopyWith<$Res> {
  _$PayInfoCopyWithImpl(this._self, this._then);

  final PayInfo _self;
  final $Res Function(PayInfo) _then;

/// Create a copy of PayInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? studentId = null,Object? studentName = null,Object? firstName = null,Object? instalmentLabel = null,Object? title = null,Object? dueLine = null,Object? overdue = null,Object? nextDue = null,Object? full = null,Object? minPartial = null,Object? gateway = null,Object? gatewayLabel = null,}) {
  return _then(PayInfo(
studentId: null == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as String,studentName: null == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,instalmentLabel: null == instalmentLabel ? _self.instalmentLabel : instalmentLabel // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,dueLine: null == dueLine ? _self.dueLine : dueLine // ignore: cast_nullable_to_non_nullable
as String,overdue: null == overdue ? _self.overdue : overdue // ignore: cast_nullable_to_non_nullable
as bool,nextDue: null == nextDue ? _self.nextDue : nextDue // ignore: cast_nullable_to_non_nullable
as int,full: null == full ? _self.full : full // ignore: cast_nullable_to_non_nullable
as int,minPartial: null == minPartial ? _self.minPartial : minPartial // ignore: cast_nullable_to_non_nullable
as int,gateway: null == gateway ? _self.gateway : gateway // ignore: cast_nullable_to_non_nullable
as String,gatewayLabel: null == gatewayLabel ? _self.gatewayLabel : gatewayLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PayInfo].
extension PayInfoPatterns on PayInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PayInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PayInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PayInfo value)  $default,){
final _that = this;
switch (_that) {
case _PayInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PayInfo value)?  $default,){
final _that = this;
switch (_that) {
case _PayInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String studentId,  String studentName,  String firstName,  String instalmentLabel,  String title,  String dueLine,  bool overdue,  int nextDue,  int full,  int minPartial,  String gateway,  String gatewayLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PayInfo() when $default != null:
return $default(_that.studentId,_that.studentName,_that.firstName,_that.instalmentLabel,_that.title,_that.dueLine,_that.overdue,_that.nextDue,_that.full,_that.minPartial,_that.gateway,_that.gatewayLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String studentId,  String studentName,  String firstName,  String instalmentLabel,  String title,  String dueLine,  bool overdue,  int nextDue,  int full,  int minPartial,  String gateway,  String gatewayLabel)  $default,) {final _that = this;
switch (_that) {
case _PayInfo():
return $default(_that.studentId,_that.studentName,_that.firstName,_that.instalmentLabel,_that.title,_that.dueLine,_that.overdue,_that.nextDue,_that.full,_that.minPartial,_that.gateway,_that.gatewayLabel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String studentId,  String studentName,  String firstName,  String instalmentLabel,  String title,  String dueLine,  bool overdue,  int nextDue,  int full,  int minPartial,  String gateway,  String gatewayLabel)?  $default,) {final _that = this;
switch (_that) {
case _PayInfo() when $default != null:
return $default(_that.studentId,_that.studentName,_that.firstName,_that.instalmentLabel,_that.title,_that.dueLine,_that.overdue,_that.nextDue,_that.full,_that.minPartial,_that.gateway,_that.gatewayLabel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PayInfo extends PayInfo {
  const _PayInfo({required this.studentId, required this.studentName, required this.firstName, required this.instalmentLabel, required this.title, required this.dueLine, required this.overdue, required this.nextDue, required this.full, required this.minPartial, required this.gateway, required this.gatewayLabel}): super._();
  factory _PayInfo.fromJson(Map<String, dynamic> json) => _$PayInfoFromJson(json);

@override final  String studentId;
@override final  String studentName;
@override final  String firstName;
@override final  String instalmentLabel;
/// "Instalment 2 · ₹15,000"
@override final  String title;
/// "due 10 Oct · 1 day overdue"
@override final  String dueLine;
@override final  bool overdue;
@override final  int nextDue;
@override final  int full;
@override final  int minPartial;
/// razorpay | sandbox
@override final  String gateway;
@override final  String gatewayLabel;

/// Create a copy of PayInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PayInfoCopyWith<_PayInfo> get copyWith => __$PayInfoCopyWithImpl<_PayInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PayInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PayInfo&&(identical(other.studentId, studentId) || other.studentId == studentId)&&(identical(other.studentName, studentName) || other.studentName == studentName)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.instalmentLabel, instalmentLabel) || other.instalmentLabel == instalmentLabel)&&(identical(other.title, title) || other.title == title)&&(identical(other.dueLine, dueLine) || other.dueLine == dueLine)&&(identical(other.overdue, overdue) || other.overdue == overdue)&&(identical(other.nextDue, nextDue) || other.nextDue == nextDue)&&(identical(other.full, full) || other.full == full)&&(identical(other.minPartial, minPartial) || other.minPartial == minPartial)&&(identical(other.gateway, gateway) || other.gateway == gateway)&&(identical(other.gatewayLabel, gatewayLabel) || other.gatewayLabel == gatewayLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,studentId,studentName,firstName,instalmentLabel,title,dueLine,overdue,nextDue,full,minPartial,gateway,gatewayLabel);
}

@override
String toString() {
    return 'PayInfo(studentId: $studentId, studentName: $studentName, firstName: $firstName, instalmentLabel: $instalmentLabel, title: $title, dueLine: $dueLine, overdue: $overdue, nextDue: $nextDue, full: $full, minPartial: $minPartial, gateway: $gateway, gatewayLabel: $gatewayLabel)';
}


}

/// @nodoc
abstract mixin class _$PayInfoCopyWith<$Res> implements $PayInfoCopyWith<$Res> {
  factory _$PayInfoCopyWith(_PayInfo value, $Res Function(_PayInfo) _then) = __$PayInfoCopyWithImpl;
@override @useResult
$Res call({
 String studentId, String studentName, String firstName, String instalmentLabel, String title, String dueLine, bool overdue, int nextDue, int full, int minPartial, String gateway, String gatewayLabel
});




}
/// @nodoc
class __$PayInfoCopyWithImpl<$Res>
    implements _$PayInfoCopyWith<$Res> {
  __$PayInfoCopyWithImpl(this._self, this._then);

  final _PayInfo _self;
  final $Res Function(_PayInfo) _then;

/// Create a copy of PayInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? studentId = null,Object? studentName = null,Object? firstName = null,Object? instalmentLabel = null,Object? title = null,Object? dueLine = null,Object? overdue = null,Object? nextDue = null,Object? full = null,Object? minPartial = null,Object? gateway = null,Object? gatewayLabel = null,}) {
  return _then(_PayInfo(
studentId: null == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as String,studentName: null == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,instalmentLabel: null == instalmentLabel ? _self.instalmentLabel : instalmentLabel // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,dueLine: null == dueLine ? _self.dueLine : dueLine // ignore: cast_nullable_to_non_nullable
as String,overdue: null == overdue ? _self.overdue : overdue // ignore: cast_nullable_to_non_nullable
as bool,nextDue: null == nextDue ? _self.nextDue : nextDue // ignore: cast_nullable_to_non_nullable
as int,full: null == full ? _self.full : full // ignore: cast_nullable_to_non_nullable
as int,minPartial: null == minPartial ? _self.minPartial : minPartial // ignore: cast_nullable_to_non_nullable
as int,gateway: null == gateway ? _self.gateway : gateway // ignore: cast_nullable_to_non_nullable
as String,gatewayLabel: null == gatewayLabel ? _self.gatewayLabel : gatewayLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$FeeInstalmentRow {

 String get id; String get name; String get sub; int get amount; String get tag;@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant get tagVariant; bool get highlight;
/// Create a copy of FeeInstalmentRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeeInstalmentRowCopyWith<FeeInstalmentRow> get copyWith => _$FeeInstalmentRowCopyWithImpl<FeeInstalmentRow>(this as FeeInstalmentRow, _$identity);

  /// Serializes this FeeInstalmentRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FeeInstalmentRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeeInstalmentRow&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.sub, _this.sub) || other.sub == _this.sub)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.tag, _this.tag) || other.tag == _this.tag)&&(identical(other.tagVariant, _this.tagVariant) || other.tagVariant == _this.tagVariant)&&(identical(other.highlight, _this.highlight) || other.highlight == _this.highlight));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FeeInstalmentRow;
  return Object.hash(runtimeType,_this.id,_this.name,_this.sub,_this.amount,_this.tag,_this.tagVariant,_this.highlight);
}

@override
String toString() {
  final _this = this as FeeInstalmentRow;
  return 'FeeInstalmentRow(id: ${_this.id}, name: ${_this.name}, sub: ${_this.sub}, amount: ${_this.amount}, tag: ${_this.tag}, tagVariant: ${_this.tagVariant}, highlight: ${_this.highlight})';
}


}

/// @nodoc
abstract mixin class $FeeInstalmentRowCopyWith<$Res>  {
  factory $FeeInstalmentRowCopyWith(FeeInstalmentRow value, $Res Function(FeeInstalmentRow) _then) = _$FeeInstalmentRowCopyWithImpl;
@useResult
$Res call({
 String id, String name, String sub, int amount, String tag,@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant tagVariant, bool highlight
});




}
/// @nodoc
class _$FeeInstalmentRowCopyWithImpl<$Res>
    implements $FeeInstalmentRowCopyWith<$Res> {
  _$FeeInstalmentRowCopyWithImpl(this._self, this._then);

  final FeeInstalmentRow _self;
  final $Res Function(FeeInstalmentRow) _then;

/// Create a copy of FeeInstalmentRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? sub = null,Object? amount = null,Object? tag = null,Object? tagVariant = null,Object? highlight = null,}) {
  return _then(FeeInstalmentRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sub: null == sub ? _self.sub : sub // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,tag: null == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String,tagVariant: null == tagVariant ? _self.tagVariant : tagVariant // ignore: cast_nullable_to_non_nullable
as TagVariant,highlight: null == highlight ? _self.highlight : highlight // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FeeInstalmentRow].
extension FeeInstalmentRowPatterns on FeeInstalmentRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeeInstalmentRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeeInstalmentRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeeInstalmentRow value)  $default,){
final _that = this;
switch (_that) {
case _FeeInstalmentRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeeInstalmentRow value)?  $default,){
final _that = this;
switch (_that) {
case _FeeInstalmentRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String sub,  int amount,  String tag, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant,  bool highlight)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeeInstalmentRow() when $default != null:
return $default(_that.id,_that.name,_that.sub,_that.amount,_that.tag,_that.tagVariant,_that.highlight);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String sub,  int amount,  String tag, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant,  bool highlight)  $default,) {final _that = this;
switch (_that) {
case _FeeInstalmentRow():
return $default(_that.id,_that.name,_that.sub,_that.amount,_that.tag,_that.tagVariant,_that.highlight);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String sub,  int amount,  String tag, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant,  bool highlight)?  $default,) {final _that = this;
switch (_that) {
case _FeeInstalmentRow() when $default != null:
return $default(_that.id,_that.name,_that.sub,_that.amount,_that.tag,_that.tagVariant,_that.highlight);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FeeInstalmentRow implements FeeInstalmentRow {
  const _FeeInstalmentRow({required this.id, required this.name, required this.sub, required this.amount, required this.tag, @JsonKey(unknownEnumValue: TagVariant.neutral) required this.tagVariant, required this.highlight});
  factory _FeeInstalmentRow.fromJson(Map<String, dynamic> json) => _$FeeInstalmentRowFromJson(json);

@override final  String id;
@override final  String name;
@override final  String sub;
@override final  int amount;
@override final  String tag;
@override@JsonKey(unknownEnumValue: TagVariant.neutral) final  TagVariant tagVariant;
@override final  bool highlight;

/// Create a copy of FeeInstalmentRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeeInstalmentRowCopyWith<_FeeInstalmentRow> get copyWith => __$FeeInstalmentRowCopyWithImpl<_FeeInstalmentRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FeeInstalmentRowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeeInstalmentRow&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.sub, sub) || other.sub == sub)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.tag, tag) || other.tag == tag)&&(identical(other.tagVariant, tagVariant) || other.tagVariant == tagVariant)&&(identical(other.highlight, highlight) || other.highlight == highlight));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,sub,amount,tag,tagVariant,highlight);
}

@override
String toString() {
    return 'FeeInstalmentRow(id: $id, name: $name, sub: $sub, amount: $amount, tag: $tag, tagVariant: $tagVariant, highlight: $highlight)';
}


}

/// @nodoc
abstract mixin class _$FeeInstalmentRowCopyWith<$Res> implements $FeeInstalmentRowCopyWith<$Res> {
  factory _$FeeInstalmentRowCopyWith(_FeeInstalmentRow value, $Res Function(_FeeInstalmentRow) _then) = __$FeeInstalmentRowCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String sub, int amount, String tag,@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant tagVariant, bool highlight
});




}
/// @nodoc
class __$FeeInstalmentRowCopyWithImpl<$Res>
    implements _$FeeInstalmentRowCopyWith<$Res> {
  __$FeeInstalmentRowCopyWithImpl(this._self, this._then);

  final _FeeInstalmentRow _self;
  final $Res Function(_FeeInstalmentRow) _then;

/// Create a copy of FeeInstalmentRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? sub = null,Object? amount = null,Object? tag = null,Object? tagVariant = null,Object? highlight = null,}) {
  return _then(_FeeInstalmentRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,sub: null == sub ? _self.sub : sub // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,tag: null == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String,tagVariant: null == tagVariant ? _self.tagVariant : tagVariant // ignore: cast_nullable_to_non_nullable
as TagVariant,highlight: null == highlight ? _self.highlight : highlight // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$FeeDocument {

 String get id;/// invoice | receipt | credit_note
 String get kind; String get number; String get sub; String get pdfUrl; String get printUrl;
/// Create a copy of FeeDocument
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeeDocumentCopyWith<FeeDocument> get copyWith => _$FeeDocumentCopyWithImpl<FeeDocument>(this as FeeDocument, _$identity);

  /// Serializes this FeeDocument to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FeeDocument;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeeDocument&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.number, _this.number) || other.number == _this.number)&&(identical(other.sub, _this.sub) || other.sub == _this.sub)&&(identical(other.pdfUrl, _this.pdfUrl) || other.pdfUrl == _this.pdfUrl)&&(identical(other.printUrl, _this.printUrl) || other.printUrl == _this.printUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FeeDocument;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.number,_this.sub,_this.pdfUrl,_this.printUrl);
}

@override
String toString() {
  final _this = this as FeeDocument;
  return 'FeeDocument(id: ${_this.id}, kind: ${_this.kind}, number: ${_this.number}, sub: ${_this.sub}, pdfUrl: ${_this.pdfUrl}, printUrl: ${_this.printUrl})';
}


}

/// @nodoc
abstract mixin class $FeeDocumentCopyWith<$Res>  {
  factory $FeeDocumentCopyWith(FeeDocument value, $Res Function(FeeDocument) _then) = _$FeeDocumentCopyWithImpl;
@useResult
$Res call({
 String id, String kind, String number, String sub, String pdfUrl, String printUrl
});




}
/// @nodoc
class _$FeeDocumentCopyWithImpl<$Res>
    implements $FeeDocumentCopyWith<$Res> {
  _$FeeDocumentCopyWithImpl(this._self, this._then);

  final FeeDocument _self;
  final $Res Function(FeeDocument) _then;

/// Create a copy of FeeDocument
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? number = null,Object? sub = null,Object? pdfUrl = null,Object? printUrl = null,}) {
  return _then(FeeDocument(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String,sub: null == sub ? _self.sub : sub // ignore: cast_nullable_to_non_nullable
as String,pdfUrl: null == pdfUrl ? _self.pdfUrl : pdfUrl // ignore: cast_nullable_to_non_nullable
as String,printUrl: null == printUrl ? _self.printUrl : printUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FeeDocument].
extension FeeDocumentPatterns on FeeDocument {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeeDocument value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeeDocument() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeeDocument value)  $default,){
final _that = this;
switch (_that) {
case _FeeDocument():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeeDocument value)?  $default,){
final _that = this;
switch (_that) {
case _FeeDocument() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String kind,  String number,  String sub,  String pdfUrl,  String printUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeeDocument() when $default != null:
return $default(_that.id,_that.kind,_that.number,_that.sub,_that.pdfUrl,_that.printUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String kind,  String number,  String sub,  String pdfUrl,  String printUrl)  $default,) {final _that = this;
switch (_that) {
case _FeeDocument():
return $default(_that.id,_that.kind,_that.number,_that.sub,_that.pdfUrl,_that.printUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String kind,  String number,  String sub,  String pdfUrl,  String printUrl)?  $default,) {final _that = this;
switch (_that) {
case _FeeDocument() when $default != null:
return $default(_that.id,_that.kind,_that.number,_that.sub,_that.pdfUrl,_that.printUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FeeDocument implements FeeDocument {
  const _FeeDocument({required this.id, required this.kind, required this.number, required this.sub, required this.pdfUrl, required this.printUrl});
  factory _FeeDocument.fromJson(Map<String, dynamic> json) => _$FeeDocumentFromJson(json);

@override final  String id;
/// invoice | receipt | credit_note
@override final  String kind;
@override final  String number;
@override final  String sub;
@override final  String pdfUrl;
@override final  String printUrl;

/// Create a copy of FeeDocument
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeeDocumentCopyWith<_FeeDocument> get copyWith => __$FeeDocumentCopyWithImpl<_FeeDocument>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FeeDocumentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeeDocument&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.number, number) || other.number == number)&&(identical(other.sub, sub) || other.sub == sub)&&(identical(other.pdfUrl, pdfUrl) || other.pdfUrl == pdfUrl)&&(identical(other.printUrl, printUrl) || other.printUrl == printUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,number,sub,pdfUrl,printUrl);
}

@override
String toString() {
    return 'FeeDocument(id: $id, kind: $kind, number: $number, sub: $sub, pdfUrl: $pdfUrl, printUrl: $printUrl)';
}


}

/// @nodoc
abstract mixin class _$FeeDocumentCopyWith<$Res> implements $FeeDocumentCopyWith<$Res> {
  factory _$FeeDocumentCopyWith(_FeeDocument value, $Res Function(_FeeDocument) _then) = __$FeeDocumentCopyWithImpl;
@override @useResult
$Res call({
 String id, String kind, String number, String sub, String pdfUrl, String printUrl
});




}
/// @nodoc
class __$FeeDocumentCopyWithImpl<$Res>
    implements _$FeeDocumentCopyWith<$Res> {
  __$FeeDocumentCopyWithImpl(this._self, this._then);

  final _FeeDocument _self;
  final $Res Function(_FeeDocument) _then;

/// Create a copy of FeeDocument
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? number = null,Object? sub = null,Object? pdfUrl = null,Object? printUrl = null,}) {
  return _then(_FeeDocument(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as String,sub: null == sub ? _self.sub : sub // ignore: cast_nullable_to_non_nullable
as String,pdfUrl: null == pdfUrl ? _self.pdfUrl : pdfUrl // ignore: cast_nullable_to_non_nullable
as String,printUrl: null == printUrl ? _self.printUrl : printUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PortalFees {

 String get studentId; String get enrollmentId; String get studentName; String get kicker; FeeCard get fee; int get outstanding; String get statementUrl; List<FeeInstalmentRow> get instalments; PayInfo? get pay; List<FeeDocument> get documents;
/// Create a copy of PortalFees
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortalFeesCopyWith<PortalFees> get copyWith => _$PortalFeesCopyWithImpl<PortalFees>(this as PortalFees, _$identity);

  /// Serializes this PortalFees to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PortalFees;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortalFees&&(identical(other.studentId, _this.studentId) || other.studentId == _this.studentId)&&(identical(other.enrollmentId, _this.enrollmentId) || other.enrollmentId == _this.enrollmentId)&&(identical(other.studentName, _this.studentName) || other.studentName == _this.studentName)&&(identical(other.kicker, _this.kicker) || other.kicker == _this.kicker)&&(identical(other.fee, _this.fee) || other.fee == _this.fee)&&(identical(other.outstanding, _this.outstanding) || other.outstanding == _this.outstanding)&&(identical(other.statementUrl, _this.statementUrl) || other.statementUrl == _this.statementUrl)&&const DeepCollectionEquality().equals(other.instalments, _this.instalments)&&(identical(other.pay, _this.pay) || other.pay == _this.pay)&&const DeepCollectionEquality().equals(other.documents, _this.documents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PortalFees;
  return Object.hash(runtimeType,_this.studentId,_this.enrollmentId,_this.studentName,_this.kicker,_this.fee,_this.outstanding,_this.statementUrl,const DeepCollectionEquality().hash(_this.instalments),_this.pay,const DeepCollectionEquality().hash(_this.documents));
}

@override
String toString() {
  final _this = this as PortalFees;
  return 'PortalFees(studentId: ${_this.studentId}, enrollmentId: ${_this.enrollmentId}, studentName: ${_this.studentName}, kicker: ${_this.kicker}, fee: ${_this.fee}, outstanding: ${_this.outstanding}, statementUrl: ${_this.statementUrl}, instalments: ${_this.instalments}, pay: ${_this.pay}, documents: ${_this.documents})';
}


}

/// @nodoc
abstract mixin class $PortalFeesCopyWith<$Res>  {
  factory $PortalFeesCopyWith(PortalFees value, $Res Function(PortalFees) _then) = _$PortalFeesCopyWithImpl;
@useResult
$Res call({
 String studentId, String enrollmentId, String studentName, String kicker, FeeCard fee, int outstanding, String statementUrl, List<FeeInstalmentRow> instalments, PayInfo? pay, List<FeeDocument> documents
});


$FeeCardCopyWith<$Res> get fee;$PayInfoCopyWith<$Res>? get pay;

}
/// @nodoc
class _$PortalFeesCopyWithImpl<$Res>
    implements $PortalFeesCopyWith<$Res> {
  _$PortalFeesCopyWithImpl(this._self, this._then);

  final PortalFees _self;
  final $Res Function(PortalFees) _then;

/// Create a copy of PortalFees
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? studentId = null,Object? enrollmentId = null,Object? studentName = null,Object? kicker = null,Object? fee = null,Object? outstanding = null,Object? statementUrl = null,Object? instalments = null,Object? pay = freezed,Object? documents = null,}) {
  return _then(PortalFees(
studentId: null == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as String,enrollmentId: null == enrollmentId ? _self.enrollmentId : enrollmentId // ignore: cast_nullable_to_non_nullable
as String,studentName: null == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String,kicker: null == kicker ? _self.kicker : kicker // ignore: cast_nullable_to_non_nullable
as String,fee: null == fee ? _self.fee : fee // ignore: cast_nullable_to_non_nullable
as FeeCard,outstanding: null == outstanding ? _self.outstanding : outstanding // ignore: cast_nullable_to_non_nullable
as int,statementUrl: null == statementUrl ? _self.statementUrl : statementUrl // ignore: cast_nullable_to_non_nullable
as String,instalments: null == instalments ? _self.instalments : instalments // ignore: cast_nullable_to_non_nullable
as List<FeeInstalmentRow>,pay: freezed == pay ? _self.pay : pay // ignore: cast_nullable_to_non_nullable
as PayInfo?,documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as List<FeeDocument>,
  ));
}
/// Create a copy of PortalFees
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeeCardCopyWith<$Res> get fee {
  
  return $FeeCardCopyWith<$Res>(_self.fee, (value) {
    return _then(_self.copyWith(fee: value));
  });
}/// Create a copy of PortalFees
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


/// Adds pattern-matching-related methods to [PortalFees].
extension PortalFeesPatterns on PortalFees {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PortalFees value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PortalFees() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PortalFees value)  $default,){
final _that = this;
switch (_that) {
case _PortalFees():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PortalFees value)?  $default,){
final _that = this;
switch (_that) {
case _PortalFees() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String studentId,  String enrollmentId,  String studentName,  String kicker,  FeeCard fee,  int outstanding,  String statementUrl,  List<FeeInstalmentRow> instalments,  PayInfo? pay,  List<FeeDocument> documents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PortalFees() when $default != null:
return $default(_that.studentId,_that.enrollmentId,_that.studentName,_that.kicker,_that.fee,_that.outstanding,_that.statementUrl,_that.instalments,_that.pay,_that.documents);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String studentId,  String enrollmentId,  String studentName,  String kicker,  FeeCard fee,  int outstanding,  String statementUrl,  List<FeeInstalmentRow> instalments,  PayInfo? pay,  List<FeeDocument> documents)  $default,) {final _that = this;
switch (_that) {
case _PortalFees():
return $default(_that.studentId,_that.enrollmentId,_that.studentName,_that.kicker,_that.fee,_that.outstanding,_that.statementUrl,_that.instalments,_that.pay,_that.documents);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String studentId,  String enrollmentId,  String studentName,  String kicker,  FeeCard fee,  int outstanding,  String statementUrl,  List<FeeInstalmentRow> instalments,  PayInfo? pay,  List<FeeDocument> documents)?  $default,) {final _that = this;
switch (_that) {
case _PortalFees() when $default != null:
return $default(_that.studentId,_that.enrollmentId,_that.studentName,_that.kicker,_that.fee,_that.outstanding,_that.statementUrl,_that.instalments,_that.pay,_that.documents);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PortalFees implements PortalFees {
  const _PortalFees({required this.studentId, required this.enrollmentId, required this.studentName, required this.kicker, required this.fee, required this.outstanding, required this.statementUrl,  List<FeeInstalmentRow> instalments = const <FeeInstalmentRow>[], this.pay,  List<FeeDocument> documents = const <FeeDocument>[]}): _instalments = instalments,_documents = documents;
  factory _PortalFees.fromJson(Map<String, dynamic> json) => _$PortalFeesFromJson(json);

@override final  String studentId;
@override final  String enrollmentId;
@override final  String studentName;
@override final  String kicker;
@override final  FeeCard fee;
@override final  int outstanding;
@override final  String statementUrl;
 final  List<FeeInstalmentRow> _instalments;
@override@JsonKey() List<FeeInstalmentRow> get instalments {
  if (_instalments is EqualUnmodifiableListView) return _instalments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_instalments);
}

@override final  PayInfo? pay;
 final  List<FeeDocument> _documents;
@override@JsonKey() List<FeeDocument> get documents {
  if (_documents is EqualUnmodifiableListView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_documents);
}


/// Create a copy of PortalFees
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PortalFeesCopyWith<_PortalFees> get copyWith => __$PortalFeesCopyWithImpl<_PortalFees>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PortalFeesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PortalFees&&(identical(other.studentId, studentId) || other.studentId == studentId)&&(identical(other.enrollmentId, enrollmentId) || other.enrollmentId == enrollmentId)&&(identical(other.studentName, studentName) || other.studentName == studentName)&&(identical(other.kicker, kicker) || other.kicker == kicker)&&(identical(other.fee, fee) || other.fee == fee)&&(identical(other.outstanding, outstanding) || other.outstanding == outstanding)&&(identical(other.statementUrl, statementUrl) || other.statementUrl == statementUrl)&&const DeepCollectionEquality().equals(other.instalments, _instalments)&&(identical(other.pay, pay) || other.pay == pay)&&const DeepCollectionEquality().equals(other.documents, _documents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,studentId,enrollmentId,studentName,kicker,fee,outstanding,statementUrl,const DeepCollectionEquality().hash(_instalments),pay,const DeepCollectionEquality().hash(_documents));
}

@override
String toString() {
    return 'PortalFees(studentId: $studentId, enrollmentId: $enrollmentId, studentName: $studentName, kicker: $kicker, fee: $fee, outstanding: $outstanding, statementUrl: $statementUrl, instalments: $instalments, pay: $pay, documents: $documents)';
}


}

/// @nodoc
abstract mixin class _$PortalFeesCopyWith<$Res> implements $PortalFeesCopyWith<$Res> {
  factory _$PortalFeesCopyWith(_PortalFees value, $Res Function(_PortalFees) _then) = __$PortalFeesCopyWithImpl;
@override @useResult
$Res call({
 String studentId, String enrollmentId, String studentName, String kicker, FeeCard fee, int outstanding, String statementUrl, List<FeeInstalmentRow> instalments, PayInfo? pay, List<FeeDocument> documents
});


@override $FeeCardCopyWith<$Res> get fee;@override $PayInfoCopyWith<$Res>? get pay;

}
/// @nodoc
class __$PortalFeesCopyWithImpl<$Res>
    implements _$PortalFeesCopyWith<$Res> {
  __$PortalFeesCopyWithImpl(this._self, this._then);

  final _PortalFees _self;
  final $Res Function(_PortalFees) _then;

/// Create a copy of PortalFees
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? studentId = null,Object? enrollmentId = null,Object? studentName = null,Object? kicker = null,Object? fee = null,Object? outstanding = null,Object? statementUrl = null,Object? instalments = null,Object? pay = freezed,Object? documents = null,}) {
  return _then(_PortalFees(
studentId: null == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as String,enrollmentId: null == enrollmentId ? _self.enrollmentId : enrollmentId // ignore: cast_nullable_to_non_nullable
as String,studentName: null == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String,kicker: null == kicker ? _self.kicker : kicker // ignore: cast_nullable_to_non_nullable
as String,fee: null == fee ? _self.fee : fee // ignore: cast_nullable_to_non_nullable
as FeeCard,outstanding: null == outstanding ? _self.outstanding : outstanding // ignore: cast_nullable_to_non_nullable
as int,statementUrl: null == statementUrl ? _self.statementUrl : statementUrl // ignore: cast_nullable_to_non_nullable
as String,instalments: null == instalments ? _self._instalments : instalments // ignore: cast_nullable_to_non_nullable
as List<FeeInstalmentRow>,pay: freezed == pay ? _self.pay : pay // ignore: cast_nullable_to_non_nullable
as PayInfo?,documents: null == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as List<FeeDocument>,
  ));
}

/// Create a copy of PortalFees
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeeCardCopyWith<$Res> get fee {
  
  return $FeeCardCopyWith<$Res>(_self.fee, (value) {
    return _then(_self.copyWith(fee: value));
  });
}/// Create a copy of PortalFees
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


/// @nodoc
mixin _$PaymentOrder {

 String get orderId; String get gateway; String get externalOrderId; String? get keyId; int get amount; String get description; String? get sandboxUrl;
/// Create a copy of PaymentOrder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentOrderCopyWith<PaymentOrder> get copyWith => _$PaymentOrderCopyWithImpl<PaymentOrder>(this as PaymentOrder, _$identity);

  /// Serializes this PaymentOrder to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PaymentOrder;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaymentOrder&&(identical(other.orderId, _this.orderId) || other.orderId == _this.orderId)&&(identical(other.gateway, _this.gateway) || other.gateway == _this.gateway)&&(identical(other.externalOrderId, _this.externalOrderId) || other.externalOrderId == _this.externalOrderId)&&(identical(other.keyId, _this.keyId) || other.keyId == _this.keyId)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.sandboxUrl, _this.sandboxUrl) || other.sandboxUrl == _this.sandboxUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PaymentOrder;
  return Object.hash(runtimeType,_this.orderId,_this.gateway,_this.externalOrderId,_this.keyId,_this.amount,_this.description,_this.sandboxUrl);
}

@override
String toString() {
  final _this = this as PaymentOrder;
  return 'PaymentOrder(orderId: ${_this.orderId}, gateway: ${_this.gateway}, externalOrderId: ${_this.externalOrderId}, keyId: ${_this.keyId}, amount: ${_this.amount}, description: ${_this.description}, sandboxUrl: ${_this.sandboxUrl})';
}


}

/// @nodoc
abstract mixin class $PaymentOrderCopyWith<$Res>  {
  factory $PaymentOrderCopyWith(PaymentOrder value, $Res Function(PaymentOrder) _then) = _$PaymentOrderCopyWithImpl;
@useResult
$Res call({
 String orderId, String gateway, String externalOrderId, String? keyId, int amount, String description, String? sandboxUrl
});




}
/// @nodoc
class _$PaymentOrderCopyWithImpl<$Res>
    implements $PaymentOrderCopyWith<$Res> {
  _$PaymentOrderCopyWithImpl(this._self, this._then);

  final PaymentOrder _self;
  final $Res Function(PaymentOrder) _then;

/// Create a copy of PaymentOrder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderId = null,Object? gateway = null,Object? externalOrderId = null,Object? keyId = freezed,Object? amount = null,Object? description = null,Object? sandboxUrl = freezed,}) {
  return _then(PaymentOrder(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,gateway: null == gateway ? _self.gateway : gateway // ignore: cast_nullable_to_non_nullable
as String,externalOrderId: null == externalOrderId ? _self.externalOrderId : externalOrderId // ignore: cast_nullable_to_non_nullable
as String,keyId: freezed == keyId ? _self.keyId : keyId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,sandboxUrl: freezed == sandboxUrl ? _self.sandboxUrl : sandboxUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaymentOrder].
extension PaymentOrderPatterns on PaymentOrder {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaymentOrder value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaymentOrder() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaymentOrder value)  $default,){
final _that = this;
switch (_that) {
case _PaymentOrder():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaymentOrder value)?  $default,){
final _that = this;
switch (_that) {
case _PaymentOrder() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String orderId,  String gateway,  String externalOrderId,  String? keyId,  int amount,  String description,  String? sandboxUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaymentOrder() when $default != null:
return $default(_that.orderId,_that.gateway,_that.externalOrderId,_that.keyId,_that.amount,_that.description,_that.sandboxUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String orderId,  String gateway,  String externalOrderId,  String? keyId,  int amount,  String description,  String? sandboxUrl)  $default,) {final _that = this;
switch (_that) {
case _PaymentOrder():
return $default(_that.orderId,_that.gateway,_that.externalOrderId,_that.keyId,_that.amount,_that.description,_that.sandboxUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String orderId,  String gateway,  String externalOrderId,  String? keyId,  int amount,  String description,  String? sandboxUrl)?  $default,) {final _that = this;
switch (_that) {
case _PaymentOrder() when $default != null:
return $default(_that.orderId,_that.gateway,_that.externalOrderId,_that.keyId,_that.amount,_that.description,_that.sandboxUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PaymentOrder implements PaymentOrder {
  const _PaymentOrder({required this.orderId, required this.gateway, required this.externalOrderId, this.keyId, required this.amount, required this.description, this.sandboxUrl});
  factory _PaymentOrder.fromJson(Map<String, dynamic> json) => _$PaymentOrderFromJson(json);

@override final  String orderId;
@override final  String gateway;
@override final  String externalOrderId;
@override final  String? keyId;
@override final  int amount;
@override final  String description;
@override final  String? sandboxUrl;

/// Create a copy of PaymentOrder
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentOrderCopyWith<_PaymentOrder> get copyWith => __$PaymentOrderCopyWithImpl<_PaymentOrder>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PaymentOrderToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentOrder&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.gateway, gateway) || other.gateway == gateway)&&(identical(other.externalOrderId, externalOrderId) || other.externalOrderId == externalOrderId)&&(identical(other.keyId, keyId) || other.keyId == keyId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.description, description) || other.description == description)&&(identical(other.sandboxUrl, sandboxUrl) || other.sandboxUrl == sandboxUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,orderId,gateway,externalOrderId,keyId,amount,description,sandboxUrl);
}

@override
String toString() {
    return 'PaymentOrder(orderId: $orderId, gateway: $gateway, externalOrderId: $externalOrderId, keyId: $keyId, amount: $amount, description: $description, sandboxUrl: $sandboxUrl)';
}


}

/// @nodoc
abstract mixin class _$PaymentOrderCopyWith<$Res> implements $PaymentOrderCopyWith<$Res> {
  factory _$PaymentOrderCopyWith(_PaymentOrder value, $Res Function(_PaymentOrder) _then) = __$PaymentOrderCopyWithImpl;
@override @useResult
$Res call({
 String orderId, String gateway, String externalOrderId, String? keyId, int amount, String description, String? sandboxUrl
});




}
/// @nodoc
class __$PaymentOrderCopyWithImpl<$Res>
    implements _$PaymentOrderCopyWith<$Res> {
  __$PaymentOrderCopyWithImpl(this._self, this._then);

  final _PaymentOrder _self;
  final $Res Function(_PaymentOrder) _then;

/// Create a copy of PaymentOrder
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderId = null,Object? gateway = null,Object? externalOrderId = null,Object? keyId = freezed,Object? amount = null,Object? description = null,Object? sandboxUrl = freezed,}) {
  return _then(_PaymentOrder(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,gateway: null == gateway ? _self.gateway : gateway // ignore: cast_nullable_to_non_nullable
as String,externalOrderId: null == externalOrderId ? _self.externalOrderId : externalOrderId // ignore: cast_nullable_to_non_nullable
as String,keyId: freezed == keyId ? _self.keyId : keyId // ignore: cast_nullable_to_non_nullable
as String?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,sandboxUrl: freezed == sandboxUrl ? _self.sandboxUrl : sandboxUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$OrderStatus {

 String get orderId;@JsonKey(unknownEnumValue: OrderState.created) OrderState get status; int get amount; String? get receiptNumber; String? get receiptId; bool get feeCleared; DateTime? get paidAt;
/// Create a copy of OrderStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderStatusCopyWith<OrderStatus> get copyWith => _$OrderStatusCopyWithImpl<OrderStatus>(this as OrderStatus, _$identity);

  /// Serializes this OrderStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderStatus&&(identical(other.orderId, _this.orderId) || other.orderId == _this.orderId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.receiptNumber, _this.receiptNumber) || other.receiptNumber == _this.receiptNumber)&&(identical(other.receiptId, _this.receiptId) || other.receiptId == _this.receiptId)&&(identical(other.feeCleared, _this.feeCleared) || other.feeCleared == _this.feeCleared)&&(identical(other.paidAt, _this.paidAt) || other.paidAt == _this.paidAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderStatus;
  return Object.hash(runtimeType,_this.orderId,_this.status,_this.amount,_this.receiptNumber,_this.receiptId,_this.feeCleared,_this.paidAt);
}

@override
String toString() {
  final _this = this as OrderStatus;
  return 'OrderStatus(orderId: ${_this.orderId}, status: ${_this.status}, amount: ${_this.amount}, receiptNumber: ${_this.receiptNumber}, receiptId: ${_this.receiptId}, feeCleared: ${_this.feeCleared}, paidAt: ${_this.paidAt})';
}


}

/// @nodoc
abstract mixin class $OrderStatusCopyWith<$Res>  {
  factory $OrderStatusCopyWith(OrderStatus value, $Res Function(OrderStatus) _then) = _$OrderStatusCopyWithImpl;
@useResult
$Res call({
 String orderId,@JsonKey(unknownEnumValue: OrderState.created) OrderState status, int amount, String? receiptNumber, String? receiptId, bool feeCleared, DateTime? paidAt
});




}
/// @nodoc
class _$OrderStatusCopyWithImpl<$Res>
    implements $OrderStatusCopyWith<$Res> {
  _$OrderStatusCopyWithImpl(this._self, this._then);

  final OrderStatus _self;
  final $Res Function(OrderStatus) _then;

/// Create a copy of OrderStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderId = null,Object? status = null,Object? amount = null,Object? receiptNumber = freezed,Object? receiptId = freezed,Object? feeCleared = null,Object? paidAt = freezed,}) {
  return _then(OrderStatus(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OrderState,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,receiptNumber: freezed == receiptNumber ? _self.receiptNumber : receiptNumber // ignore: cast_nullable_to_non_nullable
as String?,receiptId: freezed == receiptId ? _self.receiptId : receiptId // ignore: cast_nullable_to_non_nullable
as String?,feeCleared: null == feeCleared ? _self.feeCleared : feeCleared // ignore: cast_nullable_to_non_nullable
as bool,paidAt: freezed == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [OrderStatus].
extension OrderStatusPatterns on OrderStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderStatus value)  $default,){
final _that = this;
switch (_that) {
case _OrderStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderStatus value)?  $default,){
final _that = this;
switch (_that) {
case _OrderStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String orderId, @JsonKey(unknownEnumValue: OrderState.created)  OrderState status,  int amount,  String? receiptNumber,  String? receiptId,  bool feeCleared,  DateTime? paidAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderStatus() when $default != null:
return $default(_that.orderId,_that.status,_that.amount,_that.receiptNumber,_that.receiptId,_that.feeCleared,_that.paidAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String orderId, @JsonKey(unknownEnumValue: OrderState.created)  OrderState status,  int amount,  String? receiptNumber,  String? receiptId,  bool feeCleared,  DateTime? paidAt)  $default,) {final _that = this;
switch (_that) {
case _OrderStatus():
return $default(_that.orderId,_that.status,_that.amount,_that.receiptNumber,_that.receiptId,_that.feeCleared,_that.paidAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String orderId, @JsonKey(unknownEnumValue: OrderState.created)  OrderState status,  int amount,  String? receiptNumber,  String? receiptId,  bool feeCleared,  DateTime? paidAt)?  $default,) {final _that = this;
switch (_that) {
case _OrderStatus() when $default != null:
return $default(_that.orderId,_that.status,_that.amount,_that.receiptNumber,_that.receiptId,_that.feeCleared,_that.paidAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderStatus implements OrderStatus {
  const _OrderStatus({required this.orderId, @JsonKey(unknownEnumValue: OrderState.created) required this.status, required this.amount, this.receiptNumber, this.receiptId, required this.feeCleared, this.paidAt});
  factory _OrderStatus.fromJson(Map<String, dynamic> json) => _$OrderStatusFromJson(json);

@override final  String orderId;
@override@JsonKey(unknownEnumValue: OrderState.created) final  OrderState status;
@override final  int amount;
@override final  String? receiptNumber;
@override final  String? receiptId;
@override final  bool feeCleared;
@override final  DateTime? paidAt;

/// Create a copy of OrderStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderStatusCopyWith<_OrderStatus> get copyWith => __$OrderStatusCopyWithImpl<_OrderStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderStatusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderStatus&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.status, status) || other.status == status)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.receiptNumber, receiptNumber) || other.receiptNumber == receiptNumber)&&(identical(other.receiptId, receiptId) || other.receiptId == receiptId)&&(identical(other.feeCleared, feeCleared) || other.feeCleared == feeCleared)&&(identical(other.paidAt, paidAt) || other.paidAt == paidAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,orderId,status,amount,receiptNumber,receiptId,feeCleared,paidAt);
}

@override
String toString() {
    return 'OrderStatus(orderId: $orderId, status: $status, amount: $amount, receiptNumber: $receiptNumber, receiptId: $receiptId, feeCleared: $feeCleared, paidAt: $paidAt)';
}


}

/// @nodoc
abstract mixin class _$OrderStatusCopyWith<$Res> implements $OrderStatusCopyWith<$Res> {
  factory _$OrderStatusCopyWith(_OrderStatus value, $Res Function(_OrderStatus) _then) = __$OrderStatusCopyWithImpl;
@override @useResult
$Res call({
 String orderId,@JsonKey(unknownEnumValue: OrderState.created) OrderState status, int amount, String? receiptNumber, String? receiptId, bool feeCleared, DateTime? paidAt
});




}
/// @nodoc
class __$OrderStatusCopyWithImpl<$Res>
    implements _$OrderStatusCopyWith<$Res> {
  __$OrderStatusCopyWithImpl(this._self, this._then);

  final _OrderStatus _self;
  final $Res Function(_OrderStatus) _then;

/// Create a copy of OrderStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderId = null,Object? status = null,Object? amount = null,Object? receiptNumber = freezed,Object? receiptId = freezed,Object? feeCleared = null,Object? paidAt = freezed,}) {
  return _then(_OrderStatus(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OrderState,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,receiptNumber: freezed == receiptNumber ? _self.receiptNumber : receiptNumber // ignore: cast_nullable_to_non_nullable
as String?,receiptId: freezed == receiptId ? _self.receiptId : receiptId // ignore: cast_nullable_to_non_nullable
as String?,feeCleared: null == feeCleared ? _self.feeCleared : feeCleared // ignore: cast_nullable_to_non_nullable
as bool,paidAt: freezed == paidAt ? _self.paidAt : paidAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
