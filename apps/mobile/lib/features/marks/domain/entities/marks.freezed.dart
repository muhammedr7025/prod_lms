// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'marks.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MarkComponent {

 String get name; double? get score; double get max;
/// Create a copy of MarkComponent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkComponentCopyWith<MarkComponent> get copyWith => _$MarkComponentCopyWithImpl<MarkComponent>(this as MarkComponent, _$identity);

  /// Serializes this MarkComponent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MarkComponent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkComponent&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.max, _this.max) || other.max == _this.max));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MarkComponent;
  return Object.hash(runtimeType,_this.name,_this.score,_this.max);
}

@override
String toString() {
  final _this = this as MarkComponent;
  return 'MarkComponent(name: ${_this.name}, score: ${_this.score}, max: ${_this.max})';
}


}

/// @nodoc
abstract mixin class $MarkComponentCopyWith<$Res>  {
  factory $MarkComponentCopyWith(MarkComponent value, $Res Function(MarkComponent) _then) = _$MarkComponentCopyWithImpl;
@useResult
$Res call({
 String name, double? score, double max
});




}
/// @nodoc
class _$MarkComponentCopyWithImpl<$Res>
    implements $MarkComponentCopyWith<$Res> {
  _$MarkComponentCopyWithImpl(this._self, this._then);

  final MarkComponent _self;
  final $Res Function(MarkComponent) _then;

/// Create a copy of MarkComponent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? score = freezed,Object? max = null,}) {
  return _then(MarkComponent(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,score: freezed == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double?,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [MarkComponent].
extension MarkComponentPatterns on MarkComponent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarkComponent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarkComponent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarkComponent value)  $default,){
final _that = this;
switch (_that) {
case _MarkComponent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarkComponent value)?  $default,){
final _that = this;
switch (_that) {
case _MarkComponent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  double? score,  double max)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarkComponent() when $default != null:
return $default(_that.name,_that.score,_that.max);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  double? score,  double max)  $default,) {final _that = this;
switch (_that) {
case _MarkComponent():
return $default(_that.name,_that.score,_that.max);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  double? score,  double max)?  $default,) {final _that = this;
switch (_that) {
case _MarkComponent() when $default != null:
return $default(_that.name,_that.score,_that.max);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MarkComponent implements MarkComponent {
  const _MarkComponent({required this.name, this.score, required this.max});
  factory _MarkComponent.fromJson(Map<String, dynamic> json) => _$MarkComponentFromJson(json);

@override final  String name;
@override final  double? score;
@override final  double max;

/// Create a copy of MarkComponent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkComponentCopyWith<_MarkComponent> get copyWith => __$MarkComponentCopyWithImpl<_MarkComponent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MarkComponentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkComponent&&(identical(other.name, name) || other.name == name)&&(identical(other.score, score) || other.score == score)&&(identical(other.max, max) || other.max == max));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,score,max);
}

@override
String toString() {
    return 'MarkComponent(name: $name, score: $score, max: $max)';
}


}

/// @nodoc
abstract mixin class _$MarkComponentCopyWith<$Res> implements $MarkComponentCopyWith<$Res> {
  factory _$MarkComponentCopyWith(_MarkComponent value, $Res Function(_MarkComponent) _then) = __$MarkComponentCopyWithImpl;
@override @useResult
$Res call({
 String name, double? score, double max
});




}
/// @nodoc
class __$MarkComponentCopyWithImpl<$Res>
    implements _$MarkComponentCopyWith<$Res> {
  __$MarkComponentCopyWithImpl(this._self, this._then);

  final _MarkComponent _self;
  final $Res Function(_MarkComponent) _then;

/// Create a copy of MarkComponent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? score = freezed,Object? max = null,}) {
  return _then(_MarkComponent(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,score: freezed == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double?,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$MarkItem {

 String get examId;/// "Thu 8 Oct"
 String get when; String get name; double get score; double get max; int get pct; String get grade;/// "Batch average 71.5 · A"
 String get meta; List<MarkComponent> get components;
/// Create a copy of MarkItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MarkItemCopyWith<MarkItem> get copyWith => _$MarkItemCopyWithImpl<MarkItem>(this as MarkItem, _$identity);

  /// Serializes this MarkItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MarkItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MarkItem&&(identical(other.examId, _this.examId) || other.examId == _this.examId)&&(identical(other.when, _this.when) || other.when == _this.when)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.max, _this.max) || other.max == _this.max)&&(identical(other.pct, _this.pct) || other.pct == _this.pct)&&(identical(other.grade, _this.grade) || other.grade == _this.grade)&&(identical(other.meta, _this.meta) || other.meta == _this.meta)&&const DeepCollectionEquality().equals(other.components, _this.components));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MarkItem;
  return Object.hash(runtimeType,_this.examId,_this.when,_this.name,_this.score,_this.max,_this.pct,_this.grade,_this.meta,const DeepCollectionEquality().hash(_this.components));
}

@override
String toString() {
  final _this = this as MarkItem;
  return 'MarkItem(examId: ${_this.examId}, when: ${_this.when}, name: ${_this.name}, score: ${_this.score}, max: ${_this.max}, pct: ${_this.pct}, grade: ${_this.grade}, meta: ${_this.meta}, components: ${_this.components})';
}


}

/// @nodoc
abstract mixin class $MarkItemCopyWith<$Res>  {
  factory $MarkItemCopyWith(MarkItem value, $Res Function(MarkItem) _then) = _$MarkItemCopyWithImpl;
@useResult
$Res call({
 String examId, String when, String name, double score, double max, int pct, String grade, String meta, List<MarkComponent> components
});




}
/// @nodoc
class _$MarkItemCopyWithImpl<$Res>
    implements $MarkItemCopyWith<$Res> {
  _$MarkItemCopyWithImpl(this._self, this._then);

  final MarkItem _self;
  final $Res Function(MarkItem) _then;

/// Create a copy of MarkItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? examId = null,Object? when = null,Object? name = null,Object? score = null,Object? max = null,Object? pct = null,Object? grade = null,Object? meta = null,Object? components = null,}) {
  return _then(MarkItem(
examId: null == examId ? _self.examId : examId // ignore: cast_nullable_to_non_nullable
as String,when: null == when ? _self.when : when // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as double,pct: null == pct ? _self.pct : pct // ignore: cast_nullable_to_non_nullable
as int,grade: null == grade ? _self.grade : grade // ignore: cast_nullable_to_non_nullable
as String,meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as String,components: null == components ? _self.components : components // ignore: cast_nullable_to_non_nullable
as List<MarkComponent>,
  ));
}

}


/// Adds pattern-matching-related methods to [MarkItem].
extension MarkItemPatterns on MarkItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MarkItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MarkItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MarkItem value)  $default,){
final _that = this;
switch (_that) {
case _MarkItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MarkItem value)?  $default,){
final _that = this;
switch (_that) {
case _MarkItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String examId,  String when,  String name,  double score,  double max,  int pct,  String grade,  String meta,  List<MarkComponent> components)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MarkItem() when $default != null:
return $default(_that.examId,_that.when,_that.name,_that.score,_that.max,_that.pct,_that.grade,_that.meta,_that.components);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String examId,  String when,  String name,  double score,  double max,  int pct,  String grade,  String meta,  List<MarkComponent> components)  $default,) {final _that = this;
switch (_that) {
case _MarkItem():
return $default(_that.examId,_that.when,_that.name,_that.score,_that.max,_that.pct,_that.grade,_that.meta,_that.components);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String examId,  String when,  String name,  double score,  double max,  int pct,  String grade,  String meta,  List<MarkComponent> components)?  $default,) {final _that = this;
switch (_that) {
case _MarkItem() when $default != null:
return $default(_that.examId,_that.when,_that.name,_that.score,_that.max,_that.pct,_that.grade,_that.meta,_that.components);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MarkItem implements MarkItem {
  const _MarkItem({required this.examId, required this.when, required this.name, required this.score, required this.max, required this.pct, required this.grade, required this.meta,  List<MarkComponent> components = const <MarkComponent>[]}): _components = components;
  factory _MarkItem.fromJson(Map<String, dynamic> json) => _$MarkItemFromJson(json);

@override final  String examId;
/// "Thu 8 Oct"
@override final  String when;
@override final  String name;
@override final  double score;
@override final  double max;
@override final  int pct;
@override final  String grade;
/// "Batch average 71.5 · A"
@override final  String meta;
 final  List<MarkComponent> _components;
@override@JsonKey() List<MarkComponent> get components {
  if (_components is EqualUnmodifiableListView) return _components;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_components);
}


/// Create a copy of MarkItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MarkItemCopyWith<_MarkItem> get copyWith => __$MarkItemCopyWithImpl<_MarkItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MarkItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MarkItem&&(identical(other.examId, examId) || other.examId == examId)&&(identical(other.when, when) || other.when == when)&&(identical(other.name, name) || other.name == name)&&(identical(other.score, score) || other.score == score)&&(identical(other.max, max) || other.max == max)&&(identical(other.pct, pct) || other.pct == pct)&&(identical(other.grade, grade) || other.grade == grade)&&(identical(other.meta, meta) || other.meta == meta)&&const DeepCollectionEquality().equals(other.components, _components));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,examId,when,name,score,max,pct,grade,meta,const DeepCollectionEquality().hash(_components));
}

@override
String toString() {
    return 'MarkItem(examId: $examId, when: $when, name: $name, score: $score, max: $max, pct: $pct, grade: $grade, meta: $meta, components: $components)';
}


}

/// @nodoc
abstract mixin class _$MarkItemCopyWith<$Res> implements $MarkItemCopyWith<$Res> {
  factory _$MarkItemCopyWith(_MarkItem value, $Res Function(_MarkItem) _then) = __$MarkItemCopyWithImpl;
@override @useResult
$Res call({
 String examId, String when, String name, double score, double max, int pct, String grade, String meta, List<MarkComponent> components
});




}
/// @nodoc
class __$MarkItemCopyWithImpl<$Res>
    implements _$MarkItemCopyWith<$Res> {
  __$MarkItemCopyWithImpl(this._self, this._then);

  final _MarkItem _self;
  final $Res Function(_MarkItem) _then;

/// Create a copy of MarkItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? examId = null,Object? when = null,Object? name = null,Object? score = null,Object? max = null,Object? pct = null,Object? grade = null,Object? meta = null,Object? components = null,}) {
  return _then(_MarkItem(
examId: null == examId ? _self.examId : examId // ignore: cast_nullable_to_non_nullable
as String,when: null == when ? _self.when : when // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as double,pct: null == pct ? _self.pct : pct // ignore: cast_nullable_to_non_nullable
as int,grade: null == grade ? _self.grade : grade // ignore: cast_nullable_to_non_nullable
as String,meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as String,components: null == components ? _self._components : components // ignore: cast_nullable_to_non_nullable
as List<MarkComponent>,
  ));
}


}


/// @nodoc
mixin _$TrendPoint {

 String get label; int get pct;
/// Create a copy of TrendPoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrendPointCopyWith<TrendPoint> get copyWith => _$TrendPointCopyWithImpl<TrendPoint>(this as TrendPoint, _$identity);

  /// Serializes this TrendPoint to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrendPoint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrendPoint&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.pct, _this.pct) || other.pct == _this.pct));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrendPoint;
  return Object.hash(runtimeType,_this.label,_this.pct);
}

@override
String toString() {
  final _this = this as TrendPoint;
  return 'TrendPoint(label: ${_this.label}, pct: ${_this.pct})';
}


}

/// @nodoc
abstract mixin class $TrendPointCopyWith<$Res>  {
  factory $TrendPointCopyWith(TrendPoint value, $Res Function(TrendPoint) _then) = _$TrendPointCopyWithImpl;
@useResult
$Res call({
 String label, int pct
});




}
/// @nodoc
class _$TrendPointCopyWithImpl<$Res>
    implements $TrendPointCopyWith<$Res> {
  _$TrendPointCopyWithImpl(this._self, this._then);

  final TrendPoint _self;
  final $Res Function(TrendPoint) _then;

/// Create a copy of TrendPoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? pct = null,}) {
  return _then(TrendPoint(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,pct: null == pct ? _self.pct : pct // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TrendPoint].
extension TrendPointPatterns on TrendPoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrendPoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrendPoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrendPoint value)  $default,){
final _that = this;
switch (_that) {
case _TrendPoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrendPoint value)?  $default,){
final _that = this;
switch (_that) {
case _TrendPoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  int pct)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrendPoint() when $default != null:
return $default(_that.label,_that.pct);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  int pct)  $default,) {final _that = this;
switch (_that) {
case _TrendPoint():
return $default(_that.label,_that.pct);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  int pct)?  $default,) {final _that = this;
switch (_that) {
case _TrendPoint() when $default != null:
return $default(_that.label,_that.pct);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrendPoint implements TrendPoint {
  const _TrendPoint({required this.label, required this.pct});
  factory _TrendPoint.fromJson(Map<String, dynamic> json) => _$TrendPointFromJson(json);

@override final  String label;
@override final  int pct;

/// Create a copy of TrendPoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrendPointCopyWith<_TrendPoint> get copyWith => __$TrendPointCopyWithImpl<_TrendPoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrendPointToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrendPoint&&(identical(other.label, label) || other.label == label)&&(identical(other.pct, pct) || other.pct == pct));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label,pct);
}

@override
String toString() {
    return 'TrendPoint(label: $label, pct: $pct)';
}


}

/// @nodoc
abstract mixin class _$TrendPointCopyWith<$Res> implements $TrendPointCopyWith<$Res> {
  factory _$TrendPointCopyWith(_TrendPoint value, $Res Function(_TrendPoint) _then) = __$TrendPointCopyWithImpl;
@override @useResult
$Res call({
 String label, int pct
});




}
/// @nodoc
class __$TrendPointCopyWithImpl<$Res>
    implements _$TrendPointCopyWith<$Res> {
  __$TrendPointCopyWithImpl(this._self, this._then);

  final _TrendPoint _self;
  final $Res Function(_TrendPoint) _then;

/// Create a copy of TrendPoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? pct = null,}) {
  return _then(_TrendPoint(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,pct: null == pct ? _self.pct : pct // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$PortalMarks {

 String get kicker; List<MarkItem> get items;/// Oldest → newest, last 6 published exams.
 List<TrendPoint> get trend; String? get nextExam; String? get reportCardUrl; String get note;
/// Create a copy of PortalMarks
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortalMarksCopyWith<PortalMarks> get copyWith => _$PortalMarksCopyWithImpl<PortalMarks>(this as PortalMarks, _$identity);

  /// Serializes this PortalMarks to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PortalMarks;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortalMarks&&(identical(other.kicker, _this.kicker) || other.kicker == _this.kicker)&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.trend, _this.trend)&&(identical(other.nextExam, _this.nextExam) || other.nextExam == _this.nextExam)&&(identical(other.reportCardUrl, _this.reportCardUrl) || other.reportCardUrl == _this.reportCardUrl)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PortalMarks;
  return Object.hash(runtimeType,_this.kicker,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.trend),_this.nextExam,_this.reportCardUrl,_this.note);
}

@override
String toString() {
  final _this = this as PortalMarks;
  return 'PortalMarks(kicker: ${_this.kicker}, items: ${_this.items}, trend: ${_this.trend}, nextExam: ${_this.nextExam}, reportCardUrl: ${_this.reportCardUrl}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $PortalMarksCopyWith<$Res>  {
  factory $PortalMarksCopyWith(PortalMarks value, $Res Function(PortalMarks) _then) = _$PortalMarksCopyWithImpl;
@useResult
$Res call({
 String kicker, List<MarkItem> items, List<TrendPoint> trend, String? nextExam, String? reportCardUrl, String note
});




}
/// @nodoc
class _$PortalMarksCopyWithImpl<$Res>
    implements $PortalMarksCopyWith<$Res> {
  _$PortalMarksCopyWithImpl(this._self, this._then);

  final PortalMarks _self;
  final $Res Function(PortalMarks) _then;

/// Create a copy of PortalMarks
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kicker = null,Object? items = null,Object? trend = null,Object? nextExam = freezed,Object? reportCardUrl = freezed,Object? note = null,}) {
  return _then(PortalMarks(
kicker: null == kicker ? _self.kicker : kicker // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<MarkItem>,trend: null == trend ? _self.trend : trend // ignore: cast_nullable_to_non_nullable
as List<TrendPoint>,nextExam: freezed == nextExam ? _self.nextExam : nextExam // ignore: cast_nullable_to_non_nullable
as String?,reportCardUrl: freezed == reportCardUrl ? _self.reportCardUrl : reportCardUrl // ignore: cast_nullable_to_non_nullable
as String?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PortalMarks].
extension PortalMarksPatterns on PortalMarks {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PortalMarks value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PortalMarks() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PortalMarks value)  $default,){
final _that = this;
switch (_that) {
case _PortalMarks():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PortalMarks value)?  $default,){
final _that = this;
switch (_that) {
case _PortalMarks() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kicker,  List<MarkItem> items,  List<TrendPoint> trend,  String? nextExam,  String? reportCardUrl,  String note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PortalMarks() when $default != null:
return $default(_that.kicker,_that.items,_that.trend,_that.nextExam,_that.reportCardUrl,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kicker,  List<MarkItem> items,  List<TrendPoint> trend,  String? nextExam,  String? reportCardUrl,  String note)  $default,) {final _that = this;
switch (_that) {
case _PortalMarks():
return $default(_that.kicker,_that.items,_that.trend,_that.nextExam,_that.reportCardUrl,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kicker,  List<MarkItem> items,  List<TrendPoint> trend,  String? nextExam,  String? reportCardUrl,  String note)?  $default,) {final _that = this;
switch (_that) {
case _PortalMarks() when $default != null:
return $default(_that.kicker,_that.items,_that.trend,_that.nextExam,_that.reportCardUrl,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PortalMarks implements PortalMarks {
  const _PortalMarks({required this.kicker,  List<MarkItem> items = const <MarkItem>[],  List<TrendPoint> trend = const <TrendPoint>[], this.nextExam, this.reportCardUrl, required this.note}): _items = items,_trend = trend;
  factory _PortalMarks.fromJson(Map<String, dynamic> json) => _$PortalMarksFromJson(json);

@override final  String kicker;
 final  List<MarkItem> _items;
@override@JsonKey() List<MarkItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

/// Oldest → newest, last 6 published exams.
 final  List<TrendPoint> _trend;
/// Oldest → newest, last 6 published exams.
@override@JsonKey() List<TrendPoint> get trend {
  if (_trend is EqualUnmodifiableListView) return _trend;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trend);
}

@override final  String? nextExam;
@override final  String? reportCardUrl;
@override final  String note;

/// Create a copy of PortalMarks
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PortalMarksCopyWith<_PortalMarks> get copyWith => __$PortalMarksCopyWithImpl<_PortalMarks>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PortalMarksToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PortalMarks&&(identical(other.kicker, kicker) || other.kicker == kicker)&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.trend, _trend)&&(identical(other.nextExam, nextExam) || other.nextExam == nextExam)&&(identical(other.reportCardUrl, reportCardUrl) || other.reportCardUrl == reportCardUrl)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kicker,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_trend),nextExam,reportCardUrl,note);
}

@override
String toString() {
    return 'PortalMarks(kicker: $kicker, items: $items, trend: $trend, nextExam: $nextExam, reportCardUrl: $reportCardUrl, note: $note)';
}


}

/// @nodoc
abstract mixin class _$PortalMarksCopyWith<$Res> implements $PortalMarksCopyWith<$Res> {
  factory _$PortalMarksCopyWith(_PortalMarks value, $Res Function(_PortalMarks) _then) = __$PortalMarksCopyWithImpl;
@override @useResult
$Res call({
 String kicker, List<MarkItem> items, List<TrendPoint> trend, String? nextExam, String? reportCardUrl, String note
});




}
/// @nodoc
class __$PortalMarksCopyWithImpl<$Res>
    implements _$PortalMarksCopyWith<$Res> {
  __$PortalMarksCopyWithImpl(this._self, this._then);

  final _PortalMarks _self;
  final $Res Function(_PortalMarks) _then;

/// Create a copy of PortalMarks
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kicker = null,Object? items = null,Object? trend = null,Object? nextExam = freezed,Object? reportCardUrl = freezed,Object? note = null,}) {
  return _then(_PortalMarks(
kicker: null == kicker ? _self.kicker : kicker // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<MarkItem>,trend: null == trend ? _self._trend : trend // ignore: cast_nullable_to_non_nullable
as List<TrendPoint>,nextExam: freezed == nextExam ? _self.nextExam : nextExam // ignore: cast_nullable_to_non_nullable
as String?,reportCardUrl: freezed == reportCardUrl ? _self.reportCardUrl : reportCardUrl // ignore: cast_nullable_to_non_nullable
as String?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
