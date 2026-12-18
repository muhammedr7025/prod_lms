// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notes.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NoteItem {

 String get id; String get title;/// PDF | Slides | Video | XLSX | ZIP | Link
 String get type; String get meta;@JsonKey(unknownEnumValue: NoteStatus.scheduled) NoteStatus get status;/// "Open" / "Locked · Pay now" / "Scheduled · 24 Oct"
 String get label;@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant get tagVariant;
/// Create a copy of NoteItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteItemCopyWith<NoteItem> get copyWith => _$NoteItemCopyWithImpl<NoteItem>(this as NoteItem, _$identity);

  /// Serializes this NoteItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoteItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.meta, _this.meta) || other.meta == _this.meta)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.tagVariant, _this.tagVariant) || other.tagVariant == _this.tagVariant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoteItem;
  return Object.hash(runtimeType,_this.id,_this.title,_this.type,_this.meta,_this.status,_this.label,_this.tagVariant);
}

@override
String toString() {
  final _this = this as NoteItem;
  return 'NoteItem(id: ${_this.id}, title: ${_this.title}, type: ${_this.type}, meta: ${_this.meta}, status: ${_this.status}, label: ${_this.label}, tagVariant: ${_this.tagVariant})';
}


}

/// @nodoc
abstract mixin class $NoteItemCopyWith<$Res>  {
  factory $NoteItemCopyWith(NoteItem value, $Res Function(NoteItem) _then) = _$NoteItemCopyWithImpl;
@useResult
$Res call({
 String id, String title, String type, String meta,@JsonKey(unknownEnumValue: NoteStatus.scheduled) NoteStatus status, String label,@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant tagVariant
});




}
/// @nodoc
class _$NoteItemCopyWithImpl<$Res>
    implements $NoteItemCopyWith<$Res> {
  _$NoteItemCopyWithImpl(this._self, this._then);

  final NoteItem _self;
  final $Res Function(NoteItem) _then;

/// Create a copy of NoteItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? type = null,Object? meta = null,Object? status = null,Object? label = null,Object? tagVariant = null,}) {
  return _then(NoteItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as NoteStatus,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,tagVariant: null == tagVariant ? _self.tagVariant : tagVariant // ignore: cast_nullable_to_non_nullable
as TagVariant,
  ));
}

}


/// Adds pattern-matching-related methods to [NoteItem].
extension NoteItemPatterns on NoteItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoteItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoteItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoteItem value)  $default,){
final _that = this;
switch (_that) {
case _NoteItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoteItem value)?  $default,){
final _that = this;
switch (_that) {
case _NoteItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String type,  String meta, @JsonKey(unknownEnumValue: NoteStatus.scheduled)  NoteStatus status,  String label, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoteItem() when $default != null:
return $default(_that.id,_that.title,_that.type,_that.meta,_that.status,_that.label,_that.tagVariant);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String type,  String meta, @JsonKey(unknownEnumValue: NoteStatus.scheduled)  NoteStatus status,  String label, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant)  $default,) {final _that = this;
switch (_that) {
case _NoteItem():
return $default(_that.id,_that.title,_that.type,_that.meta,_that.status,_that.label,_that.tagVariant);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String type,  String meta, @JsonKey(unknownEnumValue: NoteStatus.scheduled)  NoteStatus status,  String label, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant)?  $default,) {final _that = this;
switch (_that) {
case _NoteItem() when $default != null:
return $default(_that.id,_that.title,_that.type,_that.meta,_that.status,_that.label,_that.tagVariant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoteItem implements NoteItem {
  const _NoteItem({required this.id, required this.title, required this.type, required this.meta, @JsonKey(unknownEnumValue: NoteStatus.scheduled) required this.status, required this.label, @JsonKey(unknownEnumValue: TagVariant.neutral) required this.tagVariant});
  factory _NoteItem.fromJson(Map<String, dynamic> json) => _$NoteItemFromJson(json);

@override final  String id;
@override final  String title;
/// PDF | Slides | Video | XLSX | ZIP | Link
@override final  String type;
@override final  String meta;
@override@JsonKey(unknownEnumValue: NoteStatus.scheduled) final  NoteStatus status;
/// "Open" / "Locked · Pay now" / "Scheduled · 24 Oct"
@override final  String label;
@override@JsonKey(unknownEnumValue: TagVariant.neutral) final  TagVariant tagVariant;

/// Create a copy of NoteItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoteItemCopyWith<_NoteItem> get copyWith => __$NoteItemCopyWithImpl<_NoteItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoteItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoteItem&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.type, type) || other.type == type)&&(identical(other.meta, meta) || other.meta == meta)&&(identical(other.status, status) || other.status == status)&&(identical(other.label, label) || other.label == label)&&(identical(other.tagVariant, tagVariant) || other.tagVariant == tagVariant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,type,meta,status,label,tagVariant);
}

@override
String toString() {
    return 'NoteItem(id: $id, title: $title, type: $type, meta: $meta, status: $status, label: $label, tagVariant: $tagVariant)';
}


}

/// @nodoc
abstract mixin class _$NoteItemCopyWith<$Res> implements $NoteItemCopyWith<$Res> {
  factory _$NoteItemCopyWith(_NoteItem value, $Res Function(_NoteItem) _then) = __$NoteItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String type, String meta,@JsonKey(unknownEnumValue: NoteStatus.scheduled) NoteStatus status, String label,@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant tagVariant
});




}
/// @nodoc
class __$NoteItemCopyWithImpl<$Res>
    implements _$NoteItemCopyWith<$Res> {
  __$NoteItemCopyWithImpl(this._self, this._then);

  final _NoteItem _self;
  final $Res Function(_NoteItem) _then;

/// Create a copy of NoteItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? type = null,Object? meta = null,Object? status = null,Object? label = null,Object? tagVariant = null,}) {
  return _then(_NoteItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,meta: null == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as NoteStatus,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,tagVariant: null == tagVariant ? _self.tagVariant : tagVariant // ignore: cast_nullable_to_non_nullable
as TagVariant,
  ));
}


}


/// @nodoc
mixin _$NoteGroup {

 String get module; List<NoteItem> get items;
/// Create a copy of NoteGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteGroupCopyWith<NoteGroup> get copyWith => _$NoteGroupCopyWithImpl<NoteGroup>(this as NoteGroup, _$identity);

  /// Serializes this NoteGroup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoteGroup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteGroup&&(identical(other.module, _this.module) || other.module == _this.module)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoteGroup;
  return Object.hash(runtimeType,_this.module,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as NoteGroup;
  return 'NoteGroup(module: ${_this.module}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $NoteGroupCopyWith<$Res>  {
  factory $NoteGroupCopyWith(NoteGroup value, $Res Function(NoteGroup) _then) = _$NoteGroupCopyWithImpl;
@useResult
$Res call({
 String module, List<NoteItem> items
});




}
/// @nodoc
class _$NoteGroupCopyWithImpl<$Res>
    implements $NoteGroupCopyWith<$Res> {
  _$NoteGroupCopyWithImpl(this._self, this._then);

  final NoteGroup _self;
  final $Res Function(NoteGroup) _then;

/// Create a copy of NoteGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? module = null,Object? items = null,}) {
  return _then(NoteGroup(
module: null == module ? _self.module : module // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<NoteItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [NoteGroup].
extension NoteGroupPatterns on NoteGroup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoteGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoteGroup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoteGroup value)  $default,){
final _that = this;
switch (_that) {
case _NoteGroup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoteGroup value)?  $default,){
final _that = this;
switch (_that) {
case _NoteGroup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String module,  List<NoteItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoteGroup() when $default != null:
return $default(_that.module,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String module,  List<NoteItem> items)  $default,) {final _that = this;
switch (_that) {
case _NoteGroup():
return $default(_that.module,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String module,  List<NoteItem> items)?  $default,) {final _that = this;
switch (_that) {
case _NoteGroup() when $default != null:
return $default(_that.module,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoteGroup implements NoteGroup {
  const _NoteGroup({required this.module,  List<NoteItem> items = const <NoteItem>[]}): _items = items;
  factory _NoteGroup.fromJson(Map<String, dynamic> json) => _$NoteGroupFromJson(json);

@override final  String module;
 final  List<NoteItem> _items;
@override@JsonKey() List<NoteItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of NoteGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoteGroupCopyWith<_NoteGroup> get copyWith => __$NoteGroupCopyWithImpl<_NoteGroup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoteGroupToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoteGroup&&(identical(other.module, module) || other.module == module)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,module,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'NoteGroup(module: $module, items: $items)';
}


}

/// @nodoc
abstract mixin class _$NoteGroupCopyWith<$Res> implements $NoteGroupCopyWith<$Res> {
  factory _$NoteGroupCopyWith(_NoteGroup value, $Res Function(_NoteGroup) _then) = __$NoteGroupCopyWithImpl;
@override @useResult
$Res call({
 String module, List<NoteItem> items
});




}
/// @nodoc
class __$NoteGroupCopyWithImpl<$Res>
    implements _$NoteGroupCopyWith<$Res> {
  __$NoteGroupCopyWithImpl(this._self, this._then);

  final _NoteGroup _self;
  final $Res Function(_NoteGroup) _then;

/// Create a copy of NoteGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? module = null,Object? items = null,}) {
  return _then(_NoteGroup(
module: null == module ? _self.module : module // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<NoteItem>,
  ));
}


}


/// @nodoc
mixin _$LockedBanner {

 String get text; String get payLabel;
/// Create a copy of LockedBanner
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LockedBannerCopyWith<LockedBanner> get copyWith => _$LockedBannerCopyWithImpl<LockedBanner>(this as LockedBanner, _$identity);

  /// Serializes this LockedBanner to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LockedBanner;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LockedBanner&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.payLabel, _this.payLabel) || other.payLabel == _this.payLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LockedBanner;
  return Object.hash(runtimeType,_this.text,_this.payLabel);
}

@override
String toString() {
  final _this = this as LockedBanner;
  return 'LockedBanner(text: ${_this.text}, payLabel: ${_this.payLabel})';
}


}

/// @nodoc
abstract mixin class $LockedBannerCopyWith<$Res>  {
  factory $LockedBannerCopyWith(LockedBanner value, $Res Function(LockedBanner) _then) = _$LockedBannerCopyWithImpl;
@useResult
$Res call({
 String text, String payLabel
});




}
/// @nodoc
class _$LockedBannerCopyWithImpl<$Res>
    implements $LockedBannerCopyWith<$Res> {
  _$LockedBannerCopyWithImpl(this._self, this._then);

  final LockedBanner _self;
  final $Res Function(LockedBanner) _then;

/// Create a copy of LockedBanner
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? payLabel = null,}) {
  return _then(LockedBanner(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,payLabel: null == payLabel ? _self.payLabel : payLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LockedBanner].
extension LockedBannerPatterns on LockedBanner {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LockedBanner value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LockedBanner() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LockedBanner value)  $default,){
final _that = this;
switch (_that) {
case _LockedBanner():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LockedBanner value)?  $default,){
final _that = this;
switch (_that) {
case _LockedBanner() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text,  String payLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LockedBanner() when $default != null:
return $default(_that.text,_that.payLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text,  String payLabel)  $default,) {final _that = this;
switch (_that) {
case _LockedBanner():
return $default(_that.text,_that.payLabel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text,  String payLabel)?  $default,) {final _that = this;
switch (_that) {
case _LockedBanner() when $default != null:
return $default(_that.text,_that.payLabel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LockedBanner implements LockedBanner {
  const _LockedBanner({required this.text, required this.payLabel});
  factory _LockedBanner.fromJson(Map<String, dynamic> json) => _$LockedBannerFromJson(json);

@override final  String text;
@override final  String payLabel;

/// Create a copy of LockedBanner
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LockedBannerCopyWith<_LockedBanner> get copyWith => __$LockedBannerCopyWithImpl<_LockedBanner>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LockedBannerToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LockedBanner&&(identical(other.text, text) || other.text == text)&&(identical(other.payLabel, payLabel) || other.payLabel == payLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,text,payLabel);
}

@override
String toString() {
    return 'LockedBanner(text: $text, payLabel: $payLabel)';
}


}

/// @nodoc
abstract mixin class _$LockedBannerCopyWith<$Res> implements $LockedBannerCopyWith<$Res> {
  factory _$LockedBannerCopyWith(_LockedBanner value, $Res Function(_LockedBanner) _then) = __$LockedBannerCopyWithImpl;
@override @useResult
$Res call({
 String text, String payLabel
});




}
/// @nodoc
class __$LockedBannerCopyWithImpl<$Res>
    implements _$LockedBannerCopyWith<$Res> {
  __$LockedBannerCopyWithImpl(this._self, this._then);

  final _LockedBanner _self;
  final $Res Function(_LockedBanner) _then;

/// Create a copy of LockedBanner
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? payLabel = null,}) {
  return _then(_LockedBanner(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,payLabel: null == payLabel ? _self.payLabel : payLabel // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PortalNotes {

 String get kicker; int get available; int get total; LockedBanner? get lockedBanner; PayInfo? get pay; List<NoteGroup> get groups;
/// Create a copy of PortalNotes
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortalNotesCopyWith<PortalNotes> get copyWith => _$PortalNotesCopyWithImpl<PortalNotes>(this as PortalNotes, _$identity);

  /// Serializes this PortalNotes to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PortalNotes;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortalNotes&&(identical(other.kicker, _this.kicker) || other.kicker == _this.kicker)&&(identical(other.available, _this.available) || other.available == _this.available)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.lockedBanner, _this.lockedBanner) || other.lockedBanner == _this.lockedBanner)&&(identical(other.pay, _this.pay) || other.pay == _this.pay)&&const DeepCollectionEquality().equals(other.groups, _this.groups));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PortalNotes;
  return Object.hash(runtimeType,_this.kicker,_this.available,_this.total,_this.lockedBanner,_this.pay,const DeepCollectionEquality().hash(_this.groups));
}

@override
String toString() {
  final _this = this as PortalNotes;
  return 'PortalNotes(kicker: ${_this.kicker}, available: ${_this.available}, total: ${_this.total}, lockedBanner: ${_this.lockedBanner}, pay: ${_this.pay}, groups: ${_this.groups})';
}


}

/// @nodoc
abstract mixin class $PortalNotesCopyWith<$Res>  {
  factory $PortalNotesCopyWith(PortalNotes value, $Res Function(PortalNotes) _then) = _$PortalNotesCopyWithImpl;
@useResult
$Res call({
 String kicker, int available, int total, LockedBanner? lockedBanner, PayInfo? pay, List<NoteGroup> groups
});


$LockedBannerCopyWith<$Res>? get lockedBanner;$PayInfoCopyWith<$Res>? get pay;

}
/// @nodoc
class _$PortalNotesCopyWithImpl<$Res>
    implements $PortalNotesCopyWith<$Res> {
  _$PortalNotesCopyWithImpl(this._self, this._then);

  final PortalNotes _self;
  final $Res Function(PortalNotes) _then;

/// Create a copy of PortalNotes
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kicker = null,Object? available = null,Object? total = null,Object? lockedBanner = freezed,Object? pay = freezed,Object? groups = null,}) {
  return _then(PortalNotes(
kicker: null == kicker ? _self.kicker : kicker // ignore: cast_nullable_to_non_nullable
as String,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,lockedBanner: freezed == lockedBanner ? _self.lockedBanner : lockedBanner // ignore: cast_nullable_to_non_nullable
as LockedBanner?,pay: freezed == pay ? _self.pay : pay // ignore: cast_nullable_to_non_nullable
as PayInfo?,groups: null == groups ? _self.groups : groups // ignore: cast_nullable_to_non_nullable
as List<NoteGroup>,
  ));
}
/// Create a copy of PortalNotes
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LockedBannerCopyWith<$Res>? get lockedBanner {
    if (_self.lockedBanner == null) {
    return null;
  }

  return $LockedBannerCopyWith<$Res>(_self.lockedBanner!, (value) {
    return _then(_self.copyWith(lockedBanner: value));
  });
}/// Create a copy of PortalNotes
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


/// Adds pattern-matching-related methods to [PortalNotes].
extension PortalNotesPatterns on PortalNotes {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PortalNotes value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PortalNotes() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PortalNotes value)  $default,){
final _that = this;
switch (_that) {
case _PortalNotes():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PortalNotes value)?  $default,){
final _that = this;
switch (_that) {
case _PortalNotes() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kicker,  int available,  int total,  LockedBanner? lockedBanner,  PayInfo? pay,  List<NoteGroup> groups)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PortalNotes() when $default != null:
return $default(_that.kicker,_that.available,_that.total,_that.lockedBanner,_that.pay,_that.groups);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kicker,  int available,  int total,  LockedBanner? lockedBanner,  PayInfo? pay,  List<NoteGroup> groups)  $default,) {final _that = this;
switch (_that) {
case _PortalNotes():
return $default(_that.kicker,_that.available,_that.total,_that.lockedBanner,_that.pay,_that.groups);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kicker,  int available,  int total,  LockedBanner? lockedBanner,  PayInfo? pay,  List<NoteGroup> groups)?  $default,) {final _that = this;
switch (_that) {
case _PortalNotes() when $default != null:
return $default(_that.kicker,_that.available,_that.total,_that.lockedBanner,_that.pay,_that.groups);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PortalNotes implements PortalNotes {
  const _PortalNotes({required this.kicker, required this.available, required this.total, this.lockedBanner, this.pay,  List<NoteGroup> groups = const <NoteGroup>[]}): _groups = groups;
  factory _PortalNotes.fromJson(Map<String, dynamic> json) => _$PortalNotesFromJson(json);

@override final  String kicker;
@override final  int available;
@override final  int total;
@override final  LockedBanner? lockedBanner;
@override final  PayInfo? pay;
 final  List<NoteGroup> _groups;
@override@JsonKey() List<NoteGroup> get groups {
  if (_groups is EqualUnmodifiableListView) return _groups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groups);
}


/// Create a copy of PortalNotes
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PortalNotesCopyWith<_PortalNotes> get copyWith => __$PortalNotesCopyWithImpl<_PortalNotes>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PortalNotesToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PortalNotes&&(identical(other.kicker, kicker) || other.kicker == kicker)&&(identical(other.available, available) || other.available == available)&&(identical(other.total, total) || other.total == total)&&(identical(other.lockedBanner, lockedBanner) || other.lockedBanner == lockedBanner)&&(identical(other.pay, pay) || other.pay == pay)&&const DeepCollectionEquality().equals(other.groups, _groups));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kicker,available,total,lockedBanner,pay,const DeepCollectionEquality().hash(_groups));
}

@override
String toString() {
    return 'PortalNotes(kicker: $kicker, available: $available, total: $total, lockedBanner: $lockedBanner, pay: $pay, groups: $groups)';
}


}

/// @nodoc
abstract mixin class _$PortalNotesCopyWith<$Res> implements $PortalNotesCopyWith<$Res> {
  factory _$PortalNotesCopyWith(_PortalNotes value, $Res Function(_PortalNotes) _then) = __$PortalNotesCopyWithImpl;
@override @useResult
$Res call({
 String kicker, int available, int total, LockedBanner? lockedBanner, PayInfo? pay, List<NoteGroup> groups
});


@override $LockedBannerCopyWith<$Res>? get lockedBanner;@override $PayInfoCopyWith<$Res>? get pay;

}
/// @nodoc
class __$PortalNotesCopyWithImpl<$Res>
    implements _$PortalNotesCopyWith<$Res> {
  __$PortalNotesCopyWithImpl(this._self, this._then);

  final _PortalNotes _self;
  final $Res Function(_PortalNotes) _then;

/// Create a copy of PortalNotes
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kicker = null,Object? available = null,Object? total = null,Object? lockedBanner = freezed,Object? pay = freezed,Object? groups = null,}) {
  return _then(_PortalNotes(
kicker: null == kicker ? _self.kicker : kicker // ignore: cast_nullable_to_non_nullable
as String,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,lockedBanner: freezed == lockedBanner ? _self.lockedBanner : lockedBanner // ignore: cast_nullable_to_non_nullable
as LockedBanner?,pay: freezed == pay ? _self.pay : pay // ignore: cast_nullable_to_non_nullable
as PayInfo?,groups: null == groups ? _self._groups : groups // ignore: cast_nullable_to_non_nullable
as List<NoteGroup>,
  ));
}

/// Create a copy of PortalNotes
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LockedBannerCopyWith<$Res>? get lockedBanner {
    if (_self.lockedBanner == null) {
    return null;
  }

  return $LockedBannerCopyWith<$Res>(_self.lockedBanner!, (value) {
    return _then(_self.copyWith(lockedBanner: value));
  });
}/// Create a copy of PortalNotes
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
mixin _$NoteOpen {

 String get kind; String get url; DateTime? get expiresAt; bool get watermarked;
/// Create a copy of NoteOpen
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteOpenCopyWith<NoteOpen> get copyWith => _$NoteOpenCopyWithImpl<NoteOpen>(this as NoteOpen, _$identity);

  /// Serializes this NoteOpen to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoteOpen;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteOpen&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.watermarked, _this.watermarked) || other.watermarked == _this.watermarked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoteOpen;
  return Object.hash(runtimeType,_this.kind,_this.url,_this.expiresAt,_this.watermarked);
}

@override
String toString() {
  final _this = this as NoteOpen;
  return 'NoteOpen(kind: ${_this.kind}, url: ${_this.url}, expiresAt: ${_this.expiresAt}, watermarked: ${_this.watermarked})';
}


}

/// @nodoc
abstract mixin class $NoteOpenCopyWith<$Res>  {
  factory $NoteOpenCopyWith(NoteOpen value, $Res Function(NoteOpen) _then) = _$NoteOpenCopyWithImpl;
@useResult
$Res call({
 String kind, String url, DateTime? expiresAt, bool watermarked
});




}
/// @nodoc
class _$NoteOpenCopyWithImpl<$Res>
    implements $NoteOpenCopyWith<$Res> {
  _$NoteOpenCopyWithImpl(this._self, this._then);

  final NoteOpen _self;
  final $Res Function(NoteOpen) _then;

/// Create a copy of NoteOpen
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? url = null,Object? expiresAt = freezed,Object? watermarked = null,}) {
  return _then(NoteOpen(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,watermarked: null == watermarked ? _self.watermarked : watermarked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [NoteOpen].
extension NoteOpenPatterns on NoteOpen {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoteOpen value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoteOpen() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoteOpen value)  $default,){
final _that = this;
switch (_that) {
case _NoteOpen():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoteOpen value)?  $default,){
final _that = this;
switch (_that) {
case _NoteOpen() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kind,  String url,  DateTime? expiresAt,  bool watermarked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoteOpen() when $default != null:
return $default(_that.kind,_that.url,_that.expiresAt,_that.watermarked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kind,  String url,  DateTime? expiresAt,  bool watermarked)  $default,) {final _that = this;
switch (_that) {
case _NoteOpen():
return $default(_that.kind,_that.url,_that.expiresAt,_that.watermarked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kind,  String url,  DateTime? expiresAt,  bool watermarked)?  $default,) {final _that = this;
switch (_that) {
case _NoteOpen() when $default != null:
return $default(_that.kind,_that.url,_that.expiresAt,_that.watermarked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoteOpen implements NoteOpen {
  const _NoteOpen({required this.kind, required this.url, this.expiresAt, required this.watermarked});
  factory _NoteOpen.fromJson(Map<String, dynamic> json) => _$NoteOpenFromJson(json);

@override final  String kind;
@override final  String url;
@override final  DateTime? expiresAt;
@override final  bool watermarked;

/// Create a copy of NoteOpen
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoteOpenCopyWith<_NoteOpen> get copyWith => __$NoteOpenCopyWithImpl<_NoteOpen>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoteOpenToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoteOpen&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.url, url) || other.url == url)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.watermarked, watermarked) || other.watermarked == watermarked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,url,expiresAt,watermarked);
}

@override
String toString() {
    return 'NoteOpen(kind: $kind, url: $url, expiresAt: $expiresAt, watermarked: $watermarked)';
}


}

/// @nodoc
abstract mixin class _$NoteOpenCopyWith<$Res> implements $NoteOpenCopyWith<$Res> {
  factory _$NoteOpenCopyWith(_NoteOpen value, $Res Function(_NoteOpen) _then) = __$NoteOpenCopyWithImpl;
@override @useResult
$Res call({
 String kind, String url, DateTime? expiresAt, bool watermarked
});




}
/// @nodoc
class __$NoteOpenCopyWithImpl<$Res>
    implements _$NoteOpenCopyWith<$Res> {
  __$NoteOpenCopyWithImpl(this._self, this._then);

  final _NoteOpen _self;
  final $Res Function(_NoteOpen) _then;

/// Create a copy of NoteOpen
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? url = null,Object? expiresAt = freezed,Object? watermarked = null,}) {
  return _then(_NoteOpen(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,watermarked: null == watermarked ? _self.watermarked : watermarked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
