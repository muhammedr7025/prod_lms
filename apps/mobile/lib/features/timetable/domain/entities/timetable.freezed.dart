// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'timetable.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TimetableItem {

 String get id;@JsonKey(unknownEnumValue: TimetableKind.classSession) TimetableKind get kind; String get title; String get sub; String get tag;@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant get tagVariant;
/// Create a copy of TimetableItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimetableItemCopyWith<TimetableItem> get copyWith => _$TimetableItemCopyWithImpl<TimetableItem>(this as TimetableItem, _$identity);

  /// Serializes this TimetableItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TimetableItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimetableItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.sub, _this.sub) || other.sub == _this.sub)&&(identical(other.tag, _this.tag) || other.tag == _this.tag)&&(identical(other.tagVariant, _this.tagVariant) || other.tagVariant == _this.tagVariant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TimetableItem;
  return Object.hash(runtimeType,_this.id,_this.kind,_this.title,_this.sub,_this.tag,_this.tagVariant);
}

@override
String toString() {
  final _this = this as TimetableItem;
  return 'TimetableItem(id: ${_this.id}, kind: ${_this.kind}, title: ${_this.title}, sub: ${_this.sub}, tag: ${_this.tag}, tagVariant: ${_this.tagVariant})';
}


}

/// @nodoc
abstract mixin class $TimetableItemCopyWith<$Res>  {
  factory $TimetableItemCopyWith(TimetableItem value, $Res Function(TimetableItem) _then) = _$TimetableItemCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(unknownEnumValue: TimetableKind.classSession) TimetableKind kind, String title, String sub, String tag,@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant tagVariant
});




}
/// @nodoc
class _$TimetableItemCopyWithImpl<$Res>
    implements $TimetableItemCopyWith<$Res> {
  _$TimetableItemCopyWithImpl(this._self, this._then);

  final TimetableItem _self;
  final $Res Function(TimetableItem) _then;

/// Create a copy of TimetableItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,Object? title = null,Object? sub = null,Object? tag = null,Object? tagVariant = null,}) {
  return _then(TimetableItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as TimetableKind,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,sub: null == sub ? _self.sub : sub // ignore: cast_nullable_to_non_nullable
as String,tag: null == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String,tagVariant: null == tagVariant ? _self.tagVariant : tagVariant // ignore: cast_nullable_to_non_nullable
as TagVariant,
  ));
}

}


/// Adds pattern-matching-related methods to [TimetableItem].
extension TimetableItemPatterns on TimetableItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimetableItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimetableItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimetableItem value)  $default,){
final _that = this;
switch (_that) {
case _TimetableItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimetableItem value)?  $default,){
final _that = this;
switch (_that) {
case _TimetableItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(unknownEnumValue: TimetableKind.classSession)  TimetableKind kind,  String title,  String sub,  String tag, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimetableItem() when $default != null:
return $default(_that.id,_that.kind,_that.title,_that.sub,_that.tag,_that.tagVariant);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(unknownEnumValue: TimetableKind.classSession)  TimetableKind kind,  String title,  String sub,  String tag, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant)  $default,) {final _that = this;
switch (_that) {
case _TimetableItem():
return $default(_that.id,_that.kind,_that.title,_that.sub,_that.tag,_that.tagVariant);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(unknownEnumValue: TimetableKind.classSession)  TimetableKind kind,  String title,  String sub,  String tag, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant)?  $default,) {final _that = this;
switch (_that) {
case _TimetableItem() when $default != null:
return $default(_that.id,_that.kind,_that.title,_that.sub,_that.tag,_that.tagVariant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TimetableItem implements TimetableItem {
  const _TimetableItem({required this.id, @JsonKey(unknownEnumValue: TimetableKind.classSession) required this.kind, required this.title, required this.sub, required this.tag, @JsonKey(unknownEnumValue: TagVariant.neutral) required this.tagVariant});
  factory _TimetableItem.fromJson(Map<String, dynamic> json) => _$TimetableItemFromJson(json);

@override final  String id;
@override@JsonKey(unknownEnumValue: TimetableKind.classSession) final  TimetableKind kind;
@override final  String title;
@override final  String sub;
@override final  String tag;
@override@JsonKey(unknownEnumValue: TagVariant.neutral) final  TagVariant tagVariant;

/// Create a copy of TimetableItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimetableItemCopyWith<_TimetableItem> get copyWith => __$TimetableItemCopyWithImpl<_TimetableItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TimetableItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimetableItem&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.title, title) || other.title == title)&&(identical(other.sub, sub) || other.sub == sub)&&(identical(other.tag, tag) || other.tag == tag)&&(identical(other.tagVariant, tagVariant) || other.tagVariant == tagVariant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kind,title,sub,tag,tagVariant);
}

@override
String toString() {
    return 'TimetableItem(id: $id, kind: $kind, title: $title, sub: $sub, tag: $tag, tagVariant: $tagVariant)';
}


}

/// @nodoc
abstract mixin class _$TimetableItemCopyWith<$Res> implements $TimetableItemCopyWith<$Res> {
  factory _$TimetableItemCopyWith(_TimetableItem value, $Res Function(_TimetableItem) _then) = __$TimetableItemCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(unknownEnumValue: TimetableKind.classSession) TimetableKind kind, String title, String sub, String tag,@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant tagVariant
});




}
/// @nodoc
class __$TimetableItemCopyWithImpl<$Res>
    implements _$TimetableItemCopyWith<$Res> {
  __$TimetableItemCopyWithImpl(this._self, this._then);

  final _TimetableItem _self;
  final $Res Function(_TimetableItem) _then;

/// Create a copy of TimetableItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,Object? title = null,Object? sub = null,Object? tag = null,Object? tagVariant = null,}) {
  return _then(_TimetableItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as TimetableKind,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,sub: null == sub ? _self.sub : sub // ignore: cast_nullable_to_non_nullable
as String,tag: null == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String,tagVariant: null == tagVariant ? _self.tagVariant : tagVariant // ignore: cast_nullable_to_non_nullable
as TagVariant,
  ));
}


}


/// @nodoc
mixin _$TimetableDay {

 String get date;/// "Mon 13 Oct"
 String get label; bool get today; bool get past; List<TimetableItem> get items;
/// Create a copy of TimetableDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimetableDayCopyWith<TimetableDay> get copyWith => _$TimetableDayCopyWithImpl<TimetableDay>(this as TimetableDay, _$identity);

  /// Serializes this TimetableDay to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TimetableDay;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimetableDay&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.today, _this.today) || other.today == _this.today)&&(identical(other.past, _this.past) || other.past == _this.past)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TimetableDay;
  return Object.hash(runtimeType,_this.date,_this.label,_this.today,_this.past,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as TimetableDay;
  return 'TimetableDay(date: ${_this.date}, label: ${_this.label}, today: ${_this.today}, past: ${_this.past}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $TimetableDayCopyWith<$Res>  {
  factory $TimetableDayCopyWith(TimetableDay value, $Res Function(TimetableDay) _then) = _$TimetableDayCopyWithImpl;
@useResult
$Res call({
 String date, String label, bool today, bool past, List<TimetableItem> items
});




}
/// @nodoc
class _$TimetableDayCopyWithImpl<$Res>
    implements $TimetableDayCopyWith<$Res> {
  _$TimetableDayCopyWithImpl(this._self, this._then);

  final TimetableDay _self;
  final $Res Function(TimetableDay) _then;

/// Create a copy of TimetableDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? label = null,Object? today = null,Object? past = null,Object? items = null,}) {
  return _then(TimetableDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as bool,past: null == past ? _self.past : past // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<TimetableItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [TimetableDay].
extension TimetableDayPatterns on TimetableDay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimetableDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimetableDay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimetableDay value)  $default,){
final _that = this;
switch (_that) {
case _TimetableDay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimetableDay value)?  $default,){
final _that = this;
switch (_that) {
case _TimetableDay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  String label,  bool today,  bool past,  List<TimetableItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimetableDay() when $default != null:
return $default(_that.date,_that.label,_that.today,_that.past,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  String label,  bool today,  bool past,  List<TimetableItem> items)  $default,) {final _that = this;
switch (_that) {
case _TimetableDay():
return $default(_that.date,_that.label,_that.today,_that.past,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  String label,  bool today,  bool past,  List<TimetableItem> items)?  $default,) {final _that = this;
switch (_that) {
case _TimetableDay() when $default != null:
return $default(_that.date,_that.label,_that.today,_that.past,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TimetableDay implements TimetableDay {
  const _TimetableDay({required this.date, required this.label, required this.today, required this.past,  List<TimetableItem> items = const <TimetableItem>[]}): _items = items;
  factory _TimetableDay.fromJson(Map<String, dynamic> json) => _$TimetableDayFromJson(json);

@override final  String date;
/// "Mon 13 Oct"
@override final  String label;
@override final  bool today;
@override final  bool past;
 final  List<TimetableItem> _items;
@override@JsonKey() List<TimetableItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of TimetableDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimetableDayCopyWith<_TimetableDay> get copyWith => __$TimetableDayCopyWithImpl<_TimetableDay>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TimetableDayToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimetableDay&&(identical(other.date, date) || other.date == date)&&(identical(other.label, label) || other.label == label)&&(identical(other.today, today) || other.today == today)&&(identical(other.past, past) || other.past == past)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,label,today,past,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'TimetableDay(date: $date, label: $label, today: $today, past: $past, items: $items)';
}


}

/// @nodoc
abstract mixin class _$TimetableDayCopyWith<$Res> implements $TimetableDayCopyWith<$Res> {
  factory _$TimetableDayCopyWith(_TimetableDay value, $Res Function(_TimetableDay) _then) = __$TimetableDayCopyWithImpl;
@override @useResult
$Res call({
 String date, String label, bool today, bool past, List<TimetableItem> items
});




}
/// @nodoc
class __$TimetableDayCopyWithImpl<$Res>
    implements _$TimetableDayCopyWith<$Res> {
  __$TimetableDayCopyWithImpl(this._self, this._then);

  final _TimetableDay _self;
  final $Res Function(_TimetableDay) _then;

/// Create a copy of TimetableDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? label = null,Object? today = null,Object? past = null,Object? items = null,}) {
  return _then(_TimetableDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as bool,past: null == past ? _self.past : past // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<TimetableItem>,
  ));
}


}


/// @nodoc
mixin _$PortalTimetable {

 String get kicker; String get monday; String get prev; String get next; bool get isCurrent; List<TimetableDay> get days;
/// Create a copy of PortalTimetable
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortalTimetableCopyWith<PortalTimetable> get copyWith => _$PortalTimetableCopyWithImpl<PortalTimetable>(this as PortalTimetable, _$identity);

  /// Serializes this PortalTimetable to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PortalTimetable;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortalTimetable&&(identical(other.kicker, _this.kicker) || other.kicker == _this.kicker)&&(identical(other.monday, _this.monday) || other.monday == _this.monday)&&(identical(other.prev, _this.prev) || other.prev == _this.prev)&&(identical(other.next, _this.next) || other.next == _this.next)&&(identical(other.isCurrent, _this.isCurrent) || other.isCurrent == _this.isCurrent)&&const DeepCollectionEquality().equals(other.days, _this.days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PortalTimetable;
  return Object.hash(runtimeType,_this.kicker,_this.monday,_this.prev,_this.next,_this.isCurrent,const DeepCollectionEquality().hash(_this.days));
}

@override
String toString() {
  final _this = this as PortalTimetable;
  return 'PortalTimetable(kicker: ${_this.kicker}, monday: ${_this.monday}, prev: ${_this.prev}, next: ${_this.next}, isCurrent: ${_this.isCurrent}, days: ${_this.days})';
}


}

/// @nodoc
abstract mixin class $PortalTimetableCopyWith<$Res>  {
  factory $PortalTimetableCopyWith(PortalTimetable value, $Res Function(PortalTimetable) _then) = _$PortalTimetableCopyWithImpl;
@useResult
$Res call({
 String kicker, String monday, String prev, String next, bool isCurrent, List<TimetableDay> days
});




}
/// @nodoc
class _$PortalTimetableCopyWithImpl<$Res>
    implements $PortalTimetableCopyWith<$Res> {
  _$PortalTimetableCopyWithImpl(this._self, this._then);

  final PortalTimetable _self;
  final $Res Function(PortalTimetable) _then;

/// Create a copy of PortalTimetable
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kicker = null,Object? monday = null,Object? prev = null,Object? next = null,Object? isCurrent = null,Object? days = null,}) {
  return _then(PortalTimetable(
kicker: null == kicker ? _self.kicker : kicker // ignore: cast_nullable_to_non_nullable
as String,monday: null == monday ? _self.monday : monday // ignore: cast_nullable_to_non_nullable
as String,prev: null == prev ? _self.prev : prev // ignore: cast_nullable_to_non_nullable
as String,next: null == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as String,isCurrent: null == isCurrent ? _self.isCurrent : isCurrent // ignore: cast_nullable_to_non_nullable
as bool,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<TimetableDay>,
  ));
}

}


/// Adds pattern-matching-related methods to [PortalTimetable].
extension PortalTimetablePatterns on PortalTimetable {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PortalTimetable value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PortalTimetable() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PortalTimetable value)  $default,){
final _that = this;
switch (_that) {
case _PortalTimetable():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PortalTimetable value)?  $default,){
final _that = this;
switch (_that) {
case _PortalTimetable() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kicker,  String monday,  String prev,  String next,  bool isCurrent,  List<TimetableDay> days)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PortalTimetable() when $default != null:
return $default(_that.kicker,_that.monday,_that.prev,_that.next,_that.isCurrent,_that.days);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kicker,  String monday,  String prev,  String next,  bool isCurrent,  List<TimetableDay> days)  $default,) {final _that = this;
switch (_that) {
case _PortalTimetable():
return $default(_that.kicker,_that.monday,_that.prev,_that.next,_that.isCurrent,_that.days);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kicker,  String monday,  String prev,  String next,  bool isCurrent,  List<TimetableDay> days)?  $default,) {final _that = this;
switch (_that) {
case _PortalTimetable() when $default != null:
return $default(_that.kicker,_that.monday,_that.prev,_that.next,_that.isCurrent,_that.days);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PortalTimetable implements PortalTimetable {
  const _PortalTimetable({required this.kicker, required this.monday, required this.prev, required this.next, required this.isCurrent,  List<TimetableDay> days = const <TimetableDay>[]}): _days = days;
  factory _PortalTimetable.fromJson(Map<String, dynamic> json) => _$PortalTimetableFromJson(json);

@override final  String kicker;
@override final  String monday;
@override final  String prev;
@override final  String next;
@override final  bool isCurrent;
 final  List<TimetableDay> _days;
@override@JsonKey() List<TimetableDay> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}


/// Create a copy of PortalTimetable
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PortalTimetableCopyWith<_PortalTimetable> get copyWith => __$PortalTimetableCopyWithImpl<_PortalTimetable>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PortalTimetableToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PortalTimetable&&(identical(other.kicker, kicker) || other.kicker == kicker)&&(identical(other.monday, monday) || other.monday == monday)&&(identical(other.prev, prev) || other.prev == prev)&&(identical(other.next, next) || other.next == next)&&(identical(other.isCurrent, isCurrent) || other.isCurrent == isCurrent)&&const DeepCollectionEquality().equals(other.days, _days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kicker,monday,prev,next,isCurrent,const DeepCollectionEquality().hash(_days));
}

@override
String toString() {
    return 'PortalTimetable(kicker: $kicker, monday: $monday, prev: $prev, next: $next, isCurrent: $isCurrent, days: $days)';
}


}

/// @nodoc
abstract mixin class _$PortalTimetableCopyWith<$Res> implements $PortalTimetableCopyWith<$Res> {
  factory _$PortalTimetableCopyWith(_PortalTimetable value, $Res Function(_PortalTimetable) _then) = __$PortalTimetableCopyWithImpl;
@override @useResult
$Res call({
 String kicker, String monday, String prev, String next, bool isCurrent, List<TimetableDay> days
});




}
/// @nodoc
class __$PortalTimetableCopyWithImpl<$Res>
    implements _$PortalTimetableCopyWith<$Res> {
  __$PortalTimetableCopyWithImpl(this._self, this._then);

  final _PortalTimetable _self;
  final $Res Function(_PortalTimetable) _then;

/// Create a copy of PortalTimetable
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kicker = null,Object? monday = null,Object? prev = null,Object? next = null,Object? isCurrent = null,Object? days = null,}) {
  return _then(_PortalTimetable(
kicker: null == kicker ? _self.kicker : kicker // ignore: cast_nullable_to_non_nullable
as String,monday: null == monday ? _self.monday : monday // ignore: cast_nullable_to_non_nullable
as String,prev: null == prev ? _self.prev : prev // ignore: cast_nullable_to_non_nullable
as String,next: null == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as String,isCurrent: null == isCurrent ? _self.isCurrent : isCurrent // ignore: cast_nullable_to_non_nullable
as bool,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<TimetableDay>,
  ));
}


}

// dart format on
