// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'alerts.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PortalAlert {

 String get id;/// "Absence" / "Fee overdue" / "Payment" / "Marks" …
 String get kind;@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant get tagVariant;/// Ink border for absence & overdue.
 bool get attention; String get when; String get title; String get body; String? get link;
/// Create a copy of PortalAlert
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortalAlertCopyWith<PortalAlert> get copyWith => _$PortalAlertCopyWithImpl<PortalAlert>(this as PortalAlert, _$identity);

  /// Serializes this PortalAlert to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PortalAlert;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortalAlert&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.tagVariant, _this.tagVariant) || other.tagVariant == _this.tagVariant)&&(identical(other.attention, _this.attention) || other.attention == _this.attention)&&(identical(other.when, _this.when) || other.when == _this.when)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.link, _this.link) || other.link == _this.link));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PortalAlert;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.tagVariant,_this.attention,_this.when,_this.title,_this.body,_this.link);
}

@override
String toString() {
  final _this = this as PortalAlert;
  return 'PortalAlert(id: ${_this.id}, kind: ${_this.kind}, tagVariant: ${_this.tagVariant}, attention: ${_this.attention}, when: ${_this.when}, title: ${_this.title}, body: ${_this.body}, link: ${_this.link})';
}


}

/// @nodoc
abstract mixin class $PortalAlertCopyWith<$Res>  {
  factory $PortalAlertCopyWith(PortalAlert value, $Res Function(PortalAlert) _then) = _$PortalAlertCopyWithImpl;
@useResult
$Res call({
 String id, String kind,@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant tagVariant, bool attention, String when, String title, String body, String? link
});




}
/// @nodoc
class _$PortalAlertCopyWithImpl<$Res>
    implements $PortalAlertCopyWith<$Res> {
  _$PortalAlertCopyWithImpl(this._self, this._then);

  final PortalAlert _self;
  final $Res Function(PortalAlert) _then;

/// Create a copy of PortalAlert
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? tagVariant = null,Object? attention = null,Object? when = null,Object? title = null,Object? body = null,Object? link = freezed,}) {
  return _then(PortalAlert(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,tagVariant: null == tagVariant ? _self.tagVariant : tagVariant // ignore: cast_nullable_to_non_nullable
as TagVariant,attention: null == attention ? _self.attention : attention // ignore: cast_nullable_to_non_nullable
as bool,when: null == when ? _self.when : when // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PortalAlert].
extension PortalAlertPatterns on PortalAlert {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PortalAlert value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PortalAlert() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PortalAlert value)  $default,){
final _that = this;
switch (_that) {
case _PortalAlert():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PortalAlert value)?  $default,){
final _that = this;
switch (_that) {
case _PortalAlert() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String kind, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant,  bool attention,  String when,  String title,  String body,  String? link)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PortalAlert() when $default != null:
return $default(_that.id,_that.kind,_that.tagVariant,_that.attention,_that.when,_that.title,_that.body,_that.link);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String kind, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant,  bool attention,  String when,  String title,  String body,  String? link)  $default,) {final _that = this;
switch (_that) {
case _PortalAlert():
return $default(_that.id,_that.kind,_that.tagVariant,_that.attention,_that.when,_that.title,_that.body,_that.link);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String kind, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant,  bool attention,  String when,  String title,  String body,  String? link)?  $default,) {final _that = this;
switch (_that) {
case _PortalAlert() when $default != null:
return $default(_that.id,_that.kind,_that.tagVariant,_that.attention,_that.when,_that.title,_that.body,_that.link);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PortalAlert implements PortalAlert {
  const _PortalAlert({required this.id, required this.kind, @JsonKey(unknownEnumValue: TagVariant.neutral) required this.tagVariant, required this.attention, required this.when, required this.title, required this.body, this.link});
  factory _PortalAlert.fromJson(Map<String, dynamic> json) => _$PortalAlertFromJson(json);

@override final  String id;
/// "Absence" / "Fee overdue" / "Payment" / "Marks" …
@override final  String kind;
@override@JsonKey(unknownEnumValue: TagVariant.neutral) final  TagVariant tagVariant;
/// Ink border for absence & overdue.
@override final  bool attention;
@override final  String when;
@override final  String title;
@override final  String body;
@override final  String? link;

/// Create a copy of PortalAlert
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PortalAlertCopyWith<_PortalAlert> get copyWith => __$PortalAlertCopyWithImpl<_PortalAlert>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PortalAlertToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PortalAlert&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.tagVariant, tagVariant) || other.tagVariant == tagVariant)&&(identical(other.attention, attention) || other.attention == attention)&&(identical(other.when, when) || other.when == when)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.link, link) || other.link == link));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,tagVariant,attention,when,title,body,link);
}

@override
String toString() {
    return 'PortalAlert(id: $id, kind: $kind, tagVariant: $tagVariant, attention: $attention, when: $when, title: $title, body: $body, link: $link)';
}


}

/// @nodoc
abstract mixin class _$PortalAlertCopyWith<$Res> implements $PortalAlertCopyWith<$Res> {
  factory _$PortalAlertCopyWith(_PortalAlert value, $Res Function(_PortalAlert) _then) = __$PortalAlertCopyWithImpl;
@override @useResult
$Res call({
 String id, String kind,@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant tagVariant, bool attention, String when, String title, String body, String? link
});




}
/// @nodoc
class __$PortalAlertCopyWithImpl<$Res>
    implements _$PortalAlertCopyWith<$Res> {
  __$PortalAlertCopyWithImpl(this._self, this._then);

  final _PortalAlert _self;
  final $Res Function(_PortalAlert) _then;

/// Create a copy of PortalAlert
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? tagVariant = null,Object? attention = null,Object? when = null,Object? title = null,Object? body = null,Object? link = freezed,}) {
  return _then(_PortalAlert(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,tagVariant: null == tagVariant ? _self.tagVariant : tagVariant // ignore: cast_nullable_to_non_nullable
as TagVariant,attention: null == attention ? _self.attention : attention // ignore: cast_nullable_to_non_nullable
as bool,when: null == when ? _self.when : when // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AlertChannel {

 String get label; String get value;@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant get tagVariant;
/// Create a copy of AlertChannel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlertChannelCopyWith<AlertChannel> get copyWith => _$AlertChannelCopyWithImpl<AlertChannel>(this as AlertChannel, _$identity);

  /// Serializes this AlertChannel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AlertChannel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AlertChannel&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.tagVariant, _this.tagVariant) || other.tagVariant == _this.tagVariant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AlertChannel;
  return Object.hash(runtimeType,_this.label,_this.value,_this.tagVariant);
}

@override
String toString() {
  final _this = this as AlertChannel;
  return 'AlertChannel(label: ${_this.label}, value: ${_this.value}, tagVariant: ${_this.tagVariant})';
}


}

/// @nodoc
abstract mixin class $AlertChannelCopyWith<$Res>  {
  factory $AlertChannelCopyWith(AlertChannel value, $Res Function(AlertChannel) _then) = _$AlertChannelCopyWithImpl;
@useResult
$Res call({
 String label, String value,@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant tagVariant
});




}
/// @nodoc
class _$AlertChannelCopyWithImpl<$Res>
    implements $AlertChannelCopyWith<$Res> {
  _$AlertChannelCopyWithImpl(this._self, this._then);

  final AlertChannel _self;
  final $Res Function(AlertChannel) _then;

/// Create a copy of AlertChannel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? value = null,Object? tagVariant = null,}) {
  return _then(AlertChannel(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,tagVariant: null == tagVariant ? _self.tagVariant : tagVariant // ignore: cast_nullable_to_non_nullable
as TagVariant,
  ));
}

}


/// Adds pattern-matching-related methods to [AlertChannel].
extension AlertChannelPatterns on AlertChannel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AlertChannel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AlertChannel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AlertChannel value)  $default,){
final _that = this;
switch (_that) {
case _AlertChannel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AlertChannel value)?  $default,){
final _that = this;
switch (_that) {
case _AlertChannel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  String value, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AlertChannel() when $default != null:
return $default(_that.label,_that.value,_that.tagVariant);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  String value, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant)  $default,) {final _that = this;
switch (_that) {
case _AlertChannel():
return $default(_that.label,_that.value,_that.tagVariant);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  String value, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant)?  $default,) {final _that = this;
switch (_that) {
case _AlertChannel() when $default != null:
return $default(_that.label,_that.value,_that.tagVariant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AlertChannel implements AlertChannel {
  const _AlertChannel({required this.label, required this.value, @JsonKey(unknownEnumValue: TagVariant.neutral) required this.tagVariant});
  factory _AlertChannel.fromJson(Map<String, dynamic> json) => _$AlertChannelFromJson(json);

@override final  String label;
@override final  String value;
@override@JsonKey(unknownEnumValue: TagVariant.neutral) final  TagVariant tagVariant;

/// Create a copy of AlertChannel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlertChannelCopyWith<_AlertChannel> get copyWith => __$AlertChannelCopyWithImpl<_AlertChannel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AlertChannelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AlertChannel&&(identical(other.label, label) || other.label == label)&&(identical(other.value, value) || other.value == value)&&(identical(other.tagVariant, tagVariant) || other.tagVariant == tagVariant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label,value,tagVariant);
}

@override
String toString() {
    return 'AlertChannel(label: $label, value: $value, tagVariant: $tagVariant)';
}


}

/// @nodoc
abstract mixin class _$AlertChannelCopyWith<$Res> implements $AlertChannelCopyWith<$Res> {
  factory _$AlertChannelCopyWith(_AlertChannel value, $Res Function(_AlertChannel) _then) = __$AlertChannelCopyWithImpl;
@override @useResult
$Res call({
 String label, String value,@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant tagVariant
});




}
/// @nodoc
class __$AlertChannelCopyWithImpl<$Res>
    implements _$AlertChannelCopyWith<$Res> {
  __$AlertChannelCopyWithImpl(this._self, this._then);

  final _AlertChannel _self;
  final $Res Function(_AlertChannel) _then;

/// Create a copy of AlertChannel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? value = null,Object? tagVariant = null,}) {
  return _then(_AlertChannel(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,tagVariant: null == tagVariant ? _self.tagVariant : tagVariant // ignore: cast_nullable_to_non_nullable
as TagVariant,
  ));
}


}


/// @nodoc
mixin _$PortalAlerts {

 String get kicker; List<PortalAlert> get items; List<AlertChannel> get channels;
/// Create a copy of PortalAlerts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortalAlertsCopyWith<PortalAlerts> get copyWith => _$PortalAlertsCopyWithImpl<PortalAlerts>(this as PortalAlerts, _$identity);

  /// Serializes this PortalAlerts to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PortalAlerts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortalAlerts&&(identical(other.kicker, _this.kicker) || other.kicker == _this.kicker)&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.channels, _this.channels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PortalAlerts;
  return Object.hash(runtimeType,_this.kicker,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.channels));
}

@override
String toString() {
  final _this = this as PortalAlerts;
  return 'PortalAlerts(kicker: ${_this.kicker}, items: ${_this.items}, channels: ${_this.channels})';
}


}

/// @nodoc
abstract mixin class $PortalAlertsCopyWith<$Res>  {
  factory $PortalAlertsCopyWith(PortalAlerts value, $Res Function(PortalAlerts) _then) = _$PortalAlertsCopyWithImpl;
@useResult
$Res call({
 String kicker, List<PortalAlert> items, List<AlertChannel> channels
});




}
/// @nodoc
class _$PortalAlertsCopyWithImpl<$Res>
    implements $PortalAlertsCopyWith<$Res> {
  _$PortalAlertsCopyWithImpl(this._self, this._then);

  final PortalAlerts _self;
  final $Res Function(PortalAlerts) _then;

/// Create a copy of PortalAlerts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kicker = null,Object? items = null,Object? channels = null,}) {
  return _then(PortalAlerts(
kicker: null == kicker ? _self.kicker : kicker // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<PortalAlert>,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as List<AlertChannel>,
  ));
}

}


/// Adds pattern-matching-related methods to [PortalAlerts].
extension PortalAlertsPatterns on PortalAlerts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PortalAlerts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PortalAlerts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PortalAlerts value)  $default,){
final _that = this;
switch (_that) {
case _PortalAlerts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PortalAlerts value)?  $default,){
final _that = this;
switch (_that) {
case _PortalAlerts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kicker,  List<PortalAlert> items,  List<AlertChannel> channels)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PortalAlerts() when $default != null:
return $default(_that.kicker,_that.items,_that.channels);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kicker,  List<PortalAlert> items,  List<AlertChannel> channels)  $default,) {final _that = this;
switch (_that) {
case _PortalAlerts():
return $default(_that.kicker,_that.items,_that.channels);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kicker,  List<PortalAlert> items,  List<AlertChannel> channels)?  $default,) {final _that = this;
switch (_that) {
case _PortalAlerts() when $default != null:
return $default(_that.kicker,_that.items,_that.channels);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PortalAlerts implements PortalAlerts {
  const _PortalAlerts({required this.kicker,  List<PortalAlert> items = const <PortalAlert>[],  List<AlertChannel> channels = const <AlertChannel>[]}): _items = items,_channels = channels;
  factory _PortalAlerts.fromJson(Map<String, dynamic> json) => _$PortalAlertsFromJson(json);

@override final  String kicker;
 final  List<PortalAlert> _items;
@override@JsonKey() List<PortalAlert> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<AlertChannel> _channels;
@override@JsonKey() List<AlertChannel> get channels {
  if (_channels is EqualUnmodifiableListView) return _channels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_channels);
}


/// Create a copy of PortalAlerts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PortalAlertsCopyWith<_PortalAlerts> get copyWith => __$PortalAlertsCopyWithImpl<_PortalAlerts>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PortalAlertsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PortalAlerts&&(identical(other.kicker, kicker) || other.kicker == kicker)&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.channels, _channels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kicker,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_channels));
}

@override
String toString() {
    return 'PortalAlerts(kicker: $kicker, items: $items, channels: $channels)';
}


}

/// @nodoc
abstract mixin class _$PortalAlertsCopyWith<$Res> implements $PortalAlertsCopyWith<$Res> {
  factory _$PortalAlertsCopyWith(_PortalAlerts value, $Res Function(_PortalAlerts) _then) = __$PortalAlertsCopyWithImpl;
@override @useResult
$Res call({
 String kicker, List<PortalAlert> items, List<AlertChannel> channels
});




}
/// @nodoc
class __$PortalAlertsCopyWithImpl<$Res>
    implements _$PortalAlertsCopyWith<$Res> {
  __$PortalAlertsCopyWithImpl(this._self, this._then);

  final _PortalAlerts _self;
  final $Res Function(_PortalAlerts) _then;

/// Create a copy of PortalAlerts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kicker = null,Object? items = null,Object? channels = null,}) {
  return _then(_PortalAlerts(
kicker: null == kicker ? _self.kicker : kicker // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<PortalAlert>,channels: null == channels ? _self._channels : channels // ignore: cast_nullable_to_non_nullable
as List<AlertChannel>,
  ));
}


}

// dart format on
