// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'announcement.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Announcement {

 String get id;/// "Pinned · Branch" / "Teacher · DM-A"
 String get kicker; String get title; String get body; bool get pinned; DateTime get publishAt; DateTime? get expiresAt; bool get ackRequired; DateTime? get readAt; DateTime? get ackedAt; String get authorName;
/// Create a copy of Announcement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnnouncementCopyWith<Announcement> get copyWith => _$AnnouncementCopyWithImpl<Announcement>(this as Announcement, _$identity);

  /// Serializes this Announcement to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Announcement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Announcement&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kicker, _this.kicker) || other.kicker == _this.kicker)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.pinned, _this.pinned) || other.pinned == _this.pinned)&&(identical(other.publishAt, _this.publishAt) || other.publishAt == _this.publishAt)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt)&&(identical(other.ackRequired, _this.ackRequired) || other.ackRequired == _this.ackRequired)&&(identical(other.readAt, _this.readAt) || other.readAt == _this.readAt)&&(identical(other.ackedAt, _this.ackedAt) || other.ackedAt == _this.ackedAt)&&(identical(other.authorName, _this.authorName) || other.authorName == _this.authorName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Announcement;
  return Object.hash(runtimeType,_this.id,_this.kicker,_this.title,_this.body,_this.pinned,_this.publishAt,_this.expiresAt,_this.ackRequired,_this.readAt,_this.ackedAt,_this.authorName);
}

@override
String toString() {
  final _this = this as Announcement;
  return 'Announcement(id: ${_this.id}, kicker: ${_this.kicker}, title: ${_this.title}, body: ${_this.body}, pinned: ${_this.pinned}, publishAt: ${_this.publishAt}, expiresAt: ${_this.expiresAt}, ackRequired: ${_this.ackRequired}, readAt: ${_this.readAt}, ackedAt: ${_this.ackedAt}, authorName: ${_this.authorName})';
}


}

/// @nodoc
abstract mixin class $AnnouncementCopyWith<$Res>  {
  factory $AnnouncementCopyWith(Announcement value, $Res Function(Announcement) _then) = _$AnnouncementCopyWithImpl;
@useResult
$Res call({
 String id, String kicker, String title, String body, bool pinned, DateTime publishAt, DateTime? expiresAt, bool ackRequired, DateTime? readAt, DateTime? ackedAt, String authorName
});




}
/// @nodoc
class _$AnnouncementCopyWithImpl<$Res>
    implements $AnnouncementCopyWith<$Res> {
  _$AnnouncementCopyWithImpl(this._self, this._then);

  final Announcement _self;
  final $Res Function(Announcement) _then;

/// Create a copy of Announcement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kicker = null,Object? title = null,Object? body = null,Object? pinned = null,Object? publishAt = null,Object? expiresAt = freezed,Object? ackRequired = null,Object? readAt = freezed,Object? ackedAt = freezed,Object? authorName = null,}) {
  return _then(Announcement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kicker: null == kicker ? _self.kicker : kicker // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool,publishAt: null == publishAt ? _self.publishAt : publishAt // ignore: cast_nullable_to_non_nullable
as DateTime,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,ackRequired: null == ackRequired ? _self.ackRequired : ackRequired // ignore: cast_nullable_to_non_nullable
as bool,readAt: freezed == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as DateTime?,ackedAt: freezed == ackedAt ? _self.ackedAt : ackedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,authorName: null == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Announcement].
extension AnnouncementPatterns on Announcement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Announcement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Announcement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Announcement value)  $default,){
final _that = this;
switch (_that) {
case _Announcement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Announcement value)?  $default,){
final _that = this;
switch (_that) {
case _Announcement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String kicker,  String title,  String body,  bool pinned,  DateTime publishAt,  DateTime? expiresAt,  bool ackRequired,  DateTime? readAt,  DateTime? ackedAt,  String authorName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Announcement() when $default != null:
return $default(_that.id,_that.kicker,_that.title,_that.body,_that.pinned,_that.publishAt,_that.expiresAt,_that.ackRequired,_that.readAt,_that.ackedAt,_that.authorName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String kicker,  String title,  String body,  bool pinned,  DateTime publishAt,  DateTime? expiresAt,  bool ackRequired,  DateTime? readAt,  DateTime? ackedAt,  String authorName)  $default,) {final _that = this;
switch (_that) {
case _Announcement():
return $default(_that.id,_that.kicker,_that.title,_that.body,_that.pinned,_that.publishAt,_that.expiresAt,_that.ackRequired,_that.readAt,_that.ackedAt,_that.authorName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String kicker,  String title,  String body,  bool pinned,  DateTime publishAt,  DateTime? expiresAt,  bool ackRequired,  DateTime? readAt,  DateTime? ackedAt,  String authorName)?  $default,) {final _that = this;
switch (_that) {
case _Announcement() when $default != null:
return $default(_that.id,_that.kicker,_that.title,_that.body,_that.pinned,_that.publishAt,_that.expiresAt,_that.ackRequired,_that.readAt,_that.ackedAt,_that.authorName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Announcement extends Announcement {
  const _Announcement({required this.id, required this.kicker, required this.title, required this.body, required this.pinned, required this.publishAt, this.expiresAt, required this.ackRequired, this.readAt, this.ackedAt, required this.authorName}): super._();
  factory _Announcement.fromJson(Map<String, dynamic> json) => _$AnnouncementFromJson(json);

@override final  String id;
/// "Pinned · Branch" / "Teacher · DM-A"
@override final  String kicker;
@override final  String title;
@override final  String body;
@override final  bool pinned;
@override final  DateTime publishAt;
@override final  DateTime? expiresAt;
@override final  bool ackRequired;
@override final  DateTime? readAt;
@override final  DateTime? ackedAt;
@override final  String authorName;

/// Create a copy of Announcement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnnouncementCopyWith<_Announcement> get copyWith => __$AnnouncementCopyWithImpl<_Announcement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnnouncementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Announcement&&(identical(other.id, id) || other.id == id)&&(identical(other.kicker, kicker) || other.kicker == kicker)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.pinned, pinned) || other.pinned == pinned)&&(identical(other.publishAt, publishAt) || other.publishAt == publishAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.ackRequired, ackRequired) || other.ackRequired == ackRequired)&&(identical(other.readAt, readAt) || other.readAt == readAt)&&(identical(other.ackedAt, ackedAt) || other.ackedAt == ackedAt)&&(identical(other.authorName, authorName) || other.authorName == authorName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,kicker,title,body,pinned,publishAt,expiresAt,ackRequired,readAt,ackedAt,authorName);
}

@override
String toString() {
    return 'Announcement(id: $id, kicker: $kicker, title: $title, body: $body, pinned: $pinned, publishAt: $publishAt, expiresAt: $expiresAt, ackRequired: $ackRequired, readAt: $readAt, ackedAt: $ackedAt, authorName: $authorName)';
}


}

/// @nodoc
abstract mixin class _$AnnouncementCopyWith<$Res> implements $AnnouncementCopyWith<$Res> {
  factory _$AnnouncementCopyWith(_Announcement value, $Res Function(_Announcement) _then) = __$AnnouncementCopyWithImpl;
@override @useResult
$Res call({
 String id, String kicker, String title, String body, bool pinned, DateTime publishAt, DateTime? expiresAt, bool ackRequired, DateTime? readAt, DateTime? ackedAt, String authorName
});




}
/// @nodoc
class __$AnnouncementCopyWithImpl<$Res>
    implements _$AnnouncementCopyWith<$Res> {
  __$AnnouncementCopyWithImpl(this._self, this._then);

  final _Announcement _self;
  final $Res Function(_Announcement) _then;

/// Create a copy of Announcement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kicker = null,Object? title = null,Object? body = null,Object? pinned = null,Object? publishAt = null,Object? expiresAt = freezed,Object? ackRequired = null,Object? readAt = freezed,Object? ackedAt = freezed,Object? authorName = null,}) {
  return _then(_Announcement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,kicker: null == kicker ? _self.kicker : kicker // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool,publishAt: null == publishAt ? _self.publishAt : publishAt // ignore: cast_nullable_to_non_nullable
as DateTime,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,ackRequired: null == ackRequired ? _self.ackRequired : ackRequired // ignore: cast_nullable_to_non_nullable
as bool,readAt: freezed == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as DateTime?,ackedAt: freezed == ackedAt ? _self.ackedAt : ackedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,authorName: null == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AnnouncementFeed {

 List<Announcement> get items; int get unread;
/// Create a copy of AnnouncementFeed
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnnouncementFeedCopyWith<AnnouncementFeed> get copyWith => _$AnnouncementFeedCopyWithImpl<AnnouncementFeed>(this as AnnouncementFeed, _$identity);

  /// Serializes this AnnouncementFeed to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AnnouncementFeed;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnnouncementFeed&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.unread, _this.unread) || other.unread == _this.unread));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AnnouncementFeed;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.unread);
}

@override
String toString() {
  final _this = this as AnnouncementFeed;
  return 'AnnouncementFeed(items: ${_this.items}, unread: ${_this.unread})';
}


}

/// @nodoc
abstract mixin class $AnnouncementFeedCopyWith<$Res>  {
  factory $AnnouncementFeedCopyWith(AnnouncementFeed value, $Res Function(AnnouncementFeed) _then) = _$AnnouncementFeedCopyWithImpl;
@useResult
$Res call({
 List<Announcement> items, int unread
});




}
/// @nodoc
class _$AnnouncementFeedCopyWithImpl<$Res>
    implements $AnnouncementFeedCopyWith<$Res> {
  _$AnnouncementFeedCopyWithImpl(this._self, this._then);

  final AnnouncementFeed _self;
  final $Res Function(AnnouncementFeed) _then;

/// Create a copy of AnnouncementFeed
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? unread = null,}) {
  return _then(AnnouncementFeed(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Announcement>,unread: null == unread ? _self.unread : unread // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AnnouncementFeed].
extension AnnouncementFeedPatterns on AnnouncementFeed {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnnouncementFeed value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnnouncementFeed() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnnouncementFeed value)  $default,){
final _that = this;
switch (_that) {
case _AnnouncementFeed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnnouncementFeed value)?  $default,){
final _that = this;
switch (_that) {
case _AnnouncementFeed() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Announcement> items,  int unread)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnnouncementFeed() when $default != null:
return $default(_that.items,_that.unread);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Announcement> items,  int unread)  $default,) {final _that = this;
switch (_that) {
case _AnnouncementFeed():
return $default(_that.items,_that.unread);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Announcement> items,  int unread)?  $default,) {final _that = this;
switch (_that) {
case _AnnouncementFeed() when $default != null:
return $default(_that.items,_that.unread);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnnouncementFeed extends AnnouncementFeed {
  const _AnnouncementFeed({ List<Announcement> items = const <Announcement>[], required this.unread}): _items = items,super._();
  factory _AnnouncementFeed.fromJson(Map<String, dynamic> json) => _$AnnouncementFeedFromJson(json);

 final  List<Announcement> _items;
@override@JsonKey() List<Announcement> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int unread;

/// Create a copy of AnnouncementFeed
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnnouncementFeedCopyWith<_AnnouncementFeed> get copyWith => __$AnnouncementFeedCopyWithImpl<_AnnouncementFeed>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnnouncementFeedToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnnouncementFeed&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.unread, unread) || other.unread == unread));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),unread);
}

@override
String toString() {
    return 'AnnouncementFeed(items: $items, unread: $unread)';
}


}

/// @nodoc
abstract mixin class _$AnnouncementFeedCopyWith<$Res> implements $AnnouncementFeedCopyWith<$Res> {
  factory _$AnnouncementFeedCopyWith(_AnnouncementFeed value, $Res Function(_AnnouncementFeed) _then) = __$AnnouncementFeedCopyWithImpl;
@override @useResult
$Res call({
 List<Announcement> items, int unread
});




}
/// @nodoc
class __$AnnouncementFeedCopyWithImpl<$Res>
    implements _$AnnouncementFeedCopyWith<$Res> {
  __$AnnouncementFeedCopyWithImpl(this._self, this._then);

  final _AnnouncementFeed _self;
  final $Res Function(_AnnouncementFeed) _then;

/// Create a copy of AnnouncementFeed
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? unread = null,}) {
  return _then(_AnnouncementFeed(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Announcement>,unread: null == unread ? _self.unread : unread // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
