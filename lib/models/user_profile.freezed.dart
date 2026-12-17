// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserProfile {

@JsonKey(includeFromJson: false, includeToJson: false) String get uid; String get displayName;@TimestampConverterRequired() DateTime get injuryStartDate; String get timezone; String get amCheckinTime; String get pmCheckinTime; bool get notificationsEnabled;@TimestampConverterRequired() DateTime get createdAt;
/// Create a copy of UserProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserProfileCopyWith<UserProfile> get copyWith => _$UserProfileCopyWithImpl<UserProfile>(this as UserProfile, _$identity);

  /// Serializes this UserProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserProfile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserProfile&&(identical(other.uid, _this.uid) || other.uid == _this.uid)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&(identical(other.injuryStartDate, _this.injuryStartDate) || other.injuryStartDate == _this.injuryStartDate)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone)&&(identical(other.amCheckinTime, _this.amCheckinTime) || other.amCheckinTime == _this.amCheckinTime)&&(identical(other.pmCheckinTime, _this.pmCheckinTime) || other.pmCheckinTime == _this.pmCheckinTime)&&(identical(other.notificationsEnabled, _this.notificationsEnabled) || other.notificationsEnabled == _this.notificationsEnabled)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserProfile;
  return Object.hash(runtimeType,_this.uid,_this.displayName,_this.injuryStartDate,_this.timezone,_this.amCheckinTime,_this.pmCheckinTime,_this.notificationsEnabled,_this.createdAt);
}

@override
String toString() {
  final _this = this as UserProfile;
  return 'UserProfile(uid: ${_this.uid}, displayName: ${_this.displayName}, injuryStartDate: ${_this.injuryStartDate}, timezone: ${_this.timezone}, amCheckinTime: ${_this.amCheckinTime}, pmCheckinTime: ${_this.pmCheckinTime}, notificationsEnabled: ${_this.notificationsEnabled}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $UserProfileCopyWith<$Res>  {
  factory $UserProfileCopyWith(UserProfile value, $Res Function(UserProfile) _then) = _$UserProfileCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeFromJson: false, includeToJson: false) String uid, String displayName,@TimestampConverterRequired() DateTime injuryStartDate, String timezone, String amCheckinTime, String pmCheckinTime, bool notificationsEnabled,@TimestampConverterRequired() DateTime createdAt
});




}
/// @nodoc
class _$UserProfileCopyWithImpl<$Res>
    implements $UserProfileCopyWith<$Res> {
  _$UserProfileCopyWithImpl(this._self, this._then);

  final UserProfile _self;
  final $Res Function(UserProfile) _then;

/// Create a copy of UserProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uid = null,Object? displayName = null,Object? injuryStartDate = null,Object? timezone = null,Object? amCheckinTime = null,Object? pmCheckinTime = null,Object? notificationsEnabled = null,Object? createdAt = null,}) {
  return _then(UserProfile(
uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,injuryStartDate: null == injuryStartDate ? _self.injuryStartDate : injuryStartDate // ignore: cast_nullable_to_non_nullable
as DateTime,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,amCheckinTime: null == amCheckinTime ? _self.amCheckinTime : amCheckinTime // ignore: cast_nullable_to_non_nullable
as String,pmCheckinTime: null == pmCheckinTime ? _self.pmCheckinTime : pmCheckinTime // ignore: cast_nullable_to_non_nullable
as String,notificationsEnabled: null == notificationsEnabled ? _self.notificationsEnabled : notificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [UserProfile].
extension UserProfilePatterns on UserProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserProfile value)  $default,){
final _that = this;
switch (_that) {
case _UserProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserProfile value)?  $default,){
final _that = this;
switch (_that) {
case _UserProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeFromJson: false, includeToJson: false)  String uid,  String displayName, @TimestampConverterRequired()  DateTime injuryStartDate,  String timezone,  String amCheckinTime,  String pmCheckinTime,  bool notificationsEnabled, @TimestampConverterRequired()  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserProfile() when $default != null:
return $default(_that.uid,_that.displayName,_that.injuryStartDate,_that.timezone,_that.amCheckinTime,_that.pmCheckinTime,_that.notificationsEnabled,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeFromJson: false, includeToJson: false)  String uid,  String displayName, @TimestampConverterRequired()  DateTime injuryStartDate,  String timezone,  String amCheckinTime,  String pmCheckinTime,  bool notificationsEnabled, @TimestampConverterRequired()  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _UserProfile():
return $default(_that.uid,_that.displayName,_that.injuryStartDate,_that.timezone,_that.amCheckinTime,_that.pmCheckinTime,_that.notificationsEnabled,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeFromJson: false, includeToJson: false)  String uid,  String displayName, @TimestampConverterRequired()  DateTime injuryStartDate,  String timezone,  String amCheckinTime,  String pmCheckinTime,  bool notificationsEnabled, @TimestampConverterRequired()  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _UserProfile() when $default != null:
return $default(_that.uid,_that.displayName,_that.injuryStartDate,_that.timezone,_that.amCheckinTime,_that.pmCheckinTime,_that.notificationsEnabled,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserProfile implements UserProfile {
  const _UserProfile({@JsonKey(includeFromJson: false, includeToJson: false) this.uid = '', required this.displayName, @TimestampConverterRequired() required this.injuryStartDate, required this.timezone, required this.amCheckinTime, required this.pmCheckinTime, required this.notificationsEnabled, @TimestampConverterRequired() required this.createdAt});
  factory _UserProfile.fromJson(Map<String, dynamic> json) => _$UserProfileFromJson(json);

@override@JsonKey(includeFromJson: false, includeToJson: false) final  String uid;
@override final  String displayName;
@override@TimestampConverterRequired() final  DateTime injuryStartDate;
@override final  String timezone;
@override final  String amCheckinTime;
@override final  String pmCheckinTime;
@override final  bool notificationsEnabled;
@override@TimestampConverterRequired() final  DateTime createdAt;

/// Create a copy of UserProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserProfileCopyWith<_UserProfile> get copyWith => __$UserProfileCopyWithImpl<_UserProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserProfileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserProfile&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.injuryStartDate, injuryStartDate) || other.injuryStartDate == injuryStartDate)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.amCheckinTime, amCheckinTime) || other.amCheckinTime == amCheckinTime)&&(identical(other.pmCheckinTime, pmCheckinTime) || other.pmCheckinTime == pmCheckinTime)&&(identical(other.notificationsEnabled, notificationsEnabled) || other.notificationsEnabled == notificationsEnabled)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uid,displayName,injuryStartDate,timezone,amCheckinTime,pmCheckinTime,notificationsEnabled,createdAt);
}

@override
String toString() {
    return 'UserProfile(uid: $uid, displayName: $displayName, injuryStartDate: $injuryStartDate, timezone: $timezone, amCheckinTime: $amCheckinTime, pmCheckinTime: $pmCheckinTime, notificationsEnabled: $notificationsEnabled, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$UserProfileCopyWith<$Res> implements $UserProfileCopyWith<$Res> {
  factory _$UserProfileCopyWith(_UserProfile value, $Res Function(_UserProfile) _then) = __$UserProfileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeFromJson: false, includeToJson: false) String uid, String displayName,@TimestampConverterRequired() DateTime injuryStartDate, String timezone, String amCheckinTime, String pmCheckinTime, bool notificationsEnabled,@TimestampConverterRequired() DateTime createdAt
});




}
/// @nodoc
class __$UserProfileCopyWithImpl<$Res>
    implements _$UserProfileCopyWith<$Res> {
  __$UserProfileCopyWithImpl(this._self, this._then);

  final _UserProfile _self;
  final $Res Function(_UserProfile) _then;

/// Create a copy of UserProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uid = null,Object? displayName = null,Object? injuryStartDate = null,Object? timezone = null,Object? amCheckinTime = null,Object? pmCheckinTime = null,Object? notificationsEnabled = null,Object? createdAt = null,}) {
  return _then(_UserProfile(
uid: null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,injuryStartDate: null == injuryStartDate ? _self.injuryStartDate : injuryStartDate // ignore: cast_nullable_to_non_nullable
as DateTime,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,amCheckinTime: null == amCheckinTime ? _self.amCheckinTime : amCheckinTime // ignore: cast_nullable_to_non_nullable
as String,pmCheckinTime: null == pmCheckinTime ? _self.pmCheckinTime : pmCheckinTime // ignore: cast_nullable_to_non_nullable
as String,notificationsEnabled: null == notificationsEnabled ? _self.notificationsEnabled : notificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
