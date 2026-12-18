// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendanceEntry {

 String get id; String get date;/// "Fri 9 Oct · 09:00"
 String get dateLabel; String get topic;/// P | A | L | E
 String get status; String get label;@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant get tagVariant;
/// Create a copy of AttendanceEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceEntryCopyWith<AttendanceEntry> get copyWith => _$AttendanceEntryCopyWithImpl<AttendanceEntry>(this as AttendanceEntry, _$identity);

  /// Serializes this AttendanceEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AttendanceEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.dateLabel, _this.dateLabel) || other.dateLabel == _this.dateLabel)&&(identical(other.topic, _this.topic) || other.topic == _this.topic)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.tagVariant, _this.tagVariant) || other.tagVariant == _this.tagVariant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AttendanceEntry;
  return Object.hash(runtimeType,_this.id,_this.date,_this.dateLabel,_this.topic,_this.status,_this.label,_this.tagVariant);
}

@override
String toString() {
  final _this = this as AttendanceEntry;
  return 'AttendanceEntry(id: ${_this.id}, date: ${_this.date}, dateLabel: ${_this.dateLabel}, topic: ${_this.topic}, status: ${_this.status}, label: ${_this.label}, tagVariant: ${_this.tagVariant})';
}


}

/// @nodoc
abstract mixin class $AttendanceEntryCopyWith<$Res>  {
  factory $AttendanceEntryCopyWith(AttendanceEntry value, $Res Function(AttendanceEntry) _then) = _$AttendanceEntryCopyWithImpl;
@useResult
$Res call({
 String id, String date, String dateLabel, String topic, String status, String label,@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant tagVariant
});




}
/// @nodoc
class _$AttendanceEntryCopyWithImpl<$Res>
    implements $AttendanceEntryCopyWith<$Res> {
  _$AttendanceEntryCopyWithImpl(this._self, this._then);

  final AttendanceEntry _self;
  final $Res Function(AttendanceEntry) _then;

/// Create a copy of AttendanceEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? date = null,Object? dateLabel = null,Object? topic = null,Object? status = null,Object? label = null,Object? tagVariant = null,}) {
  return _then(AttendanceEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,dateLabel: null == dateLabel ? _self.dateLabel : dateLabel // ignore: cast_nullable_to_non_nullable
as String,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,tagVariant: null == tagVariant ? _self.tagVariant : tagVariant // ignore: cast_nullable_to_non_nullable
as TagVariant,
  ));
}

}


/// Adds pattern-matching-related methods to [AttendanceEntry].
extension AttendanceEntryPatterns on AttendanceEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttendanceEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttendanceEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttendanceEntry value)  $default,){
final _that = this;
switch (_that) {
case _AttendanceEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttendanceEntry value)?  $default,){
final _that = this;
switch (_that) {
case _AttendanceEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String date,  String dateLabel,  String topic,  String status,  String label, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttendanceEntry() when $default != null:
return $default(_that.id,_that.date,_that.dateLabel,_that.topic,_that.status,_that.label,_that.tagVariant);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String date,  String dateLabel,  String topic,  String status,  String label, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant)  $default,) {final _that = this;
switch (_that) {
case _AttendanceEntry():
return $default(_that.id,_that.date,_that.dateLabel,_that.topic,_that.status,_that.label,_that.tagVariant);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String date,  String dateLabel,  String topic,  String status,  String label, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant)?  $default,) {final _that = this;
switch (_that) {
case _AttendanceEntry() when $default != null:
return $default(_that.id,_that.date,_that.dateLabel,_that.topic,_that.status,_that.label,_that.tagVariant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttendanceEntry implements AttendanceEntry {
  const _AttendanceEntry({required this.id, required this.date, required this.dateLabel, required this.topic, required this.status, required this.label, @JsonKey(unknownEnumValue: TagVariant.neutral) required this.tagVariant});
  factory _AttendanceEntry.fromJson(Map<String, dynamic> json) => _$AttendanceEntryFromJson(json);

@override final  String id;
@override final  String date;
/// "Fri 9 Oct · 09:00"
@override final  String dateLabel;
@override final  String topic;
/// P | A | L | E
@override final  String status;
@override final  String label;
@override@JsonKey(unknownEnumValue: TagVariant.neutral) final  TagVariant tagVariant;

/// Create a copy of AttendanceEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendanceEntryCopyWith<_AttendanceEntry> get copyWith => __$AttendanceEntryCopyWithImpl<_AttendanceEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttendanceEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttendanceEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.dateLabel, dateLabel) || other.dateLabel == dateLabel)&&(identical(other.topic, topic) || other.topic == topic)&&(identical(other.status, status) || other.status == status)&&(identical(other.label, label) || other.label == label)&&(identical(other.tagVariant, tagVariant) || other.tagVariant == tagVariant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,date,dateLabel,topic,status,label,tagVariant);
}

@override
String toString() {
    return 'AttendanceEntry(id: $id, date: $date, dateLabel: $dateLabel, topic: $topic, status: $status, label: $label, tagVariant: $tagVariant)';
}


}

/// @nodoc
abstract mixin class _$AttendanceEntryCopyWith<$Res> implements $AttendanceEntryCopyWith<$Res> {
  factory _$AttendanceEntryCopyWith(_AttendanceEntry value, $Res Function(_AttendanceEntry) _then) = __$AttendanceEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String date, String dateLabel, String topic, String status, String label,@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant tagVariant
});




}
/// @nodoc
class __$AttendanceEntryCopyWithImpl<$Res>
    implements _$AttendanceEntryCopyWith<$Res> {
  __$AttendanceEntryCopyWithImpl(this._self, this._then);

  final _AttendanceEntry _self;
  final $Res Function(_AttendanceEntry) _then;

/// Create a copy of AttendanceEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? date = null,Object? dateLabel = null,Object? topic = null,Object? status = null,Object? label = null,Object? tagVariant = null,}) {
  return _then(_AttendanceEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,dateLabel: null == dateLabel ? _self.dateLabel : dateLabel // ignore: cast_nullable_to_non_nullable
as String,topic: null == topic ? _self.topic : topic // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,tagVariant: null == tagVariant ? _self.tagVariant : tagVariant // ignore: cast_nullable_to_non_nullable
as TagVariant,
  ));
}


}


/// @nodoc
mixin _$PortalAttendance {

 String get kicker; int get pct; int get threshold; bool get low; List<AttendanceEntry> get history; String get footer;
/// Create a copy of PortalAttendance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortalAttendanceCopyWith<PortalAttendance> get copyWith => _$PortalAttendanceCopyWithImpl<PortalAttendance>(this as PortalAttendance, _$identity);

  /// Serializes this PortalAttendance to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PortalAttendance;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortalAttendance&&(identical(other.kicker, _this.kicker) || other.kicker == _this.kicker)&&(identical(other.pct, _this.pct) || other.pct == _this.pct)&&(identical(other.threshold, _this.threshold) || other.threshold == _this.threshold)&&(identical(other.low, _this.low) || other.low == _this.low)&&const DeepCollectionEquality().equals(other.history, _this.history)&&(identical(other.footer, _this.footer) || other.footer == _this.footer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PortalAttendance;
  return Object.hash(runtimeType,_this.kicker,_this.pct,_this.threshold,_this.low,const DeepCollectionEquality().hash(_this.history),_this.footer);
}

@override
String toString() {
  final _this = this as PortalAttendance;
  return 'PortalAttendance(kicker: ${_this.kicker}, pct: ${_this.pct}, threshold: ${_this.threshold}, low: ${_this.low}, history: ${_this.history}, footer: ${_this.footer})';
}


}

/// @nodoc
abstract mixin class $PortalAttendanceCopyWith<$Res>  {
  factory $PortalAttendanceCopyWith(PortalAttendance value, $Res Function(PortalAttendance) _then) = _$PortalAttendanceCopyWithImpl;
@useResult
$Res call({
 String kicker, int pct, int threshold, bool low, List<AttendanceEntry> history, String footer
});




}
/// @nodoc
class _$PortalAttendanceCopyWithImpl<$Res>
    implements $PortalAttendanceCopyWith<$Res> {
  _$PortalAttendanceCopyWithImpl(this._self, this._then);

  final PortalAttendance _self;
  final $Res Function(PortalAttendance) _then;

/// Create a copy of PortalAttendance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kicker = null,Object? pct = null,Object? threshold = null,Object? low = null,Object? history = null,Object? footer = null,}) {
  return _then(PortalAttendance(
kicker: null == kicker ? _self.kicker : kicker // ignore: cast_nullable_to_non_nullable
as String,pct: null == pct ? _self.pct : pct // ignore: cast_nullable_to_non_nullable
as int,threshold: null == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as int,low: null == low ? _self.low : low // ignore: cast_nullable_to_non_nullable
as bool,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<AttendanceEntry>,footer: null == footer ? _self.footer : footer // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PortalAttendance].
extension PortalAttendancePatterns on PortalAttendance {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PortalAttendance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PortalAttendance() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PortalAttendance value)  $default,){
final _that = this;
switch (_that) {
case _PortalAttendance():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PortalAttendance value)?  $default,){
final _that = this;
switch (_that) {
case _PortalAttendance() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kicker,  int pct,  int threshold,  bool low,  List<AttendanceEntry> history,  String footer)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PortalAttendance() when $default != null:
return $default(_that.kicker,_that.pct,_that.threshold,_that.low,_that.history,_that.footer);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kicker,  int pct,  int threshold,  bool low,  List<AttendanceEntry> history,  String footer)  $default,) {final _that = this;
switch (_that) {
case _PortalAttendance():
return $default(_that.kicker,_that.pct,_that.threshold,_that.low,_that.history,_that.footer);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kicker,  int pct,  int threshold,  bool low,  List<AttendanceEntry> history,  String footer)?  $default,) {final _that = this;
switch (_that) {
case _PortalAttendance() when $default != null:
return $default(_that.kicker,_that.pct,_that.threshold,_that.low,_that.history,_that.footer);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PortalAttendance implements PortalAttendance {
  const _PortalAttendance({required this.kicker, required this.pct, required this.threshold, required this.low,  List<AttendanceEntry> history = const <AttendanceEntry>[], required this.footer}): _history = history;
  factory _PortalAttendance.fromJson(Map<String, dynamic> json) => _$PortalAttendanceFromJson(json);

@override final  String kicker;
@override final  int pct;
@override final  int threshold;
@override final  bool low;
 final  List<AttendanceEntry> _history;
@override@JsonKey() List<AttendanceEntry> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}

@override final  String footer;

/// Create a copy of PortalAttendance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PortalAttendanceCopyWith<_PortalAttendance> get copyWith => __$PortalAttendanceCopyWithImpl<_PortalAttendance>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PortalAttendanceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PortalAttendance&&(identical(other.kicker, kicker) || other.kicker == kicker)&&(identical(other.pct, pct) || other.pct == pct)&&(identical(other.threshold, threshold) || other.threshold == threshold)&&(identical(other.low, low) || other.low == low)&&const DeepCollectionEquality().equals(other.history, _history)&&(identical(other.footer, footer) || other.footer == footer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kicker,pct,threshold,low,const DeepCollectionEquality().hash(_history),footer);
}

@override
String toString() {
    return 'PortalAttendance(kicker: $kicker, pct: $pct, threshold: $threshold, low: $low, history: $history, footer: $footer)';
}


}

/// @nodoc
abstract mixin class _$PortalAttendanceCopyWith<$Res> implements $PortalAttendanceCopyWith<$Res> {
  factory _$PortalAttendanceCopyWith(_PortalAttendance value, $Res Function(_PortalAttendance) _then) = __$PortalAttendanceCopyWithImpl;
@override @useResult
$Res call({
 String kicker, int pct, int threshold, bool low, List<AttendanceEntry> history, String footer
});




}
/// @nodoc
class __$PortalAttendanceCopyWithImpl<$Res>
    implements _$PortalAttendanceCopyWith<$Res> {
  __$PortalAttendanceCopyWithImpl(this._self, this._then);

  final _PortalAttendance _self;
  final $Res Function(_PortalAttendance) _then;

/// Create a copy of PortalAttendance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kicker = null,Object? pct = null,Object? threshold = null,Object? low = null,Object? history = null,Object? footer = null,}) {
  return _then(_PortalAttendance(
kicker: null == kicker ? _self.kicker : kicker // ignore: cast_nullable_to_non_nullable
as String,pct: null == pct ? _self.pct : pct // ignore: cast_nullable_to_non_nullable
as int,threshold: null == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as int,low: null == low ? _self.low : low // ignore: cast_nullable_to_non_nullable
as bool,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<AttendanceEntry>,footer: null == footer ? _self.footer : footer // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
