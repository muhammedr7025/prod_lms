// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'portal_home.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PortalHome {

 HomeStudent get student; FeeCard get fee; PayInfo? get pay; HomeAttendance get attendance; PendingWork get pendingWork; UpcomingExam? get upcomingExam; LatestMarks? get latestMarks; TodayCard get today; ContactInfo get contact;
/// Create a copy of PortalHome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortalHomeCopyWith<PortalHome> get copyWith => _$PortalHomeCopyWithImpl<PortalHome>(this as PortalHome, _$identity);

  /// Serializes this PortalHome to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PortalHome;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortalHome&&(identical(other.student, _this.student) || other.student == _this.student)&&(identical(other.fee, _this.fee) || other.fee == _this.fee)&&(identical(other.pay, _this.pay) || other.pay == _this.pay)&&(identical(other.attendance, _this.attendance) || other.attendance == _this.attendance)&&(identical(other.pendingWork, _this.pendingWork) || other.pendingWork == _this.pendingWork)&&(identical(other.upcomingExam, _this.upcomingExam) || other.upcomingExam == _this.upcomingExam)&&(identical(other.latestMarks, _this.latestMarks) || other.latestMarks == _this.latestMarks)&&(identical(other.today, _this.today) || other.today == _this.today)&&(identical(other.contact, _this.contact) || other.contact == _this.contact));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PortalHome;
  return Object.hash(runtimeType,_this.student,_this.fee,_this.pay,_this.attendance,_this.pendingWork,_this.upcomingExam,_this.latestMarks,_this.today,_this.contact);
}

@override
String toString() {
  final _this = this as PortalHome;
  return 'PortalHome(student: ${_this.student}, fee: ${_this.fee}, pay: ${_this.pay}, attendance: ${_this.attendance}, pendingWork: ${_this.pendingWork}, upcomingExam: ${_this.upcomingExam}, latestMarks: ${_this.latestMarks}, today: ${_this.today}, contact: ${_this.contact})';
}


}

/// @nodoc
abstract mixin class $PortalHomeCopyWith<$Res>  {
  factory $PortalHomeCopyWith(PortalHome value, $Res Function(PortalHome) _then) = _$PortalHomeCopyWithImpl;
@useResult
$Res call({
 HomeStudent student, FeeCard fee, PayInfo? pay, HomeAttendance attendance, PendingWork pendingWork, UpcomingExam? upcomingExam, LatestMarks? latestMarks, TodayCard today, ContactInfo contact
});


$HomeStudentCopyWith<$Res> get student;$FeeCardCopyWith<$Res> get fee;$PayInfoCopyWith<$Res>? get pay;$HomeAttendanceCopyWith<$Res> get attendance;$PendingWorkCopyWith<$Res> get pendingWork;$UpcomingExamCopyWith<$Res>? get upcomingExam;$LatestMarksCopyWith<$Res>? get latestMarks;$TodayCardCopyWith<$Res> get today;$ContactInfoCopyWith<$Res> get contact;

}
/// @nodoc
class _$PortalHomeCopyWithImpl<$Res>
    implements $PortalHomeCopyWith<$Res> {
  _$PortalHomeCopyWithImpl(this._self, this._then);

  final PortalHome _self;
  final $Res Function(PortalHome) _then;

/// Create a copy of PortalHome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? student = null,Object? fee = null,Object? pay = freezed,Object? attendance = null,Object? pendingWork = null,Object? upcomingExam = freezed,Object? latestMarks = freezed,Object? today = null,Object? contact = null,}) {
  return _then(PortalHome(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as HomeStudent,fee: null == fee ? _self.fee : fee // ignore: cast_nullable_to_non_nullable
as FeeCard,pay: freezed == pay ? _self.pay : pay // ignore: cast_nullable_to_non_nullable
as PayInfo?,attendance: null == attendance ? _self.attendance : attendance // ignore: cast_nullable_to_non_nullable
as HomeAttendance,pendingWork: null == pendingWork ? _self.pendingWork : pendingWork // ignore: cast_nullable_to_non_nullable
as PendingWork,upcomingExam: freezed == upcomingExam ? _self.upcomingExam : upcomingExam // ignore: cast_nullable_to_non_nullable
as UpcomingExam?,latestMarks: freezed == latestMarks ? _self.latestMarks : latestMarks // ignore: cast_nullable_to_non_nullable
as LatestMarks?,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as TodayCard,contact: null == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as ContactInfo,
  ));
}
/// Create a copy of PortalHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeStudentCopyWith<$Res> get student {
  
  return $HomeStudentCopyWith<$Res>(_self.student, (value) {
    return _then(_self.copyWith(student: value));
  });
}/// Create a copy of PortalHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeeCardCopyWith<$Res> get fee {
  
  return $FeeCardCopyWith<$Res>(_self.fee, (value) {
    return _then(_self.copyWith(fee: value));
  });
}/// Create a copy of PortalHome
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
}/// Create a copy of PortalHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeAttendanceCopyWith<$Res> get attendance {
  
  return $HomeAttendanceCopyWith<$Res>(_self.attendance, (value) {
    return _then(_self.copyWith(attendance: value));
  });
}/// Create a copy of PortalHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PendingWorkCopyWith<$Res> get pendingWork {
  
  return $PendingWorkCopyWith<$Res>(_self.pendingWork, (value) {
    return _then(_self.copyWith(pendingWork: value));
  });
}/// Create a copy of PortalHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UpcomingExamCopyWith<$Res>? get upcomingExam {
    if (_self.upcomingExam == null) {
    return null;
  }

  return $UpcomingExamCopyWith<$Res>(_self.upcomingExam!, (value) {
    return _then(_self.copyWith(upcomingExam: value));
  });
}/// Create a copy of PortalHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LatestMarksCopyWith<$Res>? get latestMarks {
    if (_self.latestMarks == null) {
    return null;
  }

  return $LatestMarksCopyWith<$Res>(_self.latestMarks!, (value) {
    return _then(_self.copyWith(latestMarks: value));
  });
}/// Create a copy of PortalHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TodayCardCopyWith<$Res> get today {
  
  return $TodayCardCopyWith<$Res>(_self.today, (value) {
    return _then(_self.copyWith(today: value));
  });
}/// Create a copy of PortalHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ContactInfoCopyWith<$Res> get contact {
  
  return $ContactInfoCopyWith<$Res>(_self.contact, (value) {
    return _then(_self.copyWith(contact: value));
  });
}
}


/// Adds pattern-matching-related methods to [PortalHome].
extension PortalHomePatterns on PortalHome {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PortalHome value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PortalHome() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PortalHome value)  $default,){
final _that = this;
switch (_that) {
case _PortalHome():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PortalHome value)?  $default,){
final _that = this;
switch (_that) {
case _PortalHome() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HomeStudent student,  FeeCard fee,  PayInfo? pay,  HomeAttendance attendance,  PendingWork pendingWork,  UpcomingExam? upcomingExam,  LatestMarks? latestMarks,  TodayCard today,  ContactInfo contact)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PortalHome() when $default != null:
return $default(_that.student,_that.fee,_that.pay,_that.attendance,_that.pendingWork,_that.upcomingExam,_that.latestMarks,_that.today,_that.contact);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HomeStudent student,  FeeCard fee,  PayInfo? pay,  HomeAttendance attendance,  PendingWork pendingWork,  UpcomingExam? upcomingExam,  LatestMarks? latestMarks,  TodayCard today,  ContactInfo contact)  $default,) {final _that = this;
switch (_that) {
case _PortalHome():
return $default(_that.student,_that.fee,_that.pay,_that.attendance,_that.pendingWork,_that.upcomingExam,_that.latestMarks,_that.today,_that.contact);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HomeStudent student,  FeeCard fee,  PayInfo? pay,  HomeAttendance attendance,  PendingWork pendingWork,  UpcomingExam? upcomingExam,  LatestMarks? latestMarks,  TodayCard today,  ContactInfo contact)?  $default,) {final _that = this;
switch (_that) {
case _PortalHome() when $default != null:
return $default(_that.student,_that.fee,_that.pay,_that.attendance,_that.pendingWork,_that.upcomingExam,_that.latestMarks,_that.today,_that.contact);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PortalHome implements PortalHome {
  const _PortalHome({required this.student, required this.fee, this.pay, required this.attendance, required this.pendingWork, this.upcomingExam, this.latestMarks, required this.today, required this.contact});
  factory _PortalHome.fromJson(Map<String, dynamic> json) => _$PortalHomeFromJson(json);

@override final  HomeStudent student;
@override final  FeeCard fee;
@override final  PayInfo? pay;
@override final  HomeAttendance attendance;
@override final  PendingWork pendingWork;
@override final  UpcomingExam? upcomingExam;
@override final  LatestMarks? latestMarks;
@override final  TodayCard today;
@override final  ContactInfo contact;

/// Create a copy of PortalHome
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PortalHomeCopyWith<_PortalHome> get copyWith => __$PortalHomeCopyWithImpl<_PortalHome>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PortalHomeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PortalHome&&(identical(other.student, student) || other.student == student)&&(identical(other.fee, fee) || other.fee == fee)&&(identical(other.pay, pay) || other.pay == pay)&&(identical(other.attendance, attendance) || other.attendance == attendance)&&(identical(other.pendingWork, pendingWork) || other.pendingWork == pendingWork)&&(identical(other.upcomingExam, upcomingExam) || other.upcomingExam == upcomingExam)&&(identical(other.latestMarks, latestMarks) || other.latestMarks == latestMarks)&&(identical(other.today, today) || other.today == today)&&(identical(other.contact, contact) || other.contact == contact));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,student,fee,pay,attendance,pendingWork,upcomingExam,latestMarks,today,contact);
}

@override
String toString() {
    return 'PortalHome(student: $student, fee: $fee, pay: $pay, attendance: $attendance, pendingWork: $pendingWork, upcomingExam: $upcomingExam, latestMarks: $latestMarks, today: $today, contact: $contact)';
}


}

/// @nodoc
abstract mixin class _$PortalHomeCopyWith<$Res> implements $PortalHomeCopyWith<$Res> {
  factory _$PortalHomeCopyWith(_PortalHome value, $Res Function(_PortalHome) _then) = __$PortalHomeCopyWithImpl;
@override @useResult
$Res call({
 HomeStudent student, FeeCard fee, PayInfo? pay, HomeAttendance attendance, PendingWork pendingWork, UpcomingExam? upcomingExam, LatestMarks? latestMarks, TodayCard today, ContactInfo contact
});


@override $HomeStudentCopyWith<$Res> get student;@override $FeeCardCopyWith<$Res> get fee;@override $PayInfoCopyWith<$Res>? get pay;@override $HomeAttendanceCopyWith<$Res> get attendance;@override $PendingWorkCopyWith<$Res> get pendingWork;@override $UpcomingExamCopyWith<$Res>? get upcomingExam;@override $LatestMarksCopyWith<$Res>? get latestMarks;@override $TodayCardCopyWith<$Res> get today;@override $ContactInfoCopyWith<$Res> get contact;

}
/// @nodoc
class __$PortalHomeCopyWithImpl<$Res>
    implements _$PortalHomeCopyWith<$Res> {
  __$PortalHomeCopyWithImpl(this._self, this._then);

  final _PortalHome _self;
  final $Res Function(_PortalHome) _then;

/// Create a copy of PortalHome
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? student = null,Object? fee = null,Object? pay = freezed,Object? attendance = null,Object? pendingWork = null,Object? upcomingExam = freezed,Object? latestMarks = freezed,Object? today = null,Object? contact = null,}) {
  return _then(_PortalHome(
student: null == student ? _self.student : student // ignore: cast_nullable_to_non_nullable
as HomeStudent,fee: null == fee ? _self.fee : fee // ignore: cast_nullable_to_non_nullable
as FeeCard,pay: freezed == pay ? _self.pay : pay // ignore: cast_nullable_to_non_nullable
as PayInfo?,attendance: null == attendance ? _self.attendance : attendance // ignore: cast_nullable_to_non_nullable
as HomeAttendance,pendingWork: null == pendingWork ? _self.pendingWork : pendingWork // ignore: cast_nullable_to_non_nullable
as PendingWork,upcomingExam: freezed == upcomingExam ? _self.upcomingExam : upcomingExam // ignore: cast_nullable_to_non_nullable
as UpcomingExam?,latestMarks: freezed == latestMarks ? _self.latestMarks : latestMarks // ignore: cast_nullable_to_non_nullable
as LatestMarks?,today: null == today ? _self.today : today // ignore: cast_nullable_to_non_nullable
as TodayCard,contact: null == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as ContactInfo,
  ));
}

/// Create a copy of PortalHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeStudentCopyWith<$Res> get student {
  
  return $HomeStudentCopyWith<$Res>(_self.student, (value) {
    return _then(_self.copyWith(student: value));
  });
}/// Create a copy of PortalHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeeCardCopyWith<$Res> get fee {
  
  return $FeeCardCopyWith<$Res>(_self.fee, (value) {
    return _then(_self.copyWith(fee: value));
  });
}/// Create a copy of PortalHome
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
}/// Create a copy of PortalHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HomeAttendanceCopyWith<$Res> get attendance {
  
  return $HomeAttendanceCopyWith<$Res>(_self.attendance, (value) {
    return _then(_self.copyWith(attendance: value));
  });
}/// Create a copy of PortalHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PendingWorkCopyWith<$Res> get pendingWork {
  
  return $PendingWorkCopyWith<$Res>(_self.pendingWork, (value) {
    return _then(_self.copyWith(pendingWork: value));
  });
}/// Create a copy of PortalHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UpcomingExamCopyWith<$Res>? get upcomingExam {
    if (_self.upcomingExam == null) {
    return null;
  }

  return $UpcomingExamCopyWith<$Res>(_self.upcomingExam!, (value) {
    return _then(_self.copyWith(upcomingExam: value));
  });
}/// Create a copy of PortalHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LatestMarksCopyWith<$Res>? get latestMarks {
    if (_self.latestMarks == null) {
    return null;
  }

  return $LatestMarksCopyWith<$Res>(_self.latestMarks!, (value) {
    return _then(_self.copyWith(latestMarks: value));
  });
}/// Create a copy of PortalHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TodayCardCopyWith<$Res> get today {
  
  return $TodayCardCopyWith<$Res>(_self.today, (value) {
    return _then(_self.copyWith(today: value));
  });
}/// Create a copy of PortalHome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ContactInfoCopyWith<$Res> get contact {
  
  return $ContactInfoCopyWith<$Res>(_self.contact, (value) {
    return _then(_self.copyWith(contact: value));
  });
}
}


/// @nodoc
mixin _$HomeStudent {

 String get studentId; String get enrollmentId; String get name; String get firstName; String? get admissionNo; String get batchCode; String get courseName; String get kicker; String get batchLong;
/// Create a copy of HomeStudent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeStudentCopyWith<HomeStudent> get copyWith => _$HomeStudentCopyWithImpl<HomeStudent>(this as HomeStudent, _$identity);

  /// Serializes this HomeStudent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HomeStudent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeStudent&&(identical(other.studentId, _this.studentId) || other.studentId == _this.studentId)&&(identical(other.enrollmentId, _this.enrollmentId) || other.enrollmentId == _this.enrollmentId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.admissionNo, _this.admissionNo) || other.admissionNo == _this.admissionNo)&&(identical(other.batchCode, _this.batchCode) || other.batchCode == _this.batchCode)&&(identical(other.courseName, _this.courseName) || other.courseName == _this.courseName)&&(identical(other.kicker, _this.kicker) || other.kicker == _this.kicker)&&(identical(other.batchLong, _this.batchLong) || other.batchLong == _this.batchLong));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeStudent;
  return Object.hash(runtimeType,_this.studentId,_this.enrollmentId,_this.name,_this.firstName,_this.admissionNo,_this.batchCode,_this.courseName,_this.kicker,_this.batchLong);
}

@override
String toString() {
  final _this = this as HomeStudent;
  return 'HomeStudent(studentId: ${_this.studentId}, enrollmentId: ${_this.enrollmentId}, name: ${_this.name}, firstName: ${_this.firstName}, admissionNo: ${_this.admissionNo}, batchCode: ${_this.batchCode}, courseName: ${_this.courseName}, kicker: ${_this.kicker}, batchLong: ${_this.batchLong})';
}


}

/// @nodoc
abstract mixin class $HomeStudentCopyWith<$Res>  {
  factory $HomeStudentCopyWith(HomeStudent value, $Res Function(HomeStudent) _then) = _$HomeStudentCopyWithImpl;
@useResult
$Res call({
 String studentId, String enrollmentId, String name, String firstName, String? admissionNo, String batchCode, String courseName, String kicker, String batchLong
});




}
/// @nodoc
class _$HomeStudentCopyWithImpl<$Res>
    implements $HomeStudentCopyWith<$Res> {
  _$HomeStudentCopyWithImpl(this._self, this._then);

  final HomeStudent _self;
  final $Res Function(HomeStudent) _then;

/// Create a copy of HomeStudent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? studentId = null,Object? enrollmentId = null,Object? name = null,Object? firstName = null,Object? admissionNo = freezed,Object? batchCode = null,Object? courseName = null,Object? kicker = null,Object? batchLong = null,}) {
  return _then(HomeStudent(
studentId: null == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as String,enrollmentId: null == enrollmentId ? _self.enrollmentId : enrollmentId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,admissionNo: freezed == admissionNo ? _self.admissionNo : admissionNo // ignore: cast_nullable_to_non_nullable
as String?,batchCode: null == batchCode ? _self.batchCode : batchCode // ignore: cast_nullable_to_non_nullable
as String,courseName: null == courseName ? _self.courseName : courseName // ignore: cast_nullable_to_non_nullable
as String,kicker: null == kicker ? _self.kicker : kicker // ignore: cast_nullable_to_non_nullable
as String,batchLong: null == batchLong ? _self.batchLong : batchLong // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeStudent].
extension HomeStudentPatterns on HomeStudent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeStudent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeStudent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeStudent value)  $default,){
final _that = this;
switch (_that) {
case _HomeStudent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeStudent value)?  $default,){
final _that = this;
switch (_that) {
case _HomeStudent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String studentId,  String enrollmentId,  String name,  String firstName,  String? admissionNo,  String batchCode,  String courseName,  String kicker,  String batchLong)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeStudent() when $default != null:
return $default(_that.studentId,_that.enrollmentId,_that.name,_that.firstName,_that.admissionNo,_that.batchCode,_that.courseName,_that.kicker,_that.batchLong);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String studentId,  String enrollmentId,  String name,  String firstName,  String? admissionNo,  String batchCode,  String courseName,  String kicker,  String batchLong)  $default,) {final _that = this;
switch (_that) {
case _HomeStudent():
return $default(_that.studentId,_that.enrollmentId,_that.name,_that.firstName,_that.admissionNo,_that.batchCode,_that.courseName,_that.kicker,_that.batchLong);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String studentId,  String enrollmentId,  String name,  String firstName,  String? admissionNo,  String batchCode,  String courseName,  String kicker,  String batchLong)?  $default,) {final _that = this;
switch (_that) {
case _HomeStudent() when $default != null:
return $default(_that.studentId,_that.enrollmentId,_that.name,_that.firstName,_that.admissionNo,_that.batchCode,_that.courseName,_that.kicker,_that.batchLong);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeStudent implements HomeStudent {
  const _HomeStudent({required this.studentId, required this.enrollmentId, required this.name, required this.firstName, this.admissionNo, required this.batchCode, required this.courseName, required this.kicker, required this.batchLong});
  factory _HomeStudent.fromJson(Map<String, dynamic> json) => _$HomeStudentFromJson(json);

@override final  String studentId;
@override final  String enrollmentId;
@override final  String name;
@override final  String firstName;
@override final  String? admissionNo;
@override final  String batchCode;
@override final  String courseName;
@override final  String kicker;
@override final  String batchLong;

/// Create a copy of HomeStudent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeStudentCopyWith<_HomeStudent> get copyWith => __$HomeStudentCopyWithImpl<_HomeStudent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeStudentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeStudent&&(identical(other.studentId, studentId) || other.studentId == studentId)&&(identical(other.enrollmentId, enrollmentId) || other.enrollmentId == enrollmentId)&&(identical(other.name, name) || other.name == name)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.admissionNo, admissionNo) || other.admissionNo == admissionNo)&&(identical(other.batchCode, batchCode) || other.batchCode == batchCode)&&(identical(other.courseName, courseName) || other.courseName == courseName)&&(identical(other.kicker, kicker) || other.kicker == kicker)&&(identical(other.batchLong, batchLong) || other.batchLong == batchLong));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,studentId,enrollmentId,name,firstName,admissionNo,batchCode,courseName,kicker,batchLong);
}

@override
String toString() {
    return 'HomeStudent(studentId: $studentId, enrollmentId: $enrollmentId, name: $name, firstName: $firstName, admissionNo: $admissionNo, batchCode: $batchCode, courseName: $courseName, kicker: $kicker, batchLong: $batchLong)';
}


}

/// @nodoc
abstract mixin class _$HomeStudentCopyWith<$Res> implements $HomeStudentCopyWith<$Res> {
  factory _$HomeStudentCopyWith(_HomeStudent value, $Res Function(_HomeStudent) _then) = __$HomeStudentCopyWithImpl;
@override @useResult
$Res call({
 String studentId, String enrollmentId, String name, String firstName, String? admissionNo, String batchCode, String courseName, String kicker, String batchLong
});




}
/// @nodoc
class __$HomeStudentCopyWithImpl<$Res>
    implements _$HomeStudentCopyWith<$Res> {
  __$HomeStudentCopyWithImpl(this._self, this._then);

  final _HomeStudent _self;
  final $Res Function(_HomeStudent) _then;

/// Create a copy of HomeStudent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? studentId = null,Object? enrollmentId = null,Object? name = null,Object? firstName = null,Object? admissionNo = freezed,Object? batchCode = null,Object? courseName = null,Object? kicker = null,Object? batchLong = null,}) {
  return _then(_HomeStudent(
studentId: null == studentId ? _self.studentId : studentId // ignore: cast_nullable_to_non_nullable
as String,enrollmentId: null == enrollmentId ? _self.enrollmentId : enrollmentId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,admissionNo: freezed == admissionNo ? _self.admissionNo : admissionNo // ignore: cast_nullable_to_non_nullable
as String?,batchCode: null == batchCode ? _self.batchCode : batchCode // ignore: cast_nullable_to_non_nullable
as String,courseName: null == courseName ? _self.courseName : courseName // ignore: cast_nullable_to_non_nullable
as String,kicker: null == kicker ? _self.kicker : kicker // ignore: cast_nullable_to_non_nullable
as String,batchLong: null == batchLong ? _self.batchLong : batchLong // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$HomeAttendance {

 int get pct; int get attended; int get total; int get threshold; bool get low; String get line; String get note; String? get next;
/// Create a copy of HomeAttendance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeAttendanceCopyWith<HomeAttendance> get copyWith => _$HomeAttendanceCopyWithImpl<HomeAttendance>(this as HomeAttendance, _$identity);

  /// Serializes this HomeAttendance to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HomeAttendance;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeAttendance&&(identical(other.pct, _this.pct) || other.pct == _this.pct)&&(identical(other.attended, _this.attended) || other.attended == _this.attended)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.threshold, _this.threshold) || other.threshold == _this.threshold)&&(identical(other.low, _this.low) || other.low == _this.low)&&(identical(other.line, _this.line) || other.line == _this.line)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.next, _this.next) || other.next == _this.next));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HomeAttendance;
  return Object.hash(runtimeType,_this.pct,_this.attended,_this.total,_this.threshold,_this.low,_this.line,_this.note,_this.next);
}

@override
String toString() {
  final _this = this as HomeAttendance;
  return 'HomeAttendance(pct: ${_this.pct}, attended: ${_this.attended}, total: ${_this.total}, threshold: ${_this.threshold}, low: ${_this.low}, line: ${_this.line}, note: ${_this.note}, next: ${_this.next})';
}


}

/// @nodoc
abstract mixin class $HomeAttendanceCopyWith<$Res>  {
  factory $HomeAttendanceCopyWith(HomeAttendance value, $Res Function(HomeAttendance) _then) = _$HomeAttendanceCopyWithImpl;
@useResult
$Res call({
 int pct, int attended, int total, int threshold, bool low, String line, String note, String? next
});




}
/// @nodoc
class _$HomeAttendanceCopyWithImpl<$Res>
    implements $HomeAttendanceCopyWith<$Res> {
  _$HomeAttendanceCopyWithImpl(this._self, this._then);

  final HomeAttendance _self;
  final $Res Function(HomeAttendance) _then;

/// Create a copy of HomeAttendance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pct = null,Object? attended = null,Object? total = null,Object? threshold = null,Object? low = null,Object? line = null,Object? note = null,Object? next = freezed,}) {
  return _then(HomeAttendance(
pct: null == pct ? _self.pct : pct // ignore: cast_nullable_to_non_nullable
as int,attended: null == attended ? _self.attended : attended // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,threshold: null == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as int,low: null == low ? _self.low : low // ignore: cast_nullable_to_non_nullable
as bool,line: null == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,next: freezed == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeAttendance].
extension HomeAttendancePatterns on HomeAttendance {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeAttendance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeAttendance() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeAttendance value)  $default,){
final _that = this;
switch (_that) {
case _HomeAttendance():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeAttendance value)?  $default,){
final _that = this;
switch (_that) {
case _HomeAttendance() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int pct,  int attended,  int total,  int threshold,  bool low,  String line,  String note,  String? next)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeAttendance() when $default != null:
return $default(_that.pct,_that.attended,_that.total,_that.threshold,_that.low,_that.line,_that.note,_that.next);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int pct,  int attended,  int total,  int threshold,  bool low,  String line,  String note,  String? next)  $default,) {final _that = this;
switch (_that) {
case _HomeAttendance():
return $default(_that.pct,_that.attended,_that.total,_that.threshold,_that.low,_that.line,_that.note,_that.next);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int pct,  int attended,  int total,  int threshold,  bool low,  String line,  String note,  String? next)?  $default,) {final _that = this;
switch (_that) {
case _HomeAttendance() when $default != null:
return $default(_that.pct,_that.attended,_that.total,_that.threshold,_that.low,_that.line,_that.note,_that.next);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HomeAttendance implements HomeAttendance {
  const _HomeAttendance({required this.pct, required this.attended, required this.total, required this.threshold, required this.low, required this.line, required this.note, this.next});
  factory _HomeAttendance.fromJson(Map<String, dynamic> json) => _$HomeAttendanceFromJson(json);

@override final  int pct;
@override final  int attended;
@override final  int total;
@override final  int threshold;
@override final  bool low;
@override final  String line;
@override final  String note;
@override final  String? next;

/// Create a copy of HomeAttendance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeAttendanceCopyWith<_HomeAttendance> get copyWith => __$HomeAttendanceCopyWithImpl<_HomeAttendance>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HomeAttendanceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeAttendance&&(identical(other.pct, pct) || other.pct == pct)&&(identical(other.attended, attended) || other.attended == attended)&&(identical(other.total, total) || other.total == total)&&(identical(other.threshold, threshold) || other.threshold == threshold)&&(identical(other.low, low) || other.low == low)&&(identical(other.line, line) || other.line == line)&&(identical(other.note, note) || other.note == note)&&(identical(other.next, next) || other.next == next));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,pct,attended,total,threshold,low,line,note,next);
}

@override
String toString() {
    return 'HomeAttendance(pct: $pct, attended: $attended, total: $total, threshold: $threshold, low: $low, line: $line, note: $note, next: $next)';
}


}

/// @nodoc
abstract mixin class _$HomeAttendanceCopyWith<$Res> implements $HomeAttendanceCopyWith<$Res> {
  factory _$HomeAttendanceCopyWith(_HomeAttendance value, $Res Function(_HomeAttendance) _then) = __$HomeAttendanceCopyWithImpl;
@override @useResult
$Res call({
 int pct, int attended, int total, int threshold, bool low, String line, String note, String? next
});




}
/// @nodoc
class __$HomeAttendanceCopyWithImpl<$Res>
    implements _$HomeAttendanceCopyWith<$Res> {
  __$HomeAttendanceCopyWithImpl(this._self, this._then);

  final _HomeAttendance _self;
  final $Res Function(_HomeAttendance) _then;

/// Create a copy of HomeAttendance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pct = null,Object? attended = null,Object? total = null,Object? threshold = null,Object? low = null,Object? line = null,Object? note = null,Object? next = freezed,}) {
  return _then(_HomeAttendance(
pct: null == pct ? _self.pct : pct // ignore: cast_nullable_to_non_nullable
as int,attended: null == attended ? _self.attended : attended // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,threshold: null == threshold ? _self.threshold : threshold // ignore: cast_nullable_to_non_nullable
as int,low: null == low ? _self.low : low // ignore: cast_nullable_to_non_nullable
as bool,line: null == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,next: freezed == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PendingWork {

 int get count; String get note;
/// Create a copy of PendingWork
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingWorkCopyWith<PendingWork> get copyWith => _$PendingWorkCopyWithImpl<PendingWork>(this as PendingWork, _$identity);

  /// Serializes this PendingWork to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PendingWork;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingWork&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PendingWork;
  return Object.hash(runtimeType,_this.count,_this.note);
}

@override
String toString() {
  final _this = this as PendingWork;
  return 'PendingWork(count: ${_this.count}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $PendingWorkCopyWith<$Res>  {
  factory $PendingWorkCopyWith(PendingWork value, $Res Function(PendingWork) _then) = _$PendingWorkCopyWithImpl;
@useResult
$Res call({
 int count, String note
});




}
/// @nodoc
class _$PendingWorkCopyWithImpl<$Res>
    implements $PendingWorkCopyWith<$Res> {
  _$PendingWorkCopyWithImpl(this._self, this._then);

  final PendingWork _self;
  final $Res Function(PendingWork) _then;

/// Create a copy of PendingWork
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? note = null,}) {
  return _then(PendingWork(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PendingWork].
extension PendingWorkPatterns on PendingWork {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PendingWork value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PendingWork() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PendingWork value)  $default,){
final _that = this;
switch (_that) {
case _PendingWork():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PendingWork value)?  $default,){
final _that = this;
switch (_that) {
case _PendingWork() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  String note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PendingWork() when $default != null:
return $default(_that.count,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  String note)  $default,) {final _that = this;
switch (_that) {
case _PendingWork():
return $default(_that.count,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  String note)?  $default,) {final _that = this;
switch (_that) {
case _PendingWork() when $default != null:
return $default(_that.count,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PendingWork implements PendingWork {
  const _PendingWork({required this.count, required this.note});
  factory _PendingWork.fromJson(Map<String, dynamic> json) => _$PendingWorkFromJson(json);

@override final  int count;
@override final  String note;

/// Create a copy of PendingWork
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingWorkCopyWith<_PendingWork> get copyWith => __$PendingWorkCopyWithImpl<_PendingWork>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PendingWorkToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingWork&&(identical(other.count, count) || other.count == count)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,count,note);
}

@override
String toString() {
    return 'PendingWork(count: $count, note: $note)';
}


}

/// @nodoc
abstract mixin class _$PendingWorkCopyWith<$Res> implements $PendingWorkCopyWith<$Res> {
  factory _$PendingWorkCopyWith(_PendingWork value, $Res Function(_PendingWork) _then) = __$PendingWorkCopyWithImpl;
@override @useResult
$Res call({
 int count, String note
});




}
/// @nodoc
class __$PendingWorkCopyWithImpl<$Res>
    implements _$PendingWorkCopyWith<$Res> {
  __$PendingWorkCopyWithImpl(this._self, this._then);

  final _PendingWork _self;
  final $Res Function(_PendingWork) _then;

/// Create a copy of PendingWork
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? note = null,}) {
  return _then(_PendingWork(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$UpcomingExam {

 String get date; String get day; String get label;
/// Create a copy of UpcomingExam
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpcomingExamCopyWith<UpcomingExam> get copyWith => _$UpcomingExamCopyWithImpl<UpcomingExam>(this as UpcomingExam, _$identity);

  /// Serializes this UpcomingExam to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UpcomingExam;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpcomingExam&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.day, _this.day) || other.day == _this.day)&&(identical(other.label, _this.label) || other.label == _this.label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UpcomingExam;
  return Object.hash(runtimeType,_this.date,_this.day,_this.label);
}

@override
String toString() {
  final _this = this as UpcomingExam;
  return 'UpcomingExam(date: ${_this.date}, day: ${_this.day}, label: ${_this.label})';
}


}

/// @nodoc
abstract mixin class $UpcomingExamCopyWith<$Res>  {
  factory $UpcomingExamCopyWith(UpcomingExam value, $Res Function(UpcomingExam) _then) = _$UpcomingExamCopyWithImpl;
@useResult
$Res call({
 String date, String day, String label
});




}
/// @nodoc
class _$UpcomingExamCopyWithImpl<$Res>
    implements $UpcomingExamCopyWith<$Res> {
  _$UpcomingExamCopyWithImpl(this._self, this._then);

  final UpcomingExam _self;
  final $Res Function(UpcomingExam) _then;

/// Create a copy of UpcomingExam
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? day = null,Object? label = null,}) {
  return _then(UpcomingExam(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UpcomingExam].
extension UpcomingExamPatterns on UpcomingExam {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpcomingExam value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpcomingExam() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpcomingExam value)  $default,){
final _that = this;
switch (_that) {
case _UpcomingExam():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpcomingExam value)?  $default,){
final _that = this;
switch (_that) {
case _UpcomingExam() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  String day,  String label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpcomingExam() when $default != null:
return $default(_that.date,_that.day,_that.label);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  String day,  String label)  $default,) {final _that = this;
switch (_that) {
case _UpcomingExam():
return $default(_that.date,_that.day,_that.label);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  String day,  String label)?  $default,) {final _that = this;
switch (_that) {
case _UpcomingExam() when $default != null:
return $default(_that.date,_that.day,_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpcomingExam implements UpcomingExam {
  const _UpcomingExam({required this.date, required this.day, required this.label});
  factory _UpcomingExam.fromJson(Map<String, dynamic> json) => _$UpcomingExamFromJson(json);

@override final  String date;
@override final  String day;
@override final  String label;

/// Create a copy of UpcomingExam
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpcomingExamCopyWith<_UpcomingExam> get copyWith => __$UpcomingExamCopyWithImpl<_UpcomingExam>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpcomingExamToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpcomingExam&&(identical(other.date, date) || other.date == date)&&(identical(other.day, day) || other.day == day)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,day,label);
}

@override
String toString() {
    return 'UpcomingExam(date: $date, day: $day, label: $label)';
}


}

/// @nodoc
abstract mixin class _$UpcomingExamCopyWith<$Res> implements $UpcomingExamCopyWith<$Res> {
  factory _$UpcomingExamCopyWith(_UpcomingExam value, $Res Function(_UpcomingExam) _then) = __$UpcomingExamCopyWithImpl;
@override @useResult
$Res call({
 String date, String day, String label
});




}
/// @nodoc
class __$UpcomingExamCopyWithImpl<$Res>
    implements _$UpcomingExamCopyWith<$Res> {
  __$UpcomingExamCopyWithImpl(this._self, this._then);

  final _UpcomingExam _self;
  final $Res Function(_UpcomingExam) _then;

/// Create a copy of UpcomingExam
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? day = null,Object? label = null,}) {
  return _then(_UpcomingExam(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$LatestMarks {

 String get score; String get label;
/// Create a copy of LatestMarks
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LatestMarksCopyWith<LatestMarks> get copyWith => _$LatestMarksCopyWithImpl<LatestMarks>(this as LatestMarks, _$identity);

  /// Serializes this LatestMarks to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LatestMarks;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LatestMarks&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.label, _this.label) || other.label == _this.label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LatestMarks;
  return Object.hash(runtimeType,_this.score,_this.label);
}

@override
String toString() {
  final _this = this as LatestMarks;
  return 'LatestMarks(score: ${_this.score}, label: ${_this.label})';
}


}

/// @nodoc
abstract mixin class $LatestMarksCopyWith<$Res>  {
  factory $LatestMarksCopyWith(LatestMarks value, $Res Function(LatestMarks) _then) = _$LatestMarksCopyWithImpl;
@useResult
$Res call({
 String score, String label
});




}
/// @nodoc
class _$LatestMarksCopyWithImpl<$Res>
    implements $LatestMarksCopyWith<$Res> {
  _$LatestMarksCopyWithImpl(this._self, this._then);

  final LatestMarks _self;
  final $Res Function(LatestMarks) _then;

/// Create a copy of LatestMarks
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? score = null,Object? label = null,}) {
  return _then(LatestMarks(
score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LatestMarks].
extension LatestMarksPatterns on LatestMarks {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LatestMarks value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LatestMarks() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LatestMarks value)  $default,){
final _that = this;
switch (_that) {
case _LatestMarks():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LatestMarks value)?  $default,){
final _that = this;
switch (_that) {
case _LatestMarks() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String score,  String label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LatestMarks() when $default != null:
return $default(_that.score,_that.label);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String score,  String label)  $default,) {final _that = this;
switch (_that) {
case _LatestMarks():
return $default(_that.score,_that.label);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String score,  String label)?  $default,) {final _that = this;
switch (_that) {
case _LatestMarks() when $default != null:
return $default(_that.score,_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LatestMarks implements LatestMarks {
  const _LatestMarks({required this.score, required this.label});
  factory _LatestMarks.fromJson(Map<String, dynamic> json) => _$LatestMarksFromJson(json);

@override final  String score;
@override final  String label;

/// Create a copy of LatestMarks
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LatestMarksCopyWith<_LatestMarks> get copyWith => __$LatestMarksCopyWithImpl<_LatestMarks>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LatestMarksToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LatestMarks&&(identical(other.score, score) || other.score == score)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,score,label);
}

@override
String toString() {
    return 'LatestMarks(score: $score, label: $label)';
}


}

/// @nodoc
abstract mixin class _$LatestMarksCopyWith<$Res> implements $LatestMarksCopyWith<$Res> {
  factory _$LatestMarksCopyWith(_LatestMarks value, $Res Function(_LatestMarks) _then) = __$LatestMarksCopyWithImpl;
@override @useResult
$Res call({
 String score, String label
});




}
/// @nodoc
class __$LatestMarksCopyWithImpl<$Res>
    implements _$LatestMarksCopyWith<$Res> {
  __$LatestMarksCopyWithImpl(this._self, this._then);

  final _LatestMarks _self;
  final $Res Function(_LatestMarks) _then;

/// Create a copy of LatestMarks
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? score = null,Object? label = null,}) {
  return _then(_LatestMarks(
score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TodayCard {

 String get title; String get sub;@JsonKey(unknownEnumValue: TodayTone.none) TodayTone get tone;
/// Create a copy of TodayCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TodayCardCopyWith<TodayCard> get copyWith => _$TodayCardCopyWithImpl<TodayCard>(this as TodayCard, _$identity);

  /// Serializes this TodayCard to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TodayCard;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TodayCard&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.sub, _this.sub) || other.sub == _this.sub)&&(identical(other.tone, _this.tone) || other.tone == _this.tone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TodayCard;
  return Object.hash(runtimeType,_this.title,_this.sub,_this.tone);
}

@override
String toString() {
  final _this = this as TodayCard;
  return 'TodayCard(title: ${_this.title}, sub: ${_this.sub}, tone: ${_this.tone})';
}


}

/// @nodoc
abstract mixin class $TodayCardCopyWith<$Res>  {
  factory $TodayCardCopyWith(TodayCard value, $Res Function(TodayCard) _then) = _$TodayCardCopyWithImpl;
@useResult
$Res call({
 String title, String sub,@JsonKey(unknownEnumValue: TodayTone.none) TodayTone tone
});




}
/// @nodoc
class _$TodayCardCopyWithImpl<$Res>
    implements $TodayCardCopyWith<$Res> {
  _$TodayCardCopyWithImpl(this._self, this._then);

  final TodayCard _self;
  final $Res Function(TodayCard) _then;

/// Create a copy of TodayCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? sub = null,Object? tone = null,}) {
  return _then(TodayCard(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,sub: null == sub ? _self.sub : sub // ignore: cast_nullable_to_non_nullable
as String,tone: null == tone ? _self.tone : tone // ignore: cast_nullable_to_non_nullable
as TodayTone,
  ));
}

}


/// Adds pattern-matching-related methods to [TodayCard].
extension TodayCardPatterns on TodayCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TodayCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TodayCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TodayCard value)  $default,){
final _that = this;
switch (_that) {
case _TodayCard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TodayCard value)?  $default,){
final _that = this;
switch (_that) {
case _TodayCard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String sub, @JsonKey(unknownEnumValue: TodayTone.none)  TodayTone tone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TodayCard() when $default != null:
return $default(_that.title,_that.sub,_that.tone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String sub, @JsonKey(unknownEnumValue: TodayTone.none)  TodayTone tone)  $default,) {final _that = this;
switch (_that) {
case _TodayCard():
return $default(_that.title,_that.sub,_that.tone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String sub, @JsonKey(unknownEnumValue: TodayTone.none)  TodayTone tone)?  $default,) {final _that = this;
switch (_that) {
case _TodayCard() when $default != null:
return $default(_that.title,_that.sub,_that.tone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TodayCard implements TodayCard {
  const _TodayCard({required this.title, required this.sub, @JsonKey(unknownEnumValue: TodayTone.none) required this.tone});
  factory _TodayCard.fromJson(Map<String, dynamic> json) => _$TodayCardFromJson(json);

@override final  String title;
@override final  String sub;
@override@JsonKey(unknownEnumValue: TodayTone.none) final  TodayTone tone;

/// Create a copy of TodayCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TodayCardCopyWith<_TodayCard> get copyWith => __$TodayCardCopyWithImpl<_TodayCard>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TodayCardToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TodayCard&&(identical(other.title, title) || other.title == title)&&(identical(other.sub, sub) || other.sub == sub)&&(identical(other.tone, tone) || other.tone == tone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,sub,tone);
}

@override
String toString() {
    return 'TodayCard(title: $title, sub: $sub, tone: $tone)';
}


}

/// @nodoc
abstract mixin class _$TodayCardCopyWith<$Res> implements $TodayCardCopyWith<$Res> {
  factory _$TodayCardCopyWith(_TodayCard value, $Res Function(_TodayCard) _then) = __$TodayCardCopyWithImpl;
@override @useResult
$Res call({
 String title, String sub,@JsonKey(unknownEnumValue: TodayTone.none) TodayTone tone
});




}
/// @nodoc
class __$TodayCardCopyWithImpl<$Res>
    implements _$TodayCardCopyWith<$Res> {
  __$TodayCardCopyWithImpl(this._self, this._then);

  final _TodayCard _self;
  final $Res Function(_TodayCard) _then;

/// Create a copy of TodayCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? sub = null,Object? tone = null,}) {
  return _then(_TodayCard(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,sub: null == sub ? _self.sub : sub // ignore: cast_nullable_to_non_nullable
as String,tone: null == tone ? _self.tone : tone // ignore: cast_nullable_to_non_nullable
as TodayTone,
  ));
}


}


/// @nodoc
mixin _$ContactInfo {

 List<String> get teacherNames; String get staffHours;
/// Create a copy of ContactInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactInfoCopyWith<ContactInfo> get copyWith => _$ContactInfoCopyWithImpl<ContactInfo>(this as ContactInfo, _$identity);

  /// Serializes this ContactInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ContactInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactInfo&&const DeepCollectionEquality().equals(other.teacherNames, _this.teacherNames)&&(identical(other.staffHours, _this.staffHours) || other.staffHours == _this.staffHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ContactInfo;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.teacherNames),_this.staffHours);
}

@override
String toString() {
  final _this = this as ContactInfo;
  return 'ContactInfo(teacherNames: ${_this.teacherNames}, staffHours: ${_this.staffHours})';
}


}

/// @nodoc
abstract mixin class $ContactInfoCopyWith<$Res>  {
  factory $ContactInfoCopyWith(ContactInfo value, $Res Function(ContactInfo) _then) = _$ContactInfoCopyWithImpl;
@useResult
$Res call({
 List<String> teacherNames, String staffHours
});




}
/// @nodoc
class _$ContactInfoCopyWithImpl<$Res>
    implements $ContactInfoCopyWith<$Res> {
  _$ContactInfoCopyWithImpl(this._self, this._then);

  final ContactInfo _self;
  final $Res Function(ContactInfo) _then;

/// Create a copy of ContactInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? teacherNames = null,Object? staffHours = null,}) {
  return _then(ContactInfo(
teacherNames: null == teacherNames ? _self.teacherNames : teacherNames // ignore: cast_nullable_to_non_nullable
as List<String>,staffHours: null == staffHours ? _self.staffHours : staffHours // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactInfo].
extension ContactInfoPatterns on ContactInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactInfo value)  $default,){
final _that = this;
switch (_that) {
case _ContactInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ContactInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> teacherNames,  String staffHours)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactInfo() when $default != null:
return $default(_that.teacherNames,_that.staffHours);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> teacherNames,  String staffHours)  $default,) {final _that = this;
switch (_that) {
case _ContactInfo():
return $default(_that.teacherNames,_that.staffHours);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> teacherNames,  String staffHours)?  $default,) {final _that = this;
switch (_that) {
case _ContactInfo() when $default != null:
return $default(_that.teacherNames,_that.staffHours);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContactInfo implements ContactInfo {
  const _ContactInfo({ List<String> teacherNames = const <String>[], required this.staffHours}): _teacherNames = teacherNames;
  factory _ContactInfo.fromJson(Map<String, dynamic> json) => _$ContactInfoFromJson(json);

 final  List<String> _teacherNames;
@override@JsonKey() List<String> get teacherNames {
  if (_teacherNames is EqualUnmodifiableListView) return _teacherNames;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_teacherNames);
}

@override final  String staffHours;

/// Create a copy of ContactInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactInfoCopyWith<_ContactInfo> get copyWith => __$ContactInfoCopyWithImpl<_ContactInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContactInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactInfo&&const DeepCollectionEquality().equals(other.teacherNames, _teacherNames)&&(identical(other.staffHours, staffHours) || other.staffHours == staffHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_teacherNames),staffHours);
}

@override
String toString() {
    return 'ContactInfo(teacherNames: $teacherNames, staffHours: $staffHours)';
}


}

/// @nodoc
abstract mixin class _$ContactInfoCopyWith<$Res> implements $ContactInfoCopyWith<$Res> {
  factory _$ContactInfoCopyWith(_ContactInfo value, $Res Function(_ContactInfo) _then) = __$ContactInfoCopyWithImpl;
@override @useResult
$Res call({
 List<String> teacherNames, String staffHours
});




}
/// @nodoc
class __$ContactInfoCopyWithImpl<$Res>
    implements _$ContactInfoCopyWith<$Res> {
  __$ContactInfoCopyWithImpl(this._self, this._then);

  final _ContactInfo _self;
  final $Res Function(_ContactInfo) _then;

/// Create a copy of ContactInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? teacherNames = null,Object? staffHours = null,}) {
  return _then(_ContactInfo(
teacherNames: null == teacherNames ? _self._teacherNames : teacherNames // ignore: cast_nullable_to_non_nullable
as List<String>,staffHours: null == staffHours ? _self.staffHours : staffHours // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CheckInResult {

 String get sessionLabel; String get status; bool get alreadyMarked;
/// Create a copy of CheckInResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckInResultCopyWith<CheckInResult> get copyWith => _$CheckInResultCopyWithImpl<CheckInResult>(this as CheckInResult, _$identity);

  /// Serializes this CheckInResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CheckInResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckInResult&&(identical(other.sessionLabel, _this.sessionLabel) || other.sessionLabel == _this.sessionLabel)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.alreadyMarked, _this.alreadyMarked) || other.alreadyMarked == _this.alreadyMarked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CheckInResult;
  return Object.hash(runtimeType,_this.sessionLabel,_this.status,_this.alreadyMarked);
}

@override
String toString() {
  final _this = this as CheckInResult;
  return 'CheckInResult(sessionLabel: ${_this.sessionLabel}, status: ${_this.status}, alreadyMarked: ${_this.alreadyMarked})';
}


}

/// @nodoc
abstract mixin class $CheckInResultCopyWith<$Res>  {
  factory $CheckInResultCopyWith(CheckInResult value, $Res Function(CheckInResult) _then) = _$CheckInResultCopyWithImpl;
@useResult
$Res call({
 String sessionLabel, String status, bool alreadyMarked
});




}
/// @nodoc
class _$CheckInResultCopyWithImpl<$Res>
    implements $CheckInResultCopyWith<$Res> {
  _$CheckInResultCopyWithImpl(this._self, this._then);

  final CheckInResult _self;
  final $Res Function(CheckInResult) _then;

/// Create a copy of CheckInResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionLabel = null,Object? status = null,Object? alreadyMarked = null,}) {
  return _then(CheckInResult(
sessionLabel: null == sessionLabel ? _self.sessionLabel : sessionLabel // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,alreadyMarked: null == alreadyMarked ? _self.alreadyMarked : alreadyMarked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CheckInResult].
extension CheckInResultPatterns on CheckInResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckInResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckInResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckInResult value)  $default,){
final _that = this;
switch (_that) {
case _CheckInResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckInResult value)?  $default,){
final _that = this;
switch (_that) {
case _CheckInResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionLabel,  String status,  bool alreadyMarked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckInResult() when $default != null:
return $default(_that.sessionLabel,_that.status,_that.alreadyMarked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionLabel,  String status,  bool alreadyMarked)  $default,) {final _that = this;
switch (_that) {
case _CheckInResult():
return $default(_that.sessionLabel,_that.status,_that.alreadyMarked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionLabel,  String status,  bool alreadyMarked)?  $default,) {final _that = this;
switch (_that) {
case _CheckInResult() when $default != null:
return $default(_that.sessionLabel,_that.status,_that.alreadyMarked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CheckInResult extends CheckInResult {
  const _CheckInResult({required this.sessionLabel, required this.status, required this.alreadyMarked}): super._();
  factory _CheckInResult.fromJson(Map<String, dynamic> json) => _$CheckInResultFromJson(json);

@override final  String sessionLabel;
@override final  String status;
@override final  bool alreadyMarked;

/// Create a copy of CheckInResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckInResultCopyWith<_CheckInResult> get copyWith => __$CheckInResultCopyWithImpl<_CheckInResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CheckInResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckInResult&&(identical(other.sessionLabel, sessionLabel) || other.sessionLabel == sessionLabel)&&(identical(other.status, status) || other.status == status)&&(identical(other.alreadyMarked, alreadyMarked) || other.alreadyMarked == alreadyMarked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sessionLabel,status,alreadyMarked);
}

@override
String toString() {
    return 'CheckInResult(sessionLabel: $sessionLabel, status: $status, alreadyMarked: $alreadyMarked)';
}


}

/// @nodoc
abstract mixin class _$CheckInResultCopyWith<$Res> implements $CheckInResultCopyWith<$Res> {
  factory _$CheckInResultCopyWith(_CheckInResult value, $Res Function(_CheckInResult) _then) = __$CheckInResultCopyWithImpl;
@override @useResult
$Res call({
 String sessionLabel, String status, bool alreadyMarked
});




}
/// @nodoc
class __$CheckInResultCopyWithImpl<$Res>
    implements _$CheckInResultCopyWith<$Res> {
  __$CheckInResultCopyWithImpl(this._self, this._then);

  final _CheckInResult _self;
  final $Res Function(_CheckInResult) _then;

/// Create a copy of CheckInResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionLabel = null,Object? status = null,Object? alreadyMarked = null,}) {
  return _then(_CheckInResult(
sessionLabel: null == sessionLabel ? _self.sessionLabel : sessionLabel // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,alreadyMarked: null == alreadyMarked ? _self.alreadyMarked : alreadyMarked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$PortalRequestAck {

 String get id; String get note; String? get slotLabel;
/// Create a copy of PortalRequestAck
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortalRequestAckCopyWith<PortalRequestAck> get copyWith => _$PortalRequestAckCopyWithImpl<PortalRequestAck>(this as PortalRequestAck, _$identity);

  /// Serializes this PortalRequestAck to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PortalRequestAck;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortalRequestAck&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.slotLabel, _this.slotLabel) || other.slotLabel == _this.slotLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PortalRequestAck;
  return Object.hash(runtimeType,_this.id,_this.note,_this.slotLabel);
}

@override
String toString() {
  final _this = this as PortalRequestAck;
  return 'PortalRequestAck(id: ${_this.id}, note: ${_this.note}, slotLabel: ${_this.slotLabel})';
}


}

/// @nodoc
abstract mixin class $PortalRequestAckCopyWith<$Res>  {
  factory $PortalRequestAckCopyWith(PortalRequestAck value, $Res Function(PortalRequestAck) _then) = _$PortalRequestAckCopyWithImpl;
@useResult
$Res call({
 String id, String note, String? slotLabel
});




}
/// @nodoc
class _$PortalRequestAckCopyWithImpl<$Res>
    implements $PortalRequestAckCopyWith<$Res> {
  _$PortalRequestAckCopyWithImpl(this._self, this._then);

  final PortalRequestAck _self;
  final $Res Function(PortalRequestAck) _then;

/// Create a copy of PortalRequestAck
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? note = null,Object? slotLabel = freezed,}) {
  return _then(PortalRequestAck(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,slotLabel: freezed == slotLabel ? _self.slotLabel : slotLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PortalRequestAck].
extension PortalRequestAckPatterns on PortalRequestAck {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PortalRequestAck value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PortalRequestAck() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PortalRequestAck value)  $default,){
final _that = this;
switch (_that) {
case _PortalRequestAck():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PortalRequestAck value)?  $default,){
final _that = this;
switch (_that) {
case _PortalRequestAck() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String note,  String? slotLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PortalRequestAck() when $default != null:
return $default(_that.id,_that.note,_that.slotLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String note,  String? slotLabel)  $default,) {final _that = this;
switch (_that) {
case _PortalRequestAck():
return $default(_that.id,_that.note,_that.slotLabel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String note,  String? slotLabel)?  $default,) {final _that = this;
switch (_that) {
case _PortalRequestAck() when $default != null:
return $default(_that.id,_that.note,_that.slotLabel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PortalRequestAck implements PortalRequestAck {
  const _PortalRequestAck({required this.id, required this.note, this.slotLabel});
  factory _PortalRequestAck.fromJson(Map<String, dynamic> json) => _$PortalRequestAckFromJson(json);

@override final  String id;
@override final  String note;
@override final  String? slotLabel;

/// Create a copy of PortalRequestAck
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PortalRequestAckCopyWith<_PortalRequestAck> get copyWith => __$PortalRequestAckCopyWithImpl<_PortalRequestAck>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PortalRequestAckToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PortalRequestAck&&(identical(other.id, id) || other.id == id)&&(identical(other.note, note) || other.note == note)&&(identical(other.slotLabel, slotLabel) || other.slotLabel == slotLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,note,slotLabel);
}

@override
String toString() {
    return 'PortalRequestAck(id: $id, note: $note, slotLabel: $slotLabel)';
}


}

/// @nodoc
abstract mixin class _$PortalRequestAckCopyWith<$Res> implements $PortalRequestAckCopyWith<$Res> {
  factory _$PortalRequestAckCopyWith(_PortalRequestAck value, $Res Function(_PortalRequestAck) _then) = __$PortalRequestAckCopyWithImpl;
@override @useResult
$Res call({
 String id, String note, String? slotLabel
});




}
/// @nodoc
class __$PortalRequestAckCopyWithImpl<$Res>
    implements _$PortalRequestAckCopyWith<$Res> {
  __$PortalRequestAckCopyWithImpl(this._self, this._then);

  final _PortalRequestAck _self;
  final $Res Function(_PortalRequestAck) _then;

/// Create a copy of PortalRequestAck
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? note = null,Object? slotLabel = freezed,}) {
  return _then(_PortalRequestAck(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,slotLabel: freezed == slotLabel ? _self.slotLabel : slotLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
