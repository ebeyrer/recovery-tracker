// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserProfile _$UserProfileFromJson(Map<String, dynamic> json) {
  return _UserProfile.fromJson(json);
}

/// @nodoc
mixin _$UserProfile {
  @JsonKey(includeFromJson: false, includeToJson: false)
  String get uid => throw _privateConstructorUsedError;
  String get displayName => throw _privateConstructorUsedError;
  @TimestampConverterRequired()
  DateTime get injuryStartDate => throw _privateConstructorUsedError;
  String get timezone => throw _privateConstructorUsedError;
  String get amCheckinTime => throw _privateConstructorUsedError;
  String get pmCheckinTime => throw _privateConstructorUsedError;
  bool get notificationsEnabled => throw _privateConstructorUsedError;
  @TimestampConverterRequired()
  DateTime get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserProfileCopyWith<UserProfile> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserProfileCopyWith<$Res> {
  factory $UserProfileCopyWith(
          UserProfile value, $Res Function(UserProfile) then) =
      _$UserProfileCopyWithImpl<$Res, UserProfile>;
  @useResult
  $Res call(
      {@JsonKey(includeFromJson: false, includeToJson: false) String uid,
      String displayName,
      @TimestampConverterRequired() DateTime injuryStartDate,
      String timezone,
      String amCheckinTime,
      String pmCheckinTime,
      bool notificationsEnabled,
      @TimestampConverterRequired() DateTime createdAt});
}

/// @nodoc
class _$UserProfileCopyWithImpl<$Res, $Val extends UserProfile>
    implements $UserProfileCopyWith<$Res> {
  _$UserProfileCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = null,
    Object? displayName = null,
    Object? injuryStartDate = null,
    Object? timezone = null,
    Object? amCheckinTime = null,
    Object? pmCheckinTime = null,
    Object? notificationsEnabled = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      uid: null == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      injuryStartDate: null == injuryStartDate
          ? _value.injuryStartDate
          : injuryStartDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      timezone: null == timezone
          ? _value.timezone
          : timezone // ignore: cast_nullable_to_non_nullable
              as String,
      amCheckinTime: null == amCheckinTime
          ? _value.amCheckinTime
          : amCheckinTime // ignore: cast_nullable_to_non_nullable
              as String,
      pmCheckinTime: null == pmCheckinTime
          ? _value.pmCheckinTime
          : pmCheckinTime // ignore: cast_nullable_to_non_nullable
              as String,
      notificationsEnabled: null == notificationsEnabled
          ? _value.notificationsEnabled
          : notificationsEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserProfileImplCopyWith<$Res>
    implements $UserProfileCopyWith<$Res> {
  factory _$$UserProfileImplCopyWith(
          _$UserProfileImpl value, $Res Function(_$UserProfileImpl) then) =
      __$$UserProfileImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(includeFromJson: false, includeToJson: false) String uid,
      String displayName,
      @TimestampConverterRequired() DateTime injuryStartDate,
      String timezone,
      String amCheckinTime,
      String pmCheckinTime,
      bool notificationsEnabled,
      @TimestampConverterRequired() DateTime createdAt});
}

/// @nodoc
class __$$UserProfileImplCopyWithImpl<$Res>
    extends _$UserProfileCopyWithImpl<$Res, _$UserProfileImpl>
    implements _$$UserProfileImplCopyWith<$Res> {
  __$$UserProfileImplCopyWithImpl(
      _$UserProfileImpl _value, $Res Function(_$UserProfileImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = null,
    Object? displayName = null,
    Object? injuryStartDate = null,
    Object? timezone = null,
    Object? amCheckinTime = null,
    Object? pmCheckinTime = null,
    Object? notificationsEnabled = null,
    Object? createdAt = null,
  }) {
    return _then(_$UserProfileImpl(
      uid: null == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: null == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String,
      injuryStartDate: null == injuryStartDate
          ? _value.injuryStartDate
          : injuryStartDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      timezone: null == timezone
          ? _value.timezone
          : timezone // ignore: cast_nullable_to_non_nullable
              as String,
      amCheckinTime: null == amCheckinTime
          ? _value.amCheckinTime
          : amCheckinTime // ignore: cast_nullable_to_non_nullable
              as String,
      pmCheckinTime: null == pmCheckinTime
          ? _value.pmCheckinTime
          : pmCheckinTime // ignore: cast_nullable_to_non_nullable
              as String,
      notificationsEnabled: null == notificationsEnabled
          ? _value.notificationsEnabled
          : notificationsEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserProfileImpl implements _UserProfile {
  const _$UserProfileImpl(
      {@JsonKey(includeFromJson: false, includeToJson: false) this.uid = '',
      required this.displayName,
      @TimestampConverterRequired() required this.injuryStartDate,
      required this.timezone,
      required this.amCheckinTime,
      required this.pmCheckinTime,
      required this.notificationsEnabled,
      @TimestampConverterRequired() required this.createdAt});

  factory _$UserProfileImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserProfileImplFromJson(json);

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String uid;
  @override
  final String displayName;
  @override
  @TimestampConverterRequired()
  final DateTime injuryStartDate;
  @override
  final String timezone;
  @override
  final String amCheckinTime;
  @override
  final String pmCheckinTime;
  @override
  final bool notificationsEnabled;
  @override
  @TimestampConverterRequired()
  final DateTime createdAt;

  @override
  String toString() {
    return 'UserProfile(uid: $uid, displayName: $displayName, injuryStartDate: $injuryStartDate, timezone: $timezone, amCheckinTime: $amCheckinTime, pmCheckinTime: $pmCheckinTime, notificationsEnabled: $notificationsEnabled, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserProfileImpl &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.injuryStartDate, injuryStartDate) ||
                other.injuryStartDate == injuryStartDate) &&
            (identical(other.timezone, timezone) ||
                other.timezone == timezone) &&
            (identical(other.amCheckinTime, amCheckinTime) ||
                other.amCheckinTime == amCheckinTime) &&
            (identical(other.pmCheckinTime, pmCheckinTime) ||
                other.pmCheckinTime == pmCheckinTime) &&
            (identical(other.notificationsEnabled, notificationsEnabled) ||
                other.notificationsEnabled == notificationsEnabled) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      uid,
      displayName,
      injuryStartDate,
      timezone,
      amCheckinTime,
      pmCheckinTime,
      notificationsEnabled,
      createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserProfileImplCopyWith<_$UserProfileImpl> get copyWith =>
      __$$UserProfileImplCopyWithImpl<_$UserProfileImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserProfileImplToJson(
      this,
    );
  }
}

abstract class _UserProfile implements UserProfile {
  const factory _UserProfile(
      {@JsonKey(includeFromJson: false, includeToJson: false) final String uid,
      required final String displayName,
      @TimestampConverterRequired() required final DateTime injuryStartDate,
      required final String timezone,
      required final String amCheckinTime,
      required final String pmCheckinTime,
      required final bool notificationsEnabled,
      @TimestampConverterRequired()
      required final DateTime createdAt}) = _$UserProfileImpl;

  factory _UserProfile.fromJson(Map<String, dynamic> json) =
      _$UserProfileImpl.fromJson;

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  String get uid;
  @override
  String get displayName;
  @override
  @TimestampConverterRequired()
  DateTime get injuryStartDate;
  @override
  String get timezone;
  @override
  String get amCheckinTime;
  @override
  String get pmCheckinTime;
  @override
  bool get notificationsEnabled;
  @override
  @TimestampConverterRequired()
  DateTime get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$UserProfileImplCopyWith<_$UserProfileImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
