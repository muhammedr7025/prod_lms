// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'online_test.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StudentTestCard {

 String get id; String get batchCode; String get title;@JsonKey(unknownEnumValue: StudentTestState.upcoming) StudentTestState get state; String get stateLabel;@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant get tagVariant;/// "10 questions · 20 min · 12 marks"
 String get line;/// "Open until Sat 20 Dec 18:00"
 String get windowLabel; String? get resultLabel;@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) TestAction? get action;
/// Create a copy of StudentTestCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentTestCardCopyWith<StudentTestCard> get copyWith => _$StudentTestCardCopyWithImpl<StudentTestCard>(this as StudentTestCard, _$identity);

  /// Serializes this StudentTestCard to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StudentTestCard;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentTestCard&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.batchCode, _this.batchCode) || other.batchCode == _this.batchCode)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.stateLabel, _this.stateLabel) || other.stateLabel == _this.stateLabel)&&(identical(other.tagVariant, _this.tagVariant) || other.tagVariant == _this.tagVariant)&&(identical(other.line, _this.line) || other.line == _this.line)&&(identical(other.windowLabel, _this.windowLabel) || other.windowLabel == _this.windowLabel)&&(identical(other.resultLabel, _this.resultLabel) || other.resultLabel == _this.resultLabel)&&(identical(other.action, _this.action) || other.action == _this.action));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StudentTestCard;
  return Object.hash(runtimeType,_this.id,_this.batchCode,_this.title,_this.state,_this.stateLabel,_this.tagVariant,_this.line,_this.windowLabel,_this.resultLabel,_this.action);
}

@override
String toString() {
  final _this = this as StudentTestCard;
  return 'StudentTestCard(id: ${_this.id}, batchCode: ${_this.batchCode}, title: ${_this.title}, state: ${_this.state}, stateLabel: ${_this.stateLabel}, tagVariant: ${_this.tagVariant}, line: ${_this.line}, windowLabel: ${_this.windowLabel}, resultLabel: ${_this.resultLabel}, action: ${_this.action})';
}


}

/// @nodoc
abstract mixin class $StudentTestCardCopyWith<$Res>  {
  factory $StudentTestCardCopyWith(StudentTestCard value, $Res Function(StudentTestCard) _then) = _$StudentTestCardCopyWithImpl;
@useResult
$Res call({
 String id, String batchCode, String title,@JsonKey(unknownEnumValue: StudentTestState.upcoming) StudentTestState state, String stateLabel,@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant tagVariant, String line, String windowLabel, String? resultLabel,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) TestAction? action
});




}
/// @nodoc
class _$StudentTestCardCopyWithImpl<$Res>
    implements $StudentTestCardCopyWith<$Res> {
  _$StudentTestCardCopyWithImpl(this._self, this._then);

  final StudentTestCard _self;
  final $Res Function(StudentTestCard) _then;

/// Create a copy of StudentTestCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? batchCode = null,Object? title = null,Object? state = null,Object? stateLabel = null,Object? tagVariant = null,Object? line = null,Object? windowLabel = null,Object? resultLabel = freezed,Object? action = freezed,}) {
  return _then(StudentTestCard(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,batchCode: null == batchCode ? _self.batchCode : batchCode // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as StudentTestState,stateLabel: null == stateLabel ? _self.stateLabel : stateLabel // ignore: cast_nullable_to_non_nullable
as String,tagVariant: null == tagVariant ? _self.tagVariant : tagVariant // ignore: cast_nullable_to_non_nullable
as TagVariant,line: null == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as String,windowLabel: null == windowLabel ? _self.windowLabel : windowLabel // ignore: cast_nullable_to_non_nullable
as String,resultLabel: freezed == resultLabel ? _self.resultLabel : resultLabel // ignore: cast_nullable_to_non_nullable
as String?,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as TestAction?,
  ));
}

}


/// Adds pattern-matching-related methods to [StudentTestCard].
extension StudentTestCardPatterns on StudentTestCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentTestCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentTestCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentTestCard value)  $default,){
final _that = this;
switch (_that) {
case _StudentTestCard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentTestCard value)?  $default,){
final _that = this;
switch (_that) {
case _StudentTestCard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String batchCode,  String title, @JsonKey(unknownEnumValue: StudentTestState.upcoming)  StudentTestState state,  String stateLabel, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant,  String line,  String windowLabel,  String? resultLabel, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  TestAction? action)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentTestCard() when $default != null:
return $default(_that.id,_that.batchCode,_that.title,_that.state,_that.stateLabel,_that.tagVariant,_that.line,_that.windowLabel,_that.resultLabel,_that.action);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String batchCode,  String title, @JsonKey(unknownEnumValue: StudentTestState.upcoming)  StudentTestState state,  String stateLabel, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant,  String line,  String windowLabel,  String? resultLabel, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  TestAction? action)  $default,) {final _that = this;
switch (_that) {
case _StudentTestCard():
return $default(_that.id,_that.batchCode,_that.title,_that.state,_that.stateLabel,_that.tagVariant,_that.line,_that.windowLabel,_that.resultLabel,_that.action);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String batchCode,  String title, @JsonKey(unknownEnumValue: StudentTestState.upcoming)  StudentTestState state,  String stateLabel, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant,  String line,  String windowLabel,  String? resultLabel, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  TestAction? action)?  $default,) {final _that = this;
switch (_that) {
case _StudentTestCard() when $default != null:
return $default(_that.id,_that.batchCode,_that.title,_that.state,_that.stateLabel,_that.tagVariant,_that.line,_that.windowLabel,_that.resultLabel,_that.action);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StudentTestCard implements StudentTestCard {
  const _StudentTestCard({required this.id, required this.batchCode, required this.title, @JsonKey(unknownEnumValue: StudentTestState.upcoming) required this.state, required this.stateLabel, @JsonKey(unknownEnumValue: TagVariant.neutral) required this.tagVariant, required this.line, required this.windowLabel, this.resultLabel, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.action});
  factory _StudentTestCard.fromJson(Map<String, dynamic> json) => _$StudentTestCardFromJson(json);

@override final  String id;
@override final  String batchCode;
@override final  String title;
@override@JsonKey(unknownEnumValue: StudentTestState.upcoming) final  StudentTestState state;
@override final  String stateLabel;
@override@JsonKey(unknownEnumValue: TagVariant.neutral) final  TagVariant tagVariant;
/// "10 questions · 20 min · 12 marks"
@override final  String line;
/// "Open until Sat 20 Dec 18:00"
@override final  String windowLabel;
@override final  String? resultLabel;
@override@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) final  TestAction? action;

/// Create a copy of StudentTestCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentTestCardCopyWith<_StudentTestCard> get copyWith => __$StudentTestCardCopyWithImpl<_StudentTestCard>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudentTestCardToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentTestCard&&(identical(other.id, id) || other.id == id)&&(identical(other.batchCode, batchCode) || other.batchCode == batchCode)&&(identical(other.title, title) || other.title == title)&&(identical(other.state, state) || other.state == state)&&(identical(other.stateLabel, stateLabel) || other.stateLabel == stateLabel)&&(identical(other.tagVariant, tagVariant) || other.tagVariant == tagVariant)&&(identical(other.line, line) || other.line == line)&&(identical(other.windowLabel, windowLabel) || other.windowLabel == windowLabel)&&(identical(other.resultLabel, resultLabel) || other.resultLabel == resultLabel)&&(identical(other.action, action) || other.action == action));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,batchCode,title,state,stateLabel,tagVariant,line,windowLabel,resultLabel,action);
}

@override
String toString() {
    return 'StudentTestCard(id: $id, batchCode: $batchCode, title: $title, state: $state, stateLabel: $stateLabel, tagVariant: $tagVariant, line: $line, windowLabel: $windowLabel, resultLabel: $resultLabel, action: $action)';
}


}

/// @nodoc
abstract mixin class _$StudentTestCardCopyWith<$Res> implements $StudentTestCardCopyWith<$Res> {
  factory _$StudentTestCardCopyWith(_StudentTestCard value, $Res Function(_StudentTestCard) _then) = __$StudentTestCardCopyWithImpl;
@override @useResult
$Res call({
 String id, String batchCode, String title,@JsonKey(unknownEnumValue: StudentTestState.upcoming) StudentTestState state, String stateLabel,@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant tagVariant, String line, String windowLabel, String? resultLabel,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) TestAction? action
});




}
/// @nodoc
class __$StudentTestCardCopyWithImpl<$Res>
    implements _$StudentTestCardCopyWith<$Res> {
  __$StudentTestCardCopyWithImpl(this._self, this._then);

  final _StudentTestCard _self;
  final $Res Function(_StudentTestCard) _then;

/// Create a copy of StudentTestCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? batchCode = null,Object? title = null,Object? state = null,Object? stateLabel = null,Object? tagVariant = null,Object? line = null,Object? windowLabel = null,Object? resultLabel = freezed,Object? action = freezed,}) {
  return _then(_StudentTestCard(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,batchCode: null == batchCode ? _self.batchCode : batchCode // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as StudentTestState,stateLabel: null == stateLabel ? _self.stateLabel : stateLabel // ignore: cast_nullable_to_non_nullable
as String,tagVariant: null == tagVariant ? _self.tagVariant : tagVariant // ignore: cast_nullable_to_non_nullable
as TagVariant,line: null == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as String,windowLabel: null == windowLabel ? _self.windowLabel : windowLabel // ignore: cast_nullable_to_non_nullable
as String,resultLabel: freezed == resultLabel ? _self.resultLabel : resultLabel // ignore: cast_nullable_to_non_nullable
as String?,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as TestAction?,
  ));
}


}


/// @nodoc
mixin _$TestsList {

 String get kicker; List<StudentTestCard> get items; String get footer;
/// Create a copy of TestsList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TestsListCopyWith<TestsList> get copyWith => _$TestsListCopyWithImpl<TestsList>(this as TestsList, _$identity);

  /// Serializes this TestsList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TestsList;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TestsList&&(identical(other.kicker, _this.kicker) || other.kicker == _this.kicker)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.footer, _this.footer) || other.footer == _this.footer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TestsList;
  return Object.hash(runtimeType,_this.kicker,const DeepCollectionEquality().hash(_this.items),_this.footer);
}

@override
String toString() {
  final _this = this as TestsList;
  return 'TestsList(kicker: ${_this.kicker}, items: ${_this.items}, footer: ${_this.footer})';
}


}

/// @nodoc
abstract mixin class $TestsListCopyWith<$Res>  {
  factory $TestsListCopyWith(TestsList value, $Res Function(TestsList) _then) = _$TestsListCopyWithImpl;
@useResult
$Res call({
 String kicker, List<StudentTestCard> items, String footer
});




}
/// @nodoc
class _$TestsListCopyWithImpl<$Res>
    implements $TestsListCopyWith<$Res> {
  _$TestsListCopyWithImpl(this._self, this._then);

  final TestsList _self;
  final $Res Function(TestsList) _then;

/// Create a copy of TestsList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kicker = null,Object? items = null,Object? footer = null,}) {
  return _then(TestsList(
kicker: null == kicker ? _self.kicker : kicker // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<StudentTestCard>,footer: null == footer ? _self.footer : footer // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TestsList].
extension TestsListPatterns on TestsList {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TestsList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TestsList() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TestsList value)  $default,){
final _that = this;
switch (_that) {
case _TestsList():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TestsList value)?  $default,){
final _that = this;
switch (_that) {
case _TestsList() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kicker,  List<StudentTestCard> items,  String footer)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TestsList() when $default != null:
return $default(_that.kicker,_that.items,_that.footer);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kicker,  List<StudentTestCard> items,  String footer)  $default,) {final _that = this;
switch (_that) {
case _TestsList():
return $default(_that.kicker,_that.items,_that.footer);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kicker,  List<StudentTestCard> items,  String footer)?  $default,) {final _that = this;
switch (_that) {
case _TestsList() when $default != null:
return $default(_that.kicker,_that.items,_that.footer);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TestsList implements TestsList {
  const _TestsList({required this.kicker,  List<StudentTestCard> items = const <StudentTestCard>[], required this.footer}): _items = items;
  factory _TestsList.fromJson(Map<String, dynamic> json) => _$TestsListFromJson(json);

@override final  String kicker;
 final  List<StudentTestCard> _items;
@override@JsonKey() List<StudentTestCard> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  String footer;

/// Create a copy of TestsList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TestsListCopyWith<_TestsList> get copyWith => __$TestsListCopyWithImpl<_TestsList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TestsListToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TestsList&&(identical(other.kicker, kicker) || other.kicker == kicker)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.footer, footer) || other.footer == footer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kicker,const DeepCollectionEquality().hash(_items),footer);
}

@override
String toString() {
    return 'TestsList(kicker: $kicker, items: $items, footer: $footer)';
}


}

/// @nodoc
abstract mixin class _$TestsListCopyWith<$Res> implements $TestsListCopyWith<$Res> {
  factory _$TestsListCopyWith(_TestsList value, $Res Function(_TestsList) _then) = __$TestsListCopyWithImpl;
@override @useResult
$Res call({
 String kicker, List<StudentTestCard> items, String footer
});




}
/// @nodoc
class __$TestsListCopyWithImpl<$Res>
    implements _$TestsListCopyWith<$Res> {
  __$TestsListCopyWithImpl(this._self, this._then);

  final _TestsList _self;
  final $Res Function(_TestsList) _then;

/// Create a copy of TestsList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kicker = null,Object? items = null,Object? footer = null,}) {
  return _then(_TestsList(
kicker: null == kicker ? _self.kicker : kicker // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<StudentTestCard>,footer: null == footer ? _self.footer : footer // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TestOption {

 int get key; String get label; String get text;
/// Create a copy of TestOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TestOptionCopyWith<TestOption> get copyWith => _$TestOptionCopyWithImpl<TestOption>(this as TestOption, _$identity);

  /// Serializes this TestOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TestOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TestOption&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.text, _this.text) || other.text == _this.text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TestOption;
  return Object.hash(runtimeType,_this.key,_this.label,_this.text);
}

@override
String toString() {
  final _this = this as TestOption;
  return 'TestOption(key: ${_this.key}, label: ${_this.label}, text: ${_this.text})';
}


}

/// @nodoc
abstract mixin class $TestOptionCopyWith<$Res>  {
  factory $TestOptionCopyWith(TestOption value, $Res Function(TestOption) _then) = _$TestOptionCopyWithImpl;
@useResult
$Res call({
 int key, String label, String text
});




}
/// @nodoc
class _$TestOptionCopyWithImpl<$Res>
    implements $TestOptionCopyWith<$Res> {
  _$TestOptionCopyWithImpl(this._self, this._then);

  final TestOption _self;
  final $Res Function(TestOption) _then;

/// Create a copy of TestOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? label = null,Object? text = null,}) {
  return _then(TestOption(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TestOption].
extension TestOptionPatterns on TestOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TestOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TestOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TestOption value)  $default,){
final _that = this;
switch (_that) {
case _TestOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TestOption value)?  $default,){
final _that = this;
switch (_that) {
case _TestOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int key,  String label,  String text)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TestOption() when $default != null:
return $default(_that.key,_that.label,_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int key,  String label,  String text)  $default,) {final _that = this;
switch (_that) {
case _TestOption():
return $default(_that.key,_that.label,_that.text);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int key,  String label,  String text)?  $default,) {final _that = this;
switch (_that) {
case _TestOption() when $default != null:
return $default(_that.key,_that.label,_that.text);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TestOption implements TestOption {
  const _TestOption({required this.key, required this.label, required this.text});
  factory _TestOption.fromJson(Map<String, dynamic> json) => _$TestOptionFromJson(json);

@override final  int key;
@override final  String label;
@override final  String text;

/// Create a copy of TestOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TestOptionCopyWith<_TestOption> get copyWith => __$TestOptionCopyWithImpl<_TestOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TestOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TestOption&&(identical(other.key, key) || other.key == key)&&(identical(other.label, label) || other.label == label)&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,key,label,text);
}

@override
String toString() {
    return 'TestOption(key: $key, label: $label, text: $text)';
}


}

/// @nodoc
abstract mixin class _$TestOptionCopyWith<$Res> implements $TestOptionCopyWith<$Res> {
  factory _$TestOptionCopyWith(_TestOption value, $Res Function(_TestOption) _then) = __$TestOptionCopyWithImpl;
@override @useResult
$Res call({
 int key, String label, String text
});




}
/// @nodoc
class __$TestOptionCopyWithImpl<$Res>
    implements _$TestOptionCopyWith<$Res> {
  __$TestOptionCopyWithImpl(this._self, this._then);

  final _TestOption _self;
  final $Res Function(_TestOption) _then;

/// Create a copy of TestOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? label = null,Object? text = null,}) {
  return _then(_TestOption(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TestQuestion {

 String get id; int get n; String get prompt; int get marks; List<TestOption> get options;
/// Create a copy of TestQuestion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TestQuestionCopyWith<TestQuestion> get copyWith => _$TestQuestionCopyWithImpl<TestQuestion>(this as TestQuestion, _$identity);

  /// Serializes this TestQuestion to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TestQuestion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TestQuestion&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.n, _this.n) || other.n == _this.n)&&(identical(other.prompt, _this.prompt) || other.prompt == _this.prompt)&&(identical(other.marks, _this.marks) || other.marks == _this.marks)&&const DeepCollectionEquality().equals(other.options, _this.options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TestQuestion;
  return Object.hash(runtimeType,_this.id,_this.n,_this.prompt,_this.marks,const DeepCollectionEquality().hash(_this.options));
}

@override
String toString() {
  final _this = this as TestQuestion;
  return 'TestQuestion(id: ${_this.id}, n: ${_this.n}, prompt: ${_this.prompt}, marks: ${_this.marks}, options: ${_this.options})';
}


}

/// @nodoc
abstract mixin class $TestQuestionCopyWith<$Res>  {
  factory $TestQuestionCopyWith(TestQuestion value, $Res Function(TestQuestion) _then) = _$TestQuestionCopyWithImpl;
@useResult
$Res call({
 String id, int n, String prompt, int marks, List<TestOption> options
});




}
/// @nodoc
class _$TestQuestionCopyWithImpl<$Res>
    implements $TestQuestionCopyWith<$Res> {
  _$TestQuestionCopyWithImpl(this._self, this._then);

  final TestQuestion _self;
  final $Res Function(TestQuestion) _then;

/// Create a copy of TestQuestion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? n = null,Object? prompt = null,Object? marks = null,Object? options = null,}) {
  return _then(TestQuestion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,n: null == n ? _self.n : n // ignore: cast_nullable_to_non_nullable
as int,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,marks: null == marks ? _self.marks : marks // ignore: cast_nullable_to_non_nullable
as int,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<TestOption>,
  ));
}

}


/// Adds pattern-matching-related methods to [TestQuestion].
extension TestQuestionPatterns on TestQuestion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TestQuestion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TestQuestion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TestQuestion value)  $default,){
final _that = this;
switch (_that) {
case _TestQuestion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TestQuestion value)?  $default,){
final _that = this;
switch (_that) {
case _TestQuestion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int n,  String prompt,  int marks,  List<TestOption> options)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TestQuestion() when $default != null:
return $default(_that.id,_that.n,_that.prompt,_that.marks,_that.options);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int n,  String prompt,  int marks,  List<TestOption> options)  $default,) {final _that = this;
switch (_that) {
case _TestQuestion():
return $default(_that.id,_that.n,_that.prompt,_that.marks,_that.options);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int n,  String prompt,  int marks,  List<TestOption> options)?  $default,) {final _that = this;
switch (_that) {
case _TestQuestion() when $default != null:
return $default(_that.id,_that.n,_that.prompt,_that.marks,_that.options);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TestQuestion implements TestQuestion {
  const _TestQuestion({required this.id, required this.n, required this.prompt, required this.marks,  List<TestOption> options = const <TestOption>[]}): _options = options;
  factory _TestQuestion.fromJson(Map<String, dynamic> json) => _$TestQuestionFromJson(json);

@override final  String id;
@override final  int n;
@override final  String prompt;
@override final  int marks;
 final  List<TestOption> _options;
@override@JsonKey() List<TestOption> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}


/// Create a copy of TestQuestion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TestQuestionCopyWith<_TestQuestion> get copyWith => __$TestQuestionCopyWithImpl<_TestQuestion>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TestQuestionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TestQuestion&&(identical(other.id, id) || other.id == id)&&(identical(other.n, n) || other.n == n)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.marks, marks) || other.marks == marks)&&const DeepCollectionEquality().equals(other.options, _options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,n,prompt,marks,const DeepCollectionEquality().hash(_options));
}

@override
String toString() {
    return 'TestQuestion(id: $id, n: $n, prompt: $prompt, marks: $marks, options: $options)';
}


}

/// @nodoc
abstract mixin class _$TestQuestionCopyWith<$Res> implements $TestQuestionCopyWith<$Res> {
  factory _$TestQuestionCopyWith(_TestQuestion value, $Res Function(_TestQuestion) _then) = __$TestQuestionCopyWithImpl;
@override @useResult
$Res call({
 String id, int n, String prompt, int marks, List<TestOption> options
});




}
/// @nodoc
class __$TestQuestionCopyWithImpl<$Res>
    implements _$TestQuestionCopyWith<$Res> {
  __$TestQuestionCopyWithImpl(this._self, this._then);

  final _TestQuestion _self;
  final $Res Function(_TestQuestion) _then;

/// Create a copy of TestQuestion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? n = null,Object? prompt = null,Object? marks = null,Object? options = null,}) {
  return _then(_TestQuestion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,n: null == n ? _self.n : n // ignore: cast_nullable_to_non_nullable
as int,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,marks: null == marks ? _self.marks : marks // ignore: cast_nullable_to_non_nullable
as int,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<TestOption>,
  ));
}


}


/// @nodoc
mixin _$TestAttempt {

 DateTime get startedAt; DateTime get deadlineAt;/// Server clock at response time — the countdown uses it, not the phone's clock.
 DateTime get serverNow; List<TestQuestion> get questions;/// questionId → chosen option key.
 Map<String, int> get answers;
/// Create a copy of TestAttempt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TestAttemptCopyWith<TestAttempt> get copyWith => _$TestAttemptCopyWithImpl<TestAttempt>(this as TestAttempt, _$identity);

  /// Serializes this TestAttempt to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TestAttempt;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TestAttempt&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.deadlineAt, _this.deadlineAt) || other.deadlineAt == _this.deadlineAt)&&(identical(other.serverNow, _this.serverNow) || other.serverNow == _this.serverNow)&&const DeepCollectionEquality().equals(other.questions, _this.questions)&&const DeepCollectionEquality().equals(other.answers, _this.answers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TestAttempt;
  return Object.hash(runtimeType,_this.startedAt,_this.deadlineAt,_this.serverNow,const DeepCollectionEquality().hash(_this.questions),const DeepCollectionEquality().hash(_this.answers));
}

@override
String toString() {
  final _this = this as TestAttempt;
  return 'TestAttempt(startedAt: ${_this.startedAt}, deadlineAt: ${_this.deadlineAt}, serverNow: ${_this.serverNow}, questions: ${_this.questions}, answers: ${_this.answers})';
}


}

/// @nodoc
abstract mixin class $TestAttemptCopyWith<$Res>  {
  factory $TestAttemptCopyWith(TestAttempt value, $Res Function(TestAttempt) _then) = _$TestAttemptCopyWithImpl;
@useResult
$Res call({
 DateTime startedAt, DateTime deadlineAt, DateTime serverNow, List<TestQuestion> questions, Map<String, int> answers
});




}
/// @nodoc
class _$TestAttemptCopyWithImpl<$Res>
    implements $TestAttemptCopyWith<$Res> {
  _$TestAttemptCopyWithImpl(this._self, this._then);

  final TestAttempt _self;
  final $Res Function(TestAttempt) _then;

/// Create a copy of TestAttempt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? startedAt = null,Object? deadlineAt = null,Object? serverNow = null,Object? questions = null,Object? answers = null,}) {
  return _then(TestAttempt(
startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,deadlineAt: null == deadlineAt ? _self.deadlineAt : deadlineAt // ignore: cast_nullable_to_non_nullable
as DateTime,serverNow: null == serverNow ? _self.serverNow : serverNow // ignore: cast_nullable_to_non_nullable
as DateTime,questions: null == questions ? _self.questions : questions // ignore: cast_nullable_to_non_nullable
as List<TestQuestion>,answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [TestAttempt].
extension TestAttemptPatterns on TestAttempt {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TestAttempt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TestAttempt() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TestAttempt value)  $default,){
final _that = this;
switch (_that) {
case _TestAttempt():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TestAttempt value)?  $default,){
final _that = this;
switch (_that) {
case _TestAttempt() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime startedAt,  DateTime deadlineAt,  DateTime serverNow,  List<TestQuestion> questions,  Map<String, int> answers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TestAttempt() when $default != null:
return $default(_that.startedAt,_that.deadlineAt,_that.serverNow,_that.questions,_that.answers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime startedAt,  DateTime deadlineAt,  DateTime serverNow,  List<TestQuestion> questions,  Map<String, int> answers)  $default,) {final _that = this;
switch (_that) {
case _TestAttempt():
return $default(_that.startedAt,_that.deadlineAt,_that.serverNow,_that.questions,_that.answers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime startedAt,  DateTime deadlineAt,  DateTime serverNow,  List<TestQuestion> questions,  Map<String, int> answers)?  $default,) {final _that = this;
switch (_that) {
case _TestAttempt() when $default != null:
return $default(_that.startedAt,_that.deadlineAt,_that.serverNow,_that.questions,_that.answers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TestAttempt implements TestAttempt {
  const _TestAttempt({required this.startedAt, required this.deadlineAt, required this.serverNow,  List<TestQuestion> questions = const <TestQuestion>[],  Map<String, int> answers = const <String, int>{}}): _questions = questions,_answers = answers;
  factory _TestAttempt.fromJson(Map<String, dynamic> json) => _$TestAttemptFromJson(json);

@override final  DateTime startedAt;
@override final  DateTime deadlineAt;
/// Server clock at response time — the countdown uses it, not the phone's clock.
@override final  DateTime serverNow;
 final  List<TestQuestion> _questions;
@override@JsonKey() List<TestQuestion> get questions {
  if (_questions is EqualUnmodifiableListView) return _questions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_questions);
}

/// questionId → chosen option key.
 final  Map<String, int> _answers;
/// questionId → chosen option key.
@override@JsonKey() Map<String, int> get answers {
  if (_answers is EqualUnmodifiableMapView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_answers);
}


/// Create a copy of TestAttempt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TestAttemptCopyWith<_TestAttempt> get copyWith => __$TestAttemptCopyWithImpl<_TestAttempt>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TestAttemptToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TestAttempt&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.deadlineAt, deadlineAt) || other.deadlineAt == deadlineAt)&&(identical(other.serverNow, serverNow) || other.serverNow == serverNow)&&const DeepCollectionEquality().equals(other.questions, _questions)&&const DeepCollectionEquality().equals(other.answers, _answers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,startedAt,deadlineAt,serverNow,const DeepCollectionEquality().hash(_questions),const DeepCollectionEquality().hash(_answers));
}

@override
String toString() {
    return 'TestAttempt(startedAt: $startedAt, deadlineAt: $deadlineAt, serverNow: $serverNow, questions: $questions, answers: $answers)';
}


}

/// @nodoc
abstract mixin class _$TestAttemptCopyWith<$Res> implements $TestAttemptCopyWith<$Res> {
  factory _$TestAttemptCopyWith(_TestAttempt value, $Res Function(_TestAttempt) _then) = __$TestAttemptCopyWithImpl;
@override @useResult
$Res call({
 DateTime startedAt, DateTime deadlineAt, DateTime serverNow, List<TestQuestion> questions, Map<String, int> answers
});




}
/// @nodoc
class __$TestAttemptCopyWithImpl<$Res>
    implements _$TestAttemptCopyWith<$Res> {
  __$TestAttemptCopyWithImpl(this._self, this._then);

  final _TestAttempt _self;
  final $Res Function(_TestAttempt) _then;

/// Create a copy of TestAttempt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? startedAt = null,Object? deadlineAt = null,Object? serverNow = null,Object? questions = null,Object? answers = null,}) {
  return _then(_TestAttempt(
startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,deadlineAt: null == deadlineAt ? _self.deadlineAt : deadlineAt // ignore: cast_nullable_to_non_nullable
as DateTime,serverNow: null == serverNow ? _self.serverNow : serverNow // ignore: cast_nullable_to_non_nullable
as DateTime,questions: null == questions ? _self._questions : questions // ignore: cast_nullable_to_non_nullable
as List<TestQuestion>,answers: null == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as Map<String, int>,
  ));
}


}


/// @nodoc
mixin _$ReviewOption {

 int get key; String get label; String get text; bool get correct; bool get chosen;
/// Create a copy of ReviewOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewOptionCopyWith<ReviewOption> get copyWith => _$ReviewOptionCopyWithImpl<ReviewOption>(this as ReviewOption, _$identity);

  /// Serializes this ReviewOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReviewOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewOption&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.correct, _this.correct) || other.correct == _this.correct)&&(identical(other.chosen, _this.chosen) || other.chosen == _this.chosen));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReviewOption;
  return Object.hash(runtimeType,_this.key,_this.label,_this.text,_this.correct,_this.chosen);
}

@override
String toString() {
  final _this = this as ReviewOption;
  return 'ReviewOption(key: ${_this.key}, label: ${_this.label}, text: ${_this.text}, correct: ${_this.correct}, chosen: ${_this.chosen})';
}


}

/// @nodoc
abstract mixin class $ReviewOptionCopyWith<$Res>  {
  factory $ReviewOptionCopyWith(ReviewOption value, $Res Function(ReviewOption) _then) = _$ReviewOptionCopyWithImpl;
@useResult
$Res call({
 int key, String label, String text, bool correct, bool chosen
});




}
/// @nodoc
class _$ReviewOptionCopyWithImpl<$Res>
    implements $ReviewOptionCopyWith<$Res> {
  _$ReviewOptionCopyWithImpl(this._self, this._then);

  final ReviewOption _self;
  final $Res Function(ReviewOption) _then;

/// Create a copy of ReviewOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? label = null,Object? text = null,Object? correct = null,Object? chosen = null,}) {
  return _then(ReviewOption(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,correct: null == correct ? _self.correct : correct // ignore: cast_nullable_to_non_nullable
as bool,chosen: null == chosen ? _self.chosen : chosen // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ReviewOption].
extension ReviewOptionPatterns on ReviewOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReviewOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReviewOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReviewOption value)  $default,){
final _that = this;
switch (_that) {
case _ReviewOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReviewOption value)?  $default,){
final _that = this;
switch (_that) {
case _ReviewOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int key,  String label,  String text,  bool correct,  bool chosen)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReviewOption() when $default != null:
return $default(_that.key,_that.label,_that.text,_that.correct,_that.chosen);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int key,  String label,  String text,  bool correct,  bool chosen)  $default,) {final _that = this;
switch (_that) {
case _ReviewOption():
return $default(_that.key,_that.label,_that.text,_that.correct,_that.chosen);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int key,  String label,  String text,  bool correct,  bool chosen)?  $default,) {final _that = this;
switch (_that) {
case _ReviewOption() when $default != null:
return $default(_that.key,_that.label,_that.text,_that.correct,_that.chosen);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReviewOption implements ReviewOption {
  const _ReviewOption({required this.key, required this.label, required this.text, required this.correct, required this.chosen});
  factory _ReviewOption.fromJson(Map<String, dynamic> json) => _$ReviewOptionFromJson(json);

@override final  int key;
@override final  String label;
@override final  String text;
@override final  bool correct;
@override final  bool chosen;

/// Create a copy of ReviewOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewOptionCopyWith<_ReviewOption> get copyWith => __$ReviewOptionCopyWithImpl<_ReviewOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReviewOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewOption&&(identical(other.key, key) || other.key == key)&&(identical(other.label, label) || other.label == label)&&(identical(other.text, text) || other.text == text)&&(identical(other.correct, correct) || other.correct == correct)&&(identical(other.chosen, chosen) || other.chosen == chosen));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,key,label,text,correct,chosen);
}

@override
String toString() {
    return 'ReviewOption(key: $key, label: $label, text: $text, correct: $correct, chosen: $chosen)';
}


}

/// @nodoc
abstract mixin class _$ReviewOptionCopyWith<$Res> implements $ReviewOptionCopyWith<$Res> {
  factory _$ReviewOptionCopyWith(_ReviewOption value, $Res Function(_ReviewOption) _then) = __$ReviewOptionCopyWithImpl;
@override @useResult
$Res call({
 int key, String label, String text, bool correct, bool chosen
});




}
/// @nodoc
class __$ReviewOptionCopyWithImpl<$Res>
    implements _$ReviewOptionCopyWith<$Res> {
  __$ReviewOptionCopyWithImpl(this._self, this._then);

  final _ReviewOption _self;
  final $Res Function(_ReviewOption) _then;

/// Create a copy of ReviewOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? label = null,Object? text = null,Object? correct = null,Object? chosen = null,}) {
  return _then(_ReviewOption(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as int,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,correct: null == correct ? _self.correct : correct // ignore: cast_nullable_to_non_nullable
as bool,chosen: null == chosen ? _self.chosen : chosen // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ReviewItem {

 int get n; String get prompt; int get marks; List<ReviewOption> get options;@JsonKey(unknownEnumValue: ReviewOutcome.unanswered) ReviewOutcome get outcome; String? get explanation;
/// Create a copy of ReviewItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewItemCopyWith<ReviewItem> get copyWith => _$ReviewItemCopyWithImpl<ReviewItem>(this as ReviewItem, _$identity);

  /// Serializes this ReviewItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReviewItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewItem&&(identical(other.n, _this.n) || other.n == _this.n)&&(identical(other.prompt, _this.prompt) || other.prompt == _this.prompt)&&(identical(other.marks, _this.marks) || other.marks == _this.marks)&&const DeepCollectionEquality().equals(other.options, _this.options)&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome)&&(identical(other.explanation, _this.explanation) || other.explanation == _this.explanation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReviewItem;
  return Object.hash(runtimeType,_this.n,_this.prompt,_this.marks,const DeepCollectionEquality().hash(_this.options),_this.outcome,_this.explanation);
}

@override
String toString() {
  final _this = this as ReviewItem;
  return 'ReviewItem(n: ${_this.n}, prompt: ${_this.prompt}, marks: ${_this.marks}, options: ${_this.options}, outcome: ${_this.outcome}, explanation: ${_this.explanation})';
}


}

/// @nodoc
abstract mixin class $ReviewItemCopyWith<$Res>  {
  factory $ReviewItemCopyWith(ReviewItem value, $Res Function(ReviewItem) _then) = _$ReviewItemCopyWithImpl;
@useResult
$Res call({
 int n, String prompt, int marks, List<ReviewOption> options,@JsonKey(unknownEnumValue: ReviewOutcome.unanswered) ReviewOutcome outcome, String? explanation
});




}
/// @nodoc
class _$ReviewItemCopyWithImpl<$Res>
    implements $ReviewItemCopyWith<$Res> {
  _$ReviewItemCopyWithImpl(this._self, this._then);

  final ReviewItem _self;
  final $Res Function(ReviewItem) _then;

/// Create a copy of ReviewItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? n = null,Object? prompt = null,Object? marks = null,Object? options = null,Object? outcome = null,Object? explanation = freezed,}) {
  return _then(ReviewItem(
n: null == n ? _self.n : n // ignore: cast_nullable_to_non_nullable
as int,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,marks: null == marks ? _self.marks : marks // ignore: cast_nullable_to_non_nullable
as int,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<ReviewOption>,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as ReviewOutcome,explanation: freezed == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReviewItem].
extension ReviewItemPatterns on ReviewItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReviewItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReviewItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReviewItem value)  $default,){
final _that = this;
switch (_that) {
case _ReviewItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReviewItem value)?  $default,){
final _that = this;
switch (_that) {
case _ReviewItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int n,  String prompt,  int marks,  List<ReviewOption> options, @JsonKey(unknownEnumValue: ReviewOutcome.unanswered)  ReviewOutcome outcome,  String? explanation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReviewItem() when $default != null:
return $default(_that.n,_that.prompt,_that.marks,_that.options,_that.outcome,_that.explanation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int n,  String prompt,  int marks,  List<ReviewOption> options, @JsonKey(unknownEnumValue: ReviewOutcome.unanswered)  ReviewOutcome outcome,  String? explanation)  $default,) {final _that = this;
switch (_that) {
case _ReviewItem():
return $default(_that.n,_that.prompt,_that.marks,_that.options,_that.outcome,_that.explanation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int n,  String prompt,  int marks,  List<ReviewOption> options, @JsonKey(unknownEnumValue: ReviewOutcome.unanswered)  ReviewOutcome outcome,  String? explanation)?  $default,) {final _that = this;
switch (_that) {
case _ReviewItem() when $default != null:
return $default(_that.n,_that.prompt,_that.marks,_that.options,_that.outcome,_that.explanation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReviewItem implements ReviewItem {
  const _ReviewItem({required this.n, required this.prompt, required this.marks,  List<ReviewOption> options = const <ReviewOption>[], @JsonKey(unknownEnumValue: ReviewOutcome.unanswered) required this.outcome, this.explanation}): _options = options;
  factory _ReviewItem.fromJson(Map<String, dynamic> json) => _$ReviewItemFromJson(json);

@override final  int n;
@override final  String prompt;
@override final  int marks;
 final  List<ReviewOption> _options;
@override@JsonKey() List<ReviewOption> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

@override@JsonKey(unknownEnumValue: ReviewOutcome.unanswered) final  ReviewOutcome outcome;
@override final  String? explanation;

/// Create a copy of ReviewItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewItemCopyWith<_ReviewItem> get copyWith => __$ReviewItemCopyWithImpl<_ReviewItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReviewItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewItem&&(identical(other.n, n) || other.n == n)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.marks, marks) || other.marks == marks)&&const DeepCollectionEquality().equals(other.options, _options)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.explanation, explanation) || other.explanation == explanation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,n,prompt,marks,const DeepCollectionEquality().hash(_options),outcome,explanation);
}

@override
String toString() {
    return 'ReviewItem(n: $n, prompt: $prompt, marks: $marks, options: $options, outcome: $outcome, explanation: $explanation)';
}


}

/// @nodoc
abstract mixin class _$ReviewItemCopyWith<$Res> implements $ReviewItemCopyWith<$Res> {
  factory _$ReviewItemCopyWith(_ReviewItem value, $Res Function(_ReviewItem) _then) = __$ReviewItemCopyWithImpl;
@override @useResult
$Res call({
 int n, String prompt, int marks, List<ReviewOption> options,@JsonKey(unknownEnumValue: ReviewOutcome.unanswered) ReviewOutcome outcome, String? explanation
});




}
/// @nodoc
class __$ReviewItemCopyWithImpl<$Res>
    implements _$ReviewItemCopyWith<$Res> {
  __$ReviewItemCopyWithImpl(this._self, this._then);

  final _ReviewItem _self;
  final $Res Function(_ReviewItem) _then;

/// Create a copy of ReviewItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? n = null,Object? prompt = null,Object? marks = null,Object? options = null,Object? outcome = null,Object? explanation = freezed,}) {
  return _then(_ReviewItem(
n: null == n ? _self.n : n // ignore: cast_nullable_to_non_nullable
as int,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,marks: null == marks ? _self.marks : marks // ignore: cast_nullable_to_non_nullable
as int,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<ReviewOption>,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as ReviewOutcome,explanation: freezed == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TestResult {

 double get score; int get max; int get pct; int get correct; int get wrong; int get unanswered;/// "Submitted Thu 18 Dec 10:24" / "Time ran out — submitted automatically at 10:40"
 String get line;/// Only after the test closes.
 List<ReviewItem>? get review; String? get reviewNote;
/// Create a copy of TestResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TestResultCopyWith<TestResult> get copyWith => _$TestResultCopyWithImpl<TestResult>(this as TestResult, _$identity);

  /// Serializes this TestResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TestResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TestResult&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.max, _this.max) || other.max == _this.max)&&(identical(other.pct, _this.pct) || other.pct == _this.pct)&&(identical(other.correct, _this.correct) || other.correct == _this.correct)&&(identical(other.wrong, _this.wrong) || other.wrong == _this.wrong)&&(identical(other.unanswered, _this.unanswered) || other.unanswered == _this.unanswered)&&(identical(other.line, _this.line) || other.line == _this.line)&&const DeepCollectionEquality().equals(other.review, _this.review)&&(identical(other.reviewNote, _this.reviewNote) || other.reviewNote == _this.reviewNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TestResult;
  return Object.hash(runtimeType,_this.score,_this.max,_this.pct,_this.correct,_this.wrong,_this.unanswered,_this.line,const DeepCollectionEquality().hash(_this.review),_this.reviewNote);
}

@override
String toString() {
  final _this = this as TestResult;
  return 'TestResult(score: ${_this.score}, max: ${_this.max}, pct: ${_this.pct}, correct: ${_this.correct}, wrong: ${_this.wrong}, unanswered: ${_this.unanswered}, line: ${_this.line}, review: ${_this.review}, reviewNote: ${_this.reviewNote})';
}


}

/// @nodoc
abstract mixin class $TestResultCopyWith<$Res>  {
  factory $TestResultCopyWith(TestResult value, $Res Function(TestResult) _then) = _$TestResultCopyWithImpl;
@useResult
$Res call({
 double score, int max, int pct, int correct, int wrong, int unanswered, String line, List<ReviewItem>? review, String? reviewNote
});




}
/// @nodoc
class _$TestResultCopyWithImpl<$Res>
    implements $TestResultCopyWith<$Res> {
  _$TestResultCopyWithImpl(this._self, this._then);

  final TestResult _self;
  final $Res Function(TestResult) _then;

/// Create a copy of TestResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? score = null,Object? max = null,Object? pct = null,Object? correct = null,Object? wrong = null,Object? unanswered = null,Object? line = null,Object? review = freezed,Object? reviewNote = freezed,}) {
  return _then(TestResult(
score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as int,pct: null == pct ? _self.pct : pct // ignore: cast_nullable_to_non_nullable
as int,correct: null == correct ? _self.correct : correct // ignore: cast_nullable_to_non_nullable
as int,wrong: null == wrong ? _self.wrong : wrong // ignore: cast_nullable_to_non_nullable
as int,unanswered: null == unanswered ? _self.unanswered : unanswered // ignore: cast_nullable_to_non_nullable
as int,line: null == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as String,review: freezed == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as List<ReviewItem>?,reviewNote: freezed == reviewNote ? _self.reviewNote : reviewNote // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TestResult].
extension TestResultPatterns on TestResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TestResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TestResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TestResult value)  $default,){
final _that = this;
switch (_that) {
case _TestResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TestResult value)?  $default,){
final _that = this;
switch (_that) {
case _TestResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double score,  int max,  int pct,  int correct,  int wrong,  int unanswered,  String line,  List<ReviewItem>? review,  String? reviewNote)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TestResult() when $default != null:
return $default(_that.score,_that.max,_that.pct,_that.correct,_that.wrong,_that.unanswered,_that.line,_that.review,_that.reviewNote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double score,  int max,  int pct,  int correct,  int wrong,  int unanswered,  String line,  List<ReviewItem>? review,  String? reviewNote)  $default,) {final _that = this;
switch (_that) {
case _TestResult():
return $default(_that.score,_that.max,_that.pct,_that.correct,_that.wrong,_that.unanswered,_that.line,_that.review,_that.reviewNote);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double score,  int max,  int pct,  int correct,  int wrong,  int unanswered,  String line,  List<ReviewItem>? review,  String? reviewNote)?  $default,) {final _that = this;
switch (_that) {
case _TestResult() when $default != null:
return $default(_that.score,_that.max,_that.pct,_that.correct,_that.wrong,_that.unanswered,_that.line,_that.review,_that.reviewNote);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TestResult implements TestResult {
  const _TestResult({required this.score, required this.max, required this.pct, required this.correct, required this.wrong, required this.unanswered, required this.line,  List<ReviewItem>? review, this.reviewNote}): _review = review;
  factory _TestResult.fromJson(Map<String, dynamic> json) => _$TestResultFromJson(json);

@override final  double score;
@override final  int max;
@override final  int pct;
@override final  int correct;
@override final  int wrong;
@override final  int unanswered;
/// "Submitted Thu 18 Dec 10:24" / "Time ran out — submitted automatically at 10:40"
@override final  String line;
/// Only after the test closes.
 final  List<ReviewItem>? _review;
/// Only after the test closes.
@override List<ReviewItem>? get review {
  final value = _review;
  if (value == null) return null;
  if (_review is EqualUnmodifiableListView) return _review;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? reviewNote;

/// Create a copy of TestResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TestResultCopyWith<_TestResult> get copyWith => __$TestResultCopyWithImpl<_TestResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TestResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TestResult&&(identical(other.score, score) || other.score == score)&&(identical(other.max, max) || other.max == max)&&(identical(other.pct, pct) || other.pct == pct)&&(identical(other.correct, correct) || other.correct == correct)&&(identical(other.wrong, wrong) || other.wrong == wrong)&&(identical(other.unanswered, unanswered) || other.unanswered == unanswered)&&(identical(other.line, line) || other.line == line)&&const DeepCollectionEquality().equals(other.review, _review)&&(identical(other.reviewNote, reviewNote) || other.reviewNote == reviewNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,score,max,pct,correct,wrong,unanswered,line,const DeepCollectionEquality().hash(_review),reviewNote);
}

@override
String toString() {
    return 'TestResult(score: $score, max: $max, pct: $pct, correct: $correct, wrong: $wrong, unanswered: $unanswered, line: $line, review: $review, reviewNote: $reviewNote)';
}


}

/// @nodoc
abstract mixin class _$TestResultCopyWith<$Res> implements $TestResultCopyWith<$Res> {
  factory _$TestResultCopyWith(_TestResult value, $Res Function(_TestResult) _then) = __$TestResultCopyWithImpl;
@override @useResult
$Res call({
 double score, int max, int pct, int correct, int wrong, int unanswered, String line, List<ReviewItem>? review, String? reviewNote
});




}
/// @nodoc
class __$TestResultCopyWithImpl<$Res>
    implements _$TestResultCopyWith<$Res> {
  __$TestResultCopyWithImpl(this._self, this._then);

  final _TestResult _self;
  final $Res Function(_TestResult) _then;

/// Create a copy of TestResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? score = null,Object? max = null,Object? pct = null,Object? correct = null,Object? wrong = null,Object? unanswered = null,Object? line = null,Object? review = freezed,Object? reviewNote = freezed,}) {
  return _then(_TestResult(
score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as int,pct: null == pct ? _self.pct : pct // ignore: cast_nullable_to_non_nullable
as int,correct: null == correct ? _self.correct : correct // ignore: cast_nullable_to_non_nullable
as int,wrong: null == wrong ? _self.wrong : wrong // ignore: cast_nullable_to_non_nullable
as int,unanswered: null == unanswered ? _self.unanswered : unanswered // ignore: cast_nullable_to_non_nullable
as int,line: null == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as String,review: freezed == review ? _self._review : review // ignore: cast_nullable_to_non_nullable
as List<ReviewItem>?,reviewNote: freezed == reviewNote ? _self.reviewNote : reviewNote // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$StudentTest {

 String get id; String get batchCode; String get title;@JsonKey(unknownEnumValue: StudentTestState.upcoming) StudentTestState get state; String get stateLabel;@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant get tagVariant; String get line; String get windowLabel; String? get resultLabel;@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) TestAction? get action; String? get instructions; List<String> get rules; int get durationMin; int get questionCount; int get maxMarks;/// Why the test cannot be started (shown verbatim).
 String? get blockedReason; TestAttempt? get attempt; TestResult? get result;/// "Results appear when your teacher releases them".
 String? get pendingNote;
/// Create a copy of StudentTest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StudentTestCopyWith<StudentTest> get copyWith => _$StudentTestCopyWithImpl<StudentTest>(this as StudentTest, _$identity);

  /// Serializes this StudentTest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StudentTest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StudentTest&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.batchCode, _this.batchCode) || other.batchCode == _this.batchCode)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.stateLabel, _this.stateLabel) || other.stateLabel == _this.stateLabel)&&(identical(other.tagVariant, _this.tagVariant) || other.tagVariant == _this.tagVariant)&&(identical(other.line, _this.line) || other.line == _this.line)&&(identical(other.windowLabel, _this.windowLabel) || other.windowLabel == _this.windowLabel)&&(identical(other.resultLabel, _this.resultLabel) || other.resultLabel == _this.resultLabel)&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.instructions, _this.instructions) || other.instructions == _this.instructions)&&const DeepCollectionEquality().equals(other.rules, _this.rules)&&(identical(other.durationMin, _this.durationMin) || other.durationMin == _this.durationMin)&&(identical(other.questionCount, _this.questionCount) || other.questionCount == _this.questionCount)&&(identical(other.maxMarks, _this.maxMarks) || other.maxMarks == _this.maxMarks)&&(identical(other.blockedReason, _this.blockedReason) || other.blockedReason == _this.blockedReason)&&(identical(other.attempt, _this.attempt) || other.attempt == _this.attempt)&&(identical(other.result, _this.result) || other.result == _this.result)&&(identical(other.pendingNote, _this.pendingNote) || other.pendingNote == _this.pendingNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StudentTest;
  return Object.hashAll([runtimeType,_this.id,_this.batchCode,_this.title,_this.state,_this.stateLabel,_this.tagVariant,_this.line,_this.windowLabel,_this.resultLabel,_this.action,_this.instructions,const DeepCollectionEquality().hash(_this.rules),_this.durationMin,_this.questionCount,_this.maxMarks,_this.blockedReason,_this.attempt,_this.result,_this.pendingNote]);
}

@override
String toString() {
  final _this = this as StudentTest;
  return 'StudentTest(id: ${_this.id}, batchCode: ${_this.batchCode}, title: ${_this.title}, state: ${_this.state}, stateLabel: ${_this.stateLabel}, tagVariant: ${_this.tagVariant}, line: ${_this.line}, windowLabel: ${_this.windowLabel}, resultLabel: ${_this.resultLabel}, action: ${_this.action}, instructions: ${_this.instructions}, rules: ${_this.rules}, durationMin: ${_this.durationMin}, questionCount: ${_this.questionCount}, maxMarks: ${_this.maxMarks}, blockedReason: ${_this.blockedReason}, attempt: ${_this.attempt}, result: ${_this.result}, pendingNote: ${_this.pendingNote})';
}


}

/// @nodoc
abstract mixin class $StudentTestCopyWith<$Res>  {
  factory $StudentTestCopyWith(StudentTest value, $Res Function(StudentTest) _then) = _$StudentTestCopyWithImpl;
@useResult
$Res call({
 String id, String batchCode, String title,@JsonKey(unknownEnumValue: StudentTestState.upcoming) StudentTestState state, String stateLabel,@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant tagVariant, String line, String windowLabel, String? resultLabel,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) TestAction? action, String? instructions, List<String> rules, int durationMin, int questionCount, int maxMarks, String? blockedReason, TestAttempt? attempt, TestResult? result, String? pendingNote
});


$TestAttemptCopyWith<$Res>? get attempt;$TestResultCopyWith<$Res>? get result;

}
/// @nodoc
class _$StudentTestCopyWithImpl<$Res>
    implements $StudentTestCopyWith<$Res> {
  _$StudentTestCopyWithImpl(this._self, this._then);

  final StudentTest _self;
  final $Res Function(StudentTest) _then;

/// Create a copy of StudentTest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? batchCode = null,Object? title = null,Object? state = null,Object? stateLabel = null,Object? tagVariant = null,Object? line = null,Object? windowLabel = null,Object? resultLabel = freezed,Object? action = freezed,Object? instructions = freezed,Object? rules = null,Object? durationMin = null,Object? questionCount = null,Object? maxMarks = null,Object? blockedReason = freezed,Object? attempt = freezed,Object? result = freezed,Object? pendingNote = freezed,}) {
  return _then(StudentTest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,batchCode: null == batchCode ? _self.batchCode : batchCode // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as StudentTestState,stateLabel: null == stateLabel ? _self.stateLabel : stateLabel // ignore: cast_nullable_to_non_nullable
as String,tagVariant: null == tagVariant ? _self.tagVariant : tagVariant // ignore: cast_nullable_to_non_nullable
as TagVariant,line: null == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as String,windowLabel: null == windowLabel ? _self.windowLabel : windowLabel // ignore: cast_nullable_to_non_nullable
as String,resultLabel: freezed == resultLabel ? _self.resultLabel : resultLabel // ignore: cast_nullable_to_non_nullable
as String?,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as TestAction?,instructions: freezed == instructions ? _self.instructions : instructions // ignore: cast_nullable_to_non_nullable
as String?,rules: null == rules ? _self.rules : rules // ignore: cast_nullable_to_non_nullable
as List<String>,durationMin: null == durationMin ? _self.durationMin : durationMin // ignore: cast_nullable_to_non_nullable
as int,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,maxMarks: null == maxMarks ? _self.maxMarks : maxMarks // ignore: cast_nullable_to_non_nullable
as int,blockedReason: freezed == blockedReason ? _self.blockedReason : blockedReason // ignore: cast_nullable_to_non_nullable
as String?,attempt: freezed == attempt ? _self.attempt : attempt // ignore: cast_nullable_to_non_nullable
as TestAttempt?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as TestResult?,pendingNote: freezed == pendingNote ? _self.pendingNote : pendingNote // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of StudentTest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TestAttemptCopyWith<$Res>? get attempt {
    if (_self.attempt == null) {
    return null;
  }

  return $TestAttemptCopyWith<$Res>(_self.attempt!, (value) {
    return _then(_self.copyWith(attempt: value));
  });
}/// Create a copy of StudentTest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TestResultCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $TestResultCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}


/// Adds pattern-matching-related methods to [StudentTest].
extension StudentTestPatterns on StudentTest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StudentTest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StudentTest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StudentTest value)  $default,){
final _that = this;
switch (_that) {
case _StudentTest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StudentTest value)?  $default,){
final _that = this;
switch (_that) {
case _StudentTest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String batchCode,  String title, @JsonKey(unknownEnumValue: StudentTestState.upcoming)  StudentTestState state,  String stateLabel, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant,  String line,  String windowLabel,  String? resultLabel, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  TestAction? action,  String? instructions,  List<String> rules,  int durationMin,  int questionCount,  int maxMarks,  String? blockedReason,  TestAttempt? attempt,  TestResult? result,  String? pendingNote)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StudentTest() when $default != null:
return $default(_that.id,_that.batchCode,_that.title,_that.state,_that.stateLabel,_that.tagVariant,_that.line,_that.windowLabel,_that.resultLabel,_that.action,_that.instructions,_that.rules,_that.durationMin,_that.questionCount,_that.maxMarks,_that.blockedReason,_that.attempt,_that.result,_that.pendingNote);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String batchCode,  String title, @JsonKey(unknownEnumValue: StudentTestState.upcoming)  StudentTestState state,  String stateLabel, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant,  String line,  String windowLabel,  String? resultLabel, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  TestAction? action,  String? instructions,  List<String> rules,  int durationMin,  int questionCount,  int maxMarks,  String? blockedReason,  TestAttempt? attempt,  TestResult? result,  String? pendingNote)  $default,) {final _that = this;
switch (_that) {
case _StudentTest():
return $default(_that.id,_that.batchCode,_that.title,_that.state,_that.stateLabel,_that.tagVariant,_that.line,_that.windowLabel,_that.resultLabel,_that.action,_that.instructions,_that.rules,_that.durationMin,_that.questionCount,_that.maxMarks,_that.blockedReason,_that.attempt,_that.result,_that.pendingNote);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String batchCode,  String title, @JsonKey(unknownEnumValue: StudentTestState.upcoming)  StudentTestState state,  String stateLabel, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant,  String line,  String windowLabel,  String? resultLabel, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  TestAction? action,  String? instructions,  List<String> rules,  int durationMin,  int questionCount,  int maxMarks,  String? blockedReason,  TestAttempt? attempt,  TestResult? result,  String? pendingNote)?  $default,) {final _that = this;
switch (_that) {
case _StudentTest() when $default != null:
return $default(_that.id,_that.batchCode,_that.title,_that.state,_that.stateLabel,_that.tagVariant,_that.line,_that.windowLabel,_that.resultLabel,_that.action,_that.instructions,_that.rules,_that.durationMin,_that.questionCount,_that.maxMarks,_that.blockedReason,_that.attempt,_that.result,_that.pendingNote);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StudentTest implements StudentTest {
  const _StudentTest({required this.id, required this.batchCode, required this.title, @JsonKey(unknownEnumValue: StudentTestState.upcoming) required this.state, required this.stateLabel, @JsonKey(unknownEnumValue: TagVariant.neutral) required this.tagVariant, required this.line, required this.windowLabel, this.resultLabel, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.action, this.instructions,  List<String> rules = const <String>[], required this.durationMin, required this.questionCount, required this.maxMarks, this.blockedReason, this.attempt, this.result, this.pendingNote}): _rules = rules;
  factory _StudentTest.fromJson(Map<String, dynamic> json) => _$StudentTestFromJson(json);

@override final  String id;
@override final  String batchCode;
@override final  String title;
@override@JsonKey(unknownEnumValue: StudentTestState.upcoming) final  StudentTestState state;
@override final  String stateLabel;
@override@JsonKey(unknownEnumValue: TagVariant.neutral) final  TagVariant tagVariant;
@override final  String line;
@override final  String windowLabel;
@override final  String? resultLabel;
@override@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) final  TestAction? action;
@override final  String? instructions;
 final  List<String> _rules;
@override@JsonKey() List<String> get rules {
  if (_rules is EqualUnmodifiableListView) return _rules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rules);
}

@override final  int durationMin;
@override final  int questionCount;
@override final  int maxMarks;
/// Why the test cannot be started (shown verbatim).
@override final  String? blockedReason;
@override final  TestAttempt? attempt;
@override final  TestResult? result;
/// "Results appear when your teacher releases them".
@override final  String? pendingNote;

/// Create a copy of StudentTest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentTestCopyWith<_StudentTest> get copyWith => __$StudentTestCopyWithImpl<_StudentTest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudentTestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StudentTest&&(identical(other.id, id) || other.id == id)&&(identical(other.batchCode, batchCode) || other.batchCode == batchCode)&&(identical(other.title, title) || other.title == title)&&(identical(other.state, state) || other.state == state)&&(identical(other.stateLabel, stateLabel) || other.stateLabel == stateLabel)&&(identical(other.tagVariant, tagVariant) || other.tagVariant == tagVariant)&&(identical(other.line, line) || other.line == line)&&(identical(other.windowLabel, windowLabel) || other.windowLabel == windowLabel)&&(identical(other.resultLabel, resultLabel) || other.resultLabel == resultLabel)&&(identical(other.action, action) || other.action == action)&&(identical(other.instructions, instructions) || other.instructions == instructions)&&const DeepCollectionEquality().equals(other.rules, _rules)&&(identical(other.durationMin, durationMin) || other.durationMin == durationMin)&&(identical(other.questionCount, questionCount) || other.questionCount == questionCount)&&(identical(other.maxMarks, maxMarks) || other.maxMarks == maxMarks)&&(identical(other.blockedReason, blockedReason) || other.blockedReason == blockedReason)&&(identical(other.attempt, attempt) || other.attempt == attempt)&&(identical(other.result, result) || other.result == result)&&(identical(other.pendingNote, pendingNote) || other.pendingNote == pendingNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,batchCode,title,state,stateLabel,tagVariant,line,windowLabel,resultLabel,action,instructions,const DeepCollectionEquality().hash(_rules),durationMin,questionCount,maxMarks,blockedReason,attempt,result,pendingNote]);
}

@override
String toString() {
    return 'StudentTest(id: $id, batchCode: $batchCode, title: $title, state: $state, stateLabel: $stateLabel, tagVariant: $tagVariant, line: $line, windowLabel: $windowLabel, resultLabel: $resultLabel, action: $action, instructions: $instructions, rules: $rules, durationMin: $durationMin, questionCount: $questionCount, maxMarks: $maxMarks, blockedReason: $blockedReason, attempt: $attempt, result: $result, pendingNote: $pendingNote)';
}


}

/// @nodoc
abstract mixin class _$StudentTestCopyWith<$Res> implements $StudentTestCopyWith<$Res> {
  factory _$StudentTestCopyWith(_StudentTest value, $Res Function(_StudentTest) _then) = __$StudentTestCopyWithImpl;
@override @useResult
$Res call({
 String id, String batchCode, String title,@JsonKey(unknownEnumValue: StudentTestState.upcoming) StudentTestState state, String stateLabel,@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant tagVariant, String line, String windowLabel, String? resultLabel,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) TestAction? action, String? instructions, List<String> rules, int durationMin, int questionCount, int maxMarks, String? blockedReason, TestAttempt? attempt, TestResult? result, String? pendingNote
});


@override $TestAttemptCopyWith<$Res>? get attempt;@override $TestResultCopyWith<$Res>? get result;

}
/// @nodoc
class __$StudentTestCopyWithImpl<$Res>
    implements _$StudentTestCopyWith<$Res> {
  __$StudentTestCopyWithImpl(this._self, this._then);

  final _StudentTest _self;
  final $Res Function(_StudentTest) _then;

/// Create a copy of StudentTest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? batchCode = null,Object? title = null,Object? state = null,Object? stateLabel = null,Object? tagVariant = null,Object? line = null,Object? windowLabel = null,Object? resultLabel = freezed,Object? action = freezed,Object? instructions = freezed,Object? rules = null,Object? durationMin = null,Object? questionCount = null,Object? maxMarks = null,Object? blockedReason = freezed,Object? attempt = freezed,Object? result = freezed,Object? pendingNote = freezed,}) {
  return _then(_StudentTest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,batchCode: null == batchCode ? _self.batchCode : batchCode // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as StudentTestState,stateLabel: null == stateLabel ? _self.stateLabel : stateLabel // ignore: cast_nullable_to_non_nullable
as String,tagVariant: null == tagVariant ? _self.tagVariant : tagVariant // ignore: cast_nullable_to_non_nullable
as TagVariant,line: null == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as String,windowLabel: null == windowLabel ? _self.windowLabel : windowLabel // ignore: cast_nullable_to_non_nullable
as String,resultLabel: freezed == resultLabel ? _self.resultLabel : resultLabel // ignore: cast_nullable_to_non_nullable
as String?,action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as TestAction?,instructions: freezed == instructions ? _self.instructions : instructions // ignore: cast_nullable_to_non_nullable
as String?,rules: null == rules ? _self._rules : rules // ignore: cast_nullable_to_non_nullable
as List<String>,durationMin: null == durationMin ? _self.durationMin : durationMin // ignore: cast_nullable_to_non_nullable
as int,questionCount: null == questionCount ? _self.questionCount : questionCount // ignore: cast_nullable_to_non_nullable
as int,maxMarks: null == maxMarks ? _self.maxMarks : maxMarks // ignore: cast_nullable_to_non_nullable
as int,blockedReason: freezed == blockedReason ? _self.blockedReason : blockedReason // ignore: cast_nullable_to_non_nullable
as String?,attempt: freezed == attempt ? _self.attempt : attempt // ignore: cast_nullable_to_non_nullable
as TestAttempt?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as TestResult?,pendingNote: freezed == pendingNote ? _self.pendingNote : pendingNote // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of StudentTest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TestAttemptCopyWith<$Res>? get attempt {
    if (_self.attempt == null) {
    return null;
  }

  return $TestAttemptCopyWith<$Res>(_self.attempt!, (value) {
    return _then(_self.copyWith(attempt: value));
  });
}/// Create a copy of StudentTest
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TestResultCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $TestResultCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}


/// @nodoc
mixin _$AnswerSaved {

 int get answered; DateTime get savedAt;
/// Create a copy of AnswerSaved
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnswerSavedCopyWith<AnswerSaved> get copyWith => _$AnswerSavedCopyWithImpl<AnswerSaved>(this as AnswerSaved, _$identity);

  /// Serializes this AnswerSaved to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AnswerSaved;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnswerSaved&&(identical(other.answered, _this.answered) || other.answered == _this.answered)&&(identical(other.savedAt, _this.savedAt) || other.savedAt == _this.savedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AnswerSaved;
  return Object.hash(runtimeType,_this.answered,_this.savedAt);
}

@override
String toString() {
  final _this = this as AnswerSaved;
  return 'AnswerSaved(answered: ${_this.answered}, savedAt: ${_this.savedAt})';
}


}

/// @nodoc
abstract mixin class $AnswerSavedCopyWith<$Res>  {
  factory $AnswerSavedCopyWith(AnswerSaved value, $Res Function(AnswerSaved) _then) = _$AnswerSavedCopyWithImpl;
@useResult
$Res call({
 int answered, DateTime savedAt
});




}
/// @nodoc
class _$AnswerSavedCopyWithImpl<$Res>
    implements $AnswerSavedCopyWith<$Res> {
  _$AnswerSavedCopyWithImpl(this._self, this._then);

  final AnswerSaved _self;
  final $Res Function(AnswerSaved) _then;

/// Create a copy of AnswerSaved
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? answered = null,Object? savedAt = null,}) {
  return _then(AnswerSaved(
answered: null == answered ? _self.answered : answered // ignore: cast_nullable_to_non_nullable
as int,savedAt: null == savedAt ? _self.savedAt : savedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [AnswerSaved].
extension AnswerSavedPatterns on AnswerSaved {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnswerSaved value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnswerSaved() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnswerSaved value)  $default,){
final _that = this;
switch (_that) {
case _AnswerSaved():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnswerSaved value)?  $default,){
final _that = this;
switch (_that) {
case _AnswerSaved() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int answered,  DateTime savedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnswerSaved() when $default != null:
return $default(_that.answered,_that.savedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int answered,  DateTime savedAt)  $default,) {final _that = this;
switch (_that) {
case _AnswerSaved():
return $default(_that.answered,_that.savedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int answered,  DateTime savedAt)?  $default,) {final _that = this;
switch (_that) {
case _AnswerSaved() when $default != null:
return $default(_that.answered,_that.savedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnswerSaved implements AnswerSaved {
  const _AnswerSaved({required this.answered, required this.savedAt});
  factory _AnswerSaved.fromJson(Map<String, dynamic> json) => _$AnswerSavedFromJson(json);

@override final  int answered;
@override final  DateTime savedAt;

/// Create a copy of AnswerSaved
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnswerSavedCopyWith<_AnswerSaved> get copyWith => __$AnswerSavedCopyWithImpl<_AnswerSaved>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnswerSavedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnswerSaved&&(identical(other.answered, answered) || other.answered == answered)&&(identical(other.savedAt, savedAt) || other.savedAt == savedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,answered,savedAt);
}

@override
String toString() {
    return 'AnswerSaved(answered: $answered, savedAt: $savedAt)';
}


}

/// @nodoc
abstract mixin class _$AnswerSavedCopyWith<$Res> implements $AnswerSavedCopyWith<$Res> {
  factory _$AnswerSavedCopyWith(_AnswerSaved value, $Res Function(_AnswerSaved) _then) = __$AnswerSavedCopyWithImpl;
@override @useResult
$Res call({
 int answered, DateTime savedAt
});




}
/// @nodoc
class __$AnswerSavedCopyWithImpl<$Res>
    implements _$AnswerSavedCopyWith<$Res> {
  __$AnswerSavedCopyWithImpl(this._self, this._then);

  final _AnswerSaved _self;
  final $Res Function(_AnswerSaved) _then;

/// Create a copy of AnswerSaved
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? answered = null,Object? savedAt = null,}) {
  return _then(_AnswerSaved(
answered: null == answered ? _self.answered : answered // ignore: cast_nullable_to_non_nullable
as int,savedAt: null == savedAt ? _self.savedAt : savedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
