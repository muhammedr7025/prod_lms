// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'work.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WorkSubmission {

 DateTime get submittedAt;/// "Submitted Sun 11 Oct 18:00 · 1 day late"
 String get line; String? get fileName; String? get text; String? get feedback;
/// Create a copy of WorkSubmission
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkSubmissionCopyWith<WorkSubmission> get copyWith => _$WorkSubmissionCopyWithImpl<WorkSubmission>(this as WorkSubmission, _$identity);

  /// Serializes this WorkSubmission to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WorkSubmission;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkSubmission&&(identical(other.submittedAt, _this.submittedAt) || other.submittedAt == _this.submittedAt)&&(identical(other.line, _this.line) || other.line == _this.line)&&(identical(other.fileName, _this.fileName) || other.fileName == _this.fileName)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.feedback, _this.feedback) || other.feedback == _this.feedback));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorkSubmission;
  return Object.hash(runtimeType,_this.submittedAt,_this.line,_this.fileName,_this.text,_this.feedback);
}

@override
String toString() {
  final _this = this as WorkSubmission;
  return 'WorkSubmission(submittedAt: ${_this.submittedAt}, line: ${_this.line}, fileName: ${_this.fileName}, text: ${_this.text}, feedback: ${_this.feedback})';
}


}

/// @nodoc
abstract mixin class $WorkSubmissionCopyWith<$Res>  {
  factory $WorkSubmissionCopyWith(WorkSubmission value, $Res Function(WorkSubmission) _then) = _$WorkSubmissionCopyWithImpl;
@useResult
$Res call({
 DateTime submittedAt, String line, String? fileName, String? text, String? feedback
});




}
/// @nodoc
class _$WorkSubmissionCopyWithImpl<$Res>
    implements $WorkSubmissionCopyWith<$Res> {
  _$WorkSubmissionCopyWithImpl(this._self, this._then);

  final WorkSubmission _self;
  final $Res Function(WorkSubmission) _then;

/// Create a copy of WorkSubmission
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? submittedAt = null,Object? line = null,Object? fileName = freezed,Object? text = freezed,Object? feedback = freezed,}) {
  return _then(WorkSubmission(
submittedAt: null == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime,line: null == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as String,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WorkSubmission].
extension WorkSubmissionPatterns on WorkSubmission {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkSubmission value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkSubmission() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkSubmission value)  $default,){
final _that = this;
switch (_that) {
case _WorkSubmission():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkSubmission value)?  $default,){
final _that = this;
switch (_that) {
case _WorkSubmission() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime submittedAt,  String line,  String? fileName,  String? text,  String? feedback)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkSubmission() when $default != null:
return $default(_that.submittedAt,_that.line,_that.fileName,_that.text,_that.feedback);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime submittedAt,  String line,  String? fileName,  String? text,  String? feedback)  $default,) {final _that = this;
switch (_that) {
case _WorkSubmission():
return $default(_that.submittedAt,_that.line,_that.fileName,_that.text,_that.feedback);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime submittedAt,  String line,  String? fileName,  String? text,  String? feedback)?  $default,) {final _that = this;
switch (_that) {
case _WorkSubmission() when $default != null:
return $default(_that.submittedAt,_that.line,_that.fileName,_that.text,_that.feedback);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkSubmission implements WorkSubmission {
  const _WorkSubmission({required this.submittedAt, required this.line, this.fileName, this.text, this.feedback});
  factory _WorkSubmission.fromJson(Map<String, dynamic> json) => _$WorkSubmissionFromJson(json);

@override final  DateTime submittedAt;
/// "Submitted Sun 11 Oct 18:00 · 1 day late"
@override final  String line;
@override final  String? fileName;
@override final  String? text;
@override final  String? feedback;

/// Create a copy of WorkSubmission
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkSubmissionCopyWith<_WorkSubmission> get copyWith => __$WorkSubmissionCopyWithImpl<_WorkSubmission>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkSubmissionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkSubmission&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.line, line) || other.line == line)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.text, text) || other.text == text)&&(identical(other.feedback, feedback) || other.feedback == feedback));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,submittedAt,line,fileName,text,feedback);
}

@override
String toString() {
    return 'WorkSubmission(submittedAt: $submittedAt, line: $line, fileName: $fileName, text: $text, feedback: $feedback)';
}


}

/// @nodoc
abstract mixin class _$WorkSubmissionCopyWith<$Res> implements $WorkSubmissionCopyWith<$Res> {
  factory _$WorkSubmissionCopyWith(_WorkSubmission value, $Res Function(_WorkSubmission) _then) = __$WorkSubmissionCopyWithImpl;
@override @useResult
$Res call({
 DateTime submittedAt, String line, String? fileName, String? text, String? feedback
});




}
/// @nodoc
class __$WorkSubmissionCopyWithImpl<$Res>
    implements _$WorkSubmissionCopyWith<$Res> {
  __$WorkSubmissionCopyWithImpl(this._self, this._then);

  final _WorkSubmission _self;
  final $Res Function(_WorkSubmission) _then;

/// Create a copy of WorkSubmission
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? submittedAt = null,Object? line = null,Object? fileName = freezed,Object? text = freezed,Object? feedback = freezed,}) {
  return _then(_WorkSubmission(
submittedAt: null == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime,line: null == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as String,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,text: freezed == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String?,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$WorkItem {

 String get id; String get batchCode; String get title; String? get instructions; String get dueLabel; int get max;@JsonKey(unknownEnumValue: WorkStatus.closed) WorkStatus get status; String get statusLabel;@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant get tagVariant; bool get canSubmit; String? get blockedReason; WorkSubmission? get submission;
/// Create a copy of WorkItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkItemCopyWith<WorkItem> get copyWith => _$WorkItemCopyWithImpl<WorkItem>(this as WorkItem, _$identity);

  /// Serializes this WorkItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WorkItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.batchCode, _this.batchCode) || other.batchCode == _this.batchCode)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.instructions, _this.instructions) || other.instructions == _this.instructions)&&(identical(other.dueLabel, _this.dueLabel) || other.dueLabel == _this.dueLabel)&&(identical(other.max, _this.max) || other.max == _this.max)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.statusLabel, _this.statusLabel) || other.statusLabel == _this.statusLabel)&&(identical(other.tagVariant, _this.tagVariant) || other.tagVariant == _this.tagVariant)&&(identical(other.canSubmit, _this.canSubmit) || other.canSubmit == _this.canSubmit)&&(identical(other.blockedReason, _this.blockedReason) || other.blockedReason == _this.blockedReason)&&(identical(other.submission, _this.submission) || other.submission == _this.submission));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WorkItem;
  return Object.hash(runtimeType,_this.id,_this.batchCode,_this.title,_this.instructions,_this.dueLabel,_this.max,_this.status,_this.statusLabel,_this.tagVariant,_this.canSubmit,_this.blockedReason,_this.submission);
}

@override
String toString() {
  final _this = this as WorkItem;
  return 'WorkItem(id: ${_this.id}, batchCode: ${_this.batchCode}, title: ${_this.title}, instructions: ${_this.instructions}, dueLabel: ${_this.dueLabel}, max: ${_this.max}, status: ${_this.status}, statusLabel: ${_this.statusLabel}, tagVariant: ${_this.tagVariant}, canSubmit: ${_this.canSubmit}, blockedReason: ${_this.blockedReason}, submission: ${_this.submission})';
}


}

/// @nodoc
abstract mixin class $WorkItemCopyWith<$Res>  {
  factory $WorkItemCopyWith(WorkItem value, $Res Function(WorkItem) _then) = _$WorkItemCopyWithImpl;
@useResult
$Res call({
 String id, String batchCode, String title, String? instructions, String dueLabel, int max,@JsonKey(unknownEnumValue: WorkStatus.closed) WorkStatus status, String statusLabel,@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant tagVariant, bool canSubmit, String? blockedReason, WorkSubmission? submission
});


$WorkSubmissionCopyWith<$Res>? get submission;

}
/// @nodoc
class _$WorkItemCopyWithImpl<$Res>
    implements $WorkItemCopyWith<$Res> {
  _$WorkItemCopyWithImpl(this._self, this._then);

  final WorkItem _self;
  final $Res Function(WorkItem) _then;

/// Create a copy of WorkItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? batchCode = null,Object? title = null,Object? instructions = freezed,Object? dueLabel = null,Object? max = null,Object? status = null,Object? statusLabel = null,Object? tagVariant = null,Object? canSubmit = null,Object? blockedReason = freezed,Object? submission = freezed,}) {
  return _then(WorkItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,batchCode: null == batchCode ? _self.batchCode : batchCode // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,instructions: freezed == instructions ? _self.instructions : instructions // ignore: cast_nullable_to_non_nullable
as String?,dueLabel: null == dueLabel ? _self.dueLabel : dueLabel // ignore: cast_nullable_to_non_nullable
as String,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as WorkStatus,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,tagVariant: null == tagVariant ? _self.tagVariant : tagVariant // ignore: cast_nullable_to_non_nullable
as TagVariant,canSubmit: null == canSubmit ? _self.canSubmit : canSubmit // ignore: cast_nullable_to_non_nullable
as bool,blockedReason: freezed == blockedReason ? _self.blockedReason : blockedReason // ignore: cast_nullable_to_non_nullable
as String?,submission: freezed == submission ? _self.submission : submission // ignore: cast_nullable_to_non_nullable
as WorkSubmission?,
  ));
}
/// Create a copy of WorkItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkSubmissionCopyWith<$Res>? get submission {
    if (_self.submission == null) {
    return null;
  }

  return $WorkSubmissionCopyWith<$Res>(_self.submission!, (value) {
    return _then(_self.copyWith(submission: value));
  });
}
}


/// Adds pattern-matching-related methods to [WorkItem].
extension WorkItemPatterns on WorkItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkItem value)  $default,){
final _that = this;
switch (_that) {
case _WorkItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkItem value)?  $default,){
final _that = this;
switch (_that) {
case _WorkItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String batchCode,  String title,  String? instructions,  String dueLabel,  int max, @JsonKey(unknownEnumValue: WorkStatus.closed)  WorkStatus status,  String statusLabel, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant,  bool canSubmit,  String? blockedReason,  WorkSubmission? submission)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkItem() when $default != null:
return $default(_that.id,_that.batchCode,_that.title,_that.instructions,_that.dueLabel,_that.max,_that.status,_that.statusLabel,_that.tagVariant,_that.canSubmit,_that.blockedReason,_that.submission);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String batchCode,  String title,  String? instructions,  String dueLabel,  int max, @JsonKey(unknownEnumValue: WorkStatus.closed)  WorkStatus status,  String statusLabel, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant,  bool canSubmit,  String? blockedReason,  WorkSubmission? submission)  $default,) {final _that = this;
switch (_that) {
case _WorkItem():
return $default(_that.id,_that.batchCode,_that.title,_that.instructions,_that.dueLabel,_that.max,_that.status,_that.statusLabel,_that.tagVariant,_that.canSubmit,_that.blockedReason,_that.submission);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String batchCode,  String title,  String? instructions,  String dueLabel,  int max, @JsonKey(unknownEnumValue: WorkStatus.closed)  WorkStatus status,  String statusLabel, @JsonKey(unknownEnumValue: TagVariant.neutral)  TagVariant tagVariant,  bool canSubmit,  String? blockedReason,  WorkSubmission? submission)?  $default,) {final _that = this;
switch (_that) {
case _WorkItem() when $default != null:
return $default(_that.id,_that.batchCode,_that.title,_that.instructions,_that.dueLabel,_that.max,_that.status,_that.statusLabel,_that.tagVariant,_that.canSubmit,_that.blockedReason,_that.submission);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WorkItem implements WorkItem {
  const _WorkItem({required this.id, required this.batchCode, required this.title, this.instructions, required this.dueLabel, required this.max, @JsonKey(unknownEnumValue: WorkStatus.closed) required this.status, required this.statusLabel, @JsonKey(unknownEnumValue: TagVariant.neutral) required this.tagVariant, required this.canSubmit, this.blockedReason, this.submission});
  factory _WorkItem.fromJson(Map<String, dynamic> json) => _$WorkItemFromJson(json);

@override final  String id;
@override final  String batchCode;
@override final  String title;
@override final  String? instructions;
@override final  String dueLabel;
@override final  int max;
@override@JsonKey(unknownEnumValue: WorkStatus.closed) final  WorkStatus status;
@override final  String statusLabel;
@override@JsonKey(unknownEnumValue: TagVariant.neutral) final  TagVariant tagVariant;
@override final  bool canSubmit;
@override final  String? blockedReason;
@override final  WorkSubmission? submission;

/// Create a copy of WorkItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkItemCopyWith<_WorkItem> get copyWith => __$WorkItemCopyWithImpl<_WorkItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkItem&&(identical(other.id, id) || other.id == id)&&(identical(other.batchCode, batchCode) || other.batchCode == batchCode)&&(identical(other.title, title) || other.title == title)&&(identical(other.instructions, instructions) || other.instructions == instructions)&&(identical(other.dueLabel, dueLabel) || other.dueLabel == dueLabel)&&(identical(other.max, max) || other.max == max)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusLabel, statusLabel) || other.statusLabel == statusLabel)&&(identical(other.tagVariant, tagVariant) || other.tagVariant == tagVariant)&&(identical(other.canSubmit, canSubmit) || other.canSubmit == canSubmit)&&(identical(other.blockedReason, blockedReason) || other.blockedReason == blockedReason)&&(identical(other.submission, submission) || other.submission == submission));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,batchCode,title,instructions,dueLabel,max,status,statusLabel,tagVariant,canSubmit,blockedReason,submission);
}

@override
String toString() {
    return 'WorkItem(id: $id, batchCode: $batchCode, title: $title, instructions: $instructions, dueLabel: $dueLabel, max: $max, status: $status, statusLabel: $statusLabel, tagVariant: $tagVariant, canSubmit: $canSubmit, blockedReason: $blockedReason, submission: $submission)';
}


}

/// @nodoc
abstract mixin class _$WorkItemCopyWith<$Res> implements $WorkItemCopyWith<$Res> {
  factory _$WorkItemCopyWith(_WorkItem value, $Res Function(_WorkItem) _then) = __$WorkItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String batchCode, String title, String? instructions, String dueLabel, int max,@JsonKey(unknownEnumValue: WorkStatus.closed) WorkStatus status, String statusLabel,@JsonKey(unknownEnumValue: TagVariant.neutral) TagVariant tagVariant, bool canSubmit, String? blockedReason, WorkSubmission? submission
});


@override $WorkSubmissionCopyWith<$Res>? get submission;

}
/// @nodoc
class __$WorkItemCopyWithImpl<$Res>
    implements _$WorkItemCopyWith<$Res> {
  __$WorkItemCopyWithImpl(this._self, this._then);

  final _WorkItem _self;
  final $Res Function(_WorkItem) _then;

/// Create a copy of WorkItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? batchCode = null,Object? title = null,Object? instructions = freezed,Object? dueLabel = null,Object? max = null,Object? status = null,Object? statusLabel = null,Object? tagVariant = null,Object? canSubmit = null,Object? blockedReason = freezed,Object? submission = freezed,}) {
  return _then(_WorkItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,batchCode: null == batchCode ? _self.batchCode : batchCode // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,instructions: freezed == instructions ? _self.instructions : instructions // ignore: cast_nullable_to_non_nullable
as String?,dueLabel: null == dueLabel ? _self.dueLabel : dueLabel // ignore: cast_nullable_to_non_nullable
as String,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as WorkStatus,statusLabel: null == statusLabel ? _self.statusLabel : statusLabel // ignore: cast_nullable_to_non_nullable
as String,tagVariant: null == tagVariant ? _self.tagVariant : tagVariant // ignore: cast_nullable_to_non_nullable
as TagVariant,canSubmit: null == canSubmit ? _self.canSubmit : canSubmit // ignore: cast_nullable_to_non_nullable
as bool,blockedReason: freezed == blockedReason ? _self.blockedReason : blockedReason // ignore: cast_nullable_to_non_nullable
as String?,submission: freezed == submission ? _self.submission : submission // ignore: cast_nullable_to_non_nullable
as WorkSubmission?,
  ));
}

/// Create a copy of WorkItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkSubmissionCopyWith<$Res>? get submission {
    if (_self.submission == null) {
    return null;
  }

  return $WorkSubmissionCopyWith<$Res>(_self.submission!, (value) {
    return _then(_self.copyWith(submission: value));
  });
}
}


/// @nodoc
mixin _$PortalWork {

 String get kicker; List<WorkItem> get items; String get footer;
/// Create a copy of PortalWork
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortalWorkCopyWith<PortalWork> get copyWith => _$PortalWorkCopyWithImpl<PortalWork>(this as PortalWork, _$identity);

  /// Serializes this PortalWork to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PortalWork;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortalWork&&(identical(other.kicker, _this.kicker) || other.kicker == _this.kicker)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.footer, _this.footer) || other.footer == _this.footer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PortalWork;
  return Object.hash(runtimeType,_this.kicker,const DeepCollectionEquality().hash(_this.items),_this.footer);
}

@override
String toString() {
  final _this = this as PortalWork;
  return 'PortalWork(kicker: ${_this.kicker}, items: ${_this.items}, footer: ${_this.footer})';
}


}

/// @nodoc
abstract mixin class $PortalWorkCopyWith<$Res>  {
  factory $PortalWorkCopyWith(PortalWork value, $Res Function(PortalWork) _then) = _$PortalWorkCopyWithImpl;
@useResult
$Res call({
 String kicker, List<WorkItem> items, String footer
});




}
/// @nodoc
class _$PortalWorkCopyWithImpl<$Res>
    implements $PortalWorkCopyWith<$Res> {
  _$PortalWorkCopyWithImpl(this._self, this._then);

  final PortalWork _self;
  final $Res Function(PortalWork) _then;

/// Create a copy of PortalWork
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kicker = null,Object? items = null,Object? footer = null,}) {
  return _then(PortalWork(
kicker: null == kicker ? _self.kicker : kicker // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<WorkItem>,footer: null == footer ? _self.footer : footer // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PortalWork].
extension PortalWorkPatterns on PortalWork {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PortalWork value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PortalWork() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PortalWork value)  $default,){
final _that = this;
switch (_that) {
case _PortalWork():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PortalWork value)?  $default,){
final _that = this;
switch (_that) {
case _PortalWork() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kicker,  List<WorkItem> items,  String footer)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PortalWork() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kicker,  List<WorkItem> items,  String footer)  $default,) {final _that = this;
switch (_that) {
case _PortalWork():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kicker,  List<WorkItem> items,  String footer)?  $default,) {final _that = this;
switch (_that) {
case _PortalWork() when $default != null:
return $default(_that.kicker,_that.items,_that.footer);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PortalWork implements PortalWork {
  const _PortalWork({required this.kicker,  List<WorkItem> items = const <WorkItem>[], required this.footer}): _items = items;
  factory _PortalWork.fromJson(Map<String, dynamic> json) => _$PortalWorkFromJson(json);

@override final  String kicker;
 final  List<WorkItem> _items;
@override@JsonKey() List<WorkItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  String footer;

/// Create a copy of PortalWork
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PortalWorkCopyWith<_PortalWork> get copyWith => __$PortalWorkCopyWithImpl<_PortalWork>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PortalWorkToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PortalWork&&(identical(other.kicker, kicker) || other.kicker == kicker)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.footer, footer) || other.footer == footer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kicker,const DeepCollectionEquality().hash(_items),footer);
}

@override
String toString() {
    return 'PortalWork(kicker: $kicker, items: $items, footer: $footer)';
}


}

/// @nodoc
abstract mixin class _$PortalWorkCopyWith<$Res> implements $PortalWorkCopyWith<$Res> {
  factory _$PortalWorkCopyWith(_PortalWork value, $Res Function(_PortalWork) _then) = __$PortalWorkCopyWithImpl;
@override @useResult
$Res call({
 String kicker, List<WorkItem> items, String footer
});




}
/// @nodoc
class __$PortalWorkCopyWithImpl<$Res>
    implements _$PortalWorkCopyWith<$Res> {
  __$PortalWorkCopyWithImpl(this._self, this._then);

  final _PortalWork _self;
  final $Res Function(_PortalWork) _then;

/// Create a copy of PortalWork
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kicker = null,Object? items = null,Object? footer = null,}) {
  return _then(_PortalWork(
kicker: null == kicker ? _self.kicker : kicker // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<WorkItem>,footer: null == footer ? _self.footer : footer // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$UploadedFile {

 String get id; String get filename; String? get mime; int? get size;
/// Create a copy of UploadedFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UploadedFileCopyWith<UploadedFile> get copyWith => _$UploadedFileCopyWithImpl<UploadedFile>(this as UploadedFile, _$identity);

  /// Serializes this UploadedFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UploadedFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadedFile&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.filename, _this.filename) || other.filename == _this.filename)&&(identical(other.mime, _this.mime) || other.mime == _this.mime)&&(identical(other.size, _this.size) || other.size == _this.size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UploadedFile;
  return Object.hash(runtimeType,_this.id,_this.filename,_this.mime,_this.size);
}

@override
String toString() {
  final _this = this as UploadedFile;
  return 'UploadedFile(id: ${_this.id}, filename: ${_this.filename}, mime: ${_this.mime}, size: ${_this.size})';
}


}

/// @nodoc
abstract mixin class $UploadedFileCopyWith<$Res>  {
  factory $UploadedFileCopyWith(UploadedFile value, $Res Function(UploadedFile) _then) = _$UploadedFileCopyWithImpl;
@useResult
$Res call({
 String id, String filename, String? mime, int? size
});




}
/// @nodoc
class _$UploadedFileCopyWithImpl<$Res>
    implements $UploadedFileCopyWith<$Res> {
  _$UploadedFileCopyWithImpl(this._self, this._then);

  final UploadedFile _self;
  final $Res Function(UploadedFile) _then;

/// Create a copy of UploadedFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? filename = null,Object? mime = freezed,Object? size = freezed,}) {
  return _then(UploadedFile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,mime: freezed == mime ? _self.mime : mime // ignore: cast_nullable_to_non_nullable
as String?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [UploadedFile].
extension UploadedFilePatterns on UploadedFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UploadedFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UploadedFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UploadedFile value)  $default,){
final _that = this;
switch (_that) {
case _UploadedFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UploadedFile value)?  $default,){
final _that = this;
switch (_that) {
case _UploadedFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String filename,  String? mime,  int? size)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UploadedFile() when $default != null:
return $default(_that.id,_that.filename,_that.mime,_that.size);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String filename,  String? mime,  int? size)  $default,) {final _that = this;
switch (_that) {
case _UploadedFile():
return $default(_that.id,_that.filename,_that.mime,_that.size);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String filename,  String? mime,  int? size)?  $default,) {final _that = this;
switch (_that) {
case _UploadedFile() when $default != null:
return $default(_that.id,_that.filename,_that.mime,_that.size);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UploadedFile implements UploadedFile {
  const _UploadedFile({required this.id, required this.filename, this.mime, this.size});
  factory _UploadedFile.fromJson(Map<String, dynamic> json) => _$UploadedFileFromJson(json);

@override final  String id;
@override final  String filename;
@override final  String? mime;
@override final  int? size;

/// Create a copy of UploadedFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadedFileCopyWith<_UploadedFile> get copyWith => __$UploadedFileCopyWithImpl<_UploadedFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UploadedFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadedFile&&(identical(other.id, id) || other.id == id)&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.mime, mime) || other.mime == mime)&&(identical(other.size, size) || other.size == size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,filename,mime,size);
}

@override
String toString() {
    return 'UploadedFile(id: $id, filename: $filename, mime: $mime, size: $size)';
}


}

/// @nodoc
abstract mixin class _$UploadedFileCopyWith<$Res> implements $UploadedFileCopyWith<$Res> {
  factory _$UploadedFileCopyWith(_UploadedFile value, $Res Function(_UploadedFile) _then) = __$UploadedFileCopyWithImpl;
@override @useResult
$Res call({
 String id, String filename, String? mime, int? size
});




}
/// @nodoc
class __$UploadedFileCopyWithImpl<$Res>
    implements _$UploadedFileCopyWith<$Res> {
  __$UploadedFileCopyWithImpl(this._self, this._then);

  final _UploadedFile _self;
  final $Res Function(_UploadedFile) _then;

/// Create a copy of UploadedFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? filename = null,Object? mime = freezed,Object? size = freezed,}) {
  return _then(_UploadedFile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,mime: freezed == mime ? _self.mime : mime // ignore: cast_nullable_to_non_nullable
as String?,size: freezed == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
