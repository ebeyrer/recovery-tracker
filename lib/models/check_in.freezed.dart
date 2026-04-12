// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'check_in.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CheckIn _$CheckInFromJson(Map<String, dynamic> json) {
  return _CheckIn.fromJson(json);
}

/// @nodoc
mixin _$CheckIn {
  @JsonKey(includeFromJson: false, includeToJson: false)
  String get id => throw _privateConstructorUsedError;
  @TimestampConverterRequired()
  DateTime get timestamp => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _periodFromJson, toJson: _periodToJson)
  CheckInPeriod get period => throw _privateConstructorUsedError;
  String get dateLocal => throw _privateConstructorUsedError;
  int get overallFeel => throw _privateConstructorUsedError;
  double? get sleepHours => throw _privateConstructorUsedError;
  int? get sleepQuality => throw _privateConstructorUsedError;
  int get mood => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String? get correctsEntryId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CheckInCopyWith<CheckIn> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckInCopyWith<$Res> {
  factory $CheckInCopyWith(CheckIn value, $Res Function(CheckIn) then) =
      _$CheckInCopyWithImpl<$Res, CheckIn>;
  @useResult
  $Res call(
      {@JsonKey(includeFromJson: false, includeToJson: false) String id,
      @TimestampConverterRequired() DateTime timestamp,
      @JsonKey(fromJson: _periodFromJson, toJson: _periodToJson)
      CheckInPeriod period,
      String dateLocal,
      int overallFeel,
      double? sleepHours,
      int? sleepQuality,
      int mood,
      String? notes,
      String? correctsEntryId});
}

/// @nodoc
class _$CheckInCopyWithImpl<$Res, $Val extends CheckIn>
    implements $CheckInCopyWith<$Res> {
  _$CheckInCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? timestamp = null,
    Object? period = null,
    Object? dateLocal = null,
    Object? overallFeel = null,
    Object? sleepHours = freezed,
    Object? sleepQuality = freezed,
    Object? mood = null,
    Object? notes = freezed,
    Object? correctsEntryId = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      period: null == period
          ? _value.period
          : period // ignore: cast_nullable_to_non_nullable
              as CheckInPeriod,
      dateLocal: null == dateLocal
          ? _value.dateLocal
          : dateLocal // ignore: cast_nullable_to_non_nullable
              as String,
      overallFeel: null == overallFeel
          ? _value.overallFeel
          : overallFeel // ignore: cast_nullable_to_non_nullable
              as int,
      sleepHours: freezed == sleepHours
          ? _value.sleepHours
          : sleepHours // ignore: cast_nullable_to_non_nullable
              as double?,
      sleepQuality: freezed == sleepQuality
          ? _value.sleepQuality
          : sleepQuality // ignore: cast_nullable_to_non_nullable
              as int?,
      mood: null == mood
          ? _value.mood
          : mood // ignore: cast_nullable_to_non_nullable
              as int,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      correctsEntryId: freezed == correctsEntryId
          ? _value.correctsEntryId
          : correctsEntryId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CheckInImplCopyWith<$Res> implements $CheckInCopyWith<$Res> {
  factory _$$CheckInImplCopyWith(
          _$CheckInImpl value, $Res Function(_$CheckInImpl) then) =
      __$$CheckInImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(includeFromJson: false, includeToJson: false) String id,
      @TimestampConverterRequired() DateTime timestamp,
      @JsonKey(fromJson: _periodFromJson, toJson: _periodToJson)
      CheckInPeriod period,
      String dateLocal,
      int overallFeel,
      double? sleepHours,
      int? sleepQuality,
      int mood,
      String? notes,
      String? correctsEntryId});
}

/// @nodoc
class __$$CheckInImplCopyWithImpl<$Res>
    extends _$CheckInCopyWithImpl<$Res, _$CheckInImpl>
    implements _$$CheckInImplCopyWith<$Res> {
  __$$CheckInImplCopyWithImpl(
      _$CheckInImpl _value, $Res Function(_$CheckInImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? timestamp = null,
    Object? period = null,
    Object? dateLocal = null,
    Object? overallFeel = null,
    Object? sleepHours = freezed,
    Object? sleepQuality = freezed,
    Object? mood = null,
    Object? notes = freezed,
    Object? correctsEntryId = freezed,
  }) {
    return _then(_$CheckInImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      period: null == period
          ? _value.period
          : period // ignore: cast_nullable_to_non_nullable
              as CheckInPeriod,
      dateLocal: null == dateLocal
          ? _value.dateLocal
          : dateLocal // ignore: cast_nullable_to_non_nullable
              as String,
      overallFeel: null == overallFeel
          ? _value.overallFeel
          : overallFeel // ignore: cast_nullable_to_non_nullable
              as int,
      sleepHours: freezed == sleepHours
          ? _value.sleepHours
          : sleepHours // ignore: cast_nullable_to_non_nullable
              as double?,
      sleepQuality: freezed == sleepQuality
          ? _value.sleepQuality
          : sleepQuality // ignore: cast_nullable_to_non_nullable
              as int?,
      mood: null == mood
          ? _value.mood
          : mood // ignore: cast_nullable_to_non_nullable
              as int,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      correctsEntryId: freezed == correctsEntryId
          ? _value.correctsEntryId
          : correctsEntryId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CheckInImpl extends _CheckIn {
  const _$CheckInImpl(
      {@JsonKey(includeFromJson: false, includeToJson: false) this.id = '',
      @TimestampConverterRequired() required this.timestamp,
      @JsonKey(fromJson: _periodFromJson, toJson: _periodToJson)
      required this.period,
      required this.dateLocal,
      required this.overallFeel,
      this.sleepHours,
      this.sleepQuality,
      required this.mood,
      this.notes,
      this.correctsEntryId})
      : super._();

  factory _$CheckInImpl.fromJson(Map<String, dynamic> json) =>
      _$$CheckInImplFromJson(json);

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String id;
  @override
  @TimestampConverterRequired()
  final DateTime timestamp;
  @override
  @JsonKey(fromJson: _periodFromJson, toJson: _periodToJson)
  final CheckInPeriod period;
  @override
  final String dateLocal;
  @override
  final int overallFeel;
  @override
  final double? sleepHours;
  @override
  final int? sleepQuality;
  @override
  final int mood;
  @override
  final String? notes;
  @override
  final String? correctsEntryId;

  @override
  String toString() {
    return 'CheckIn(id: $id, timestamp: $timestamp, period: $period, dateLocal: $dateLocal, overallFeel: $overallFeel, sleepHours: $sleepHours, sleepQuality: $sleepQuality, mood: $mood, notes: $notes, correctsEntryId: $correctsEntryId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckInImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.period, period) || other.period == period) &&
            (identical(other.dateLocal, dateLocal) ||
                other.dateLocal == dateLocal) &&
            (identical(other.overallFeel, overallFeel) ||
                other.overallFeel == overallFeel) &&
            (identical(other.sleepHours, sleepHours) ||
                other.sleepHours == sleepHours) &&
            (identical(other.sleepQuality, sleepQuality) ||
                other.sleepQuality == sleepQuality) &&
            (identical(other.mood, mood) || other.mood == mood) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.correctsEntryId, correctsEntryId) ||
                other.correctsEntryId == correctsEntryId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, timestamp, period, dateLocal,
      overallFeel, sleepHours, sleepQuality, mood, notes, correctsEntryId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckInImplCopyWith<_$CheckInImpl> get copyWith =>
      __$$CheckInImplCopyWithImpl<_$CheckInImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CheckInImplToJson(
      this,
    );
  }
}

abstract class _CheckIn extends CheckIn {
  const factory _CheckIn(
      {@JsonKey(includeFromJson: false, includeToJson: false) final String id,
      @TimestampConverterRequired() required final DateTime timestamp,
      @JsonKey(fromJson: _periodFromJson, toJson: _periodToJson)
      required final CheckInPeriod period,
      required final String dateLocal,
      required final int overallFeel,
      final double? sleepHours,
      final int? sleepQuality,
      required final int mood,
      final String? notes,
      final String? correctsEntryId}) = _$CheckInImpl;
  const _CheckIn._() : super._();

  factory _CheckIn.fromJson(Map<String, dynamic> json) = _$CheckInImpl.fromJson;

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  String get id;
  @override
  @TimestampConverterRequired()
  DateTime get timestamp;
  @override
  @JsonKey(fromJson: _periodFromJson, toJson: _periodToJson)
  CheckInPeriod get period;
  @override
  String get dateLocal;
  @override
  int get overallFeel;
  @override
  double? get sleepHours;
  @override
  int? get sleepQuality;
  @override
  int get mood;
  @override
  String? get notes;
  @override
  String? get correctsEntryId;
  @override
  @JsonKey(ignore: true)
  _$$CheckInImplCopyWith<_$CheckInImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
