// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activity_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ActivityEntry _$ActivityEntryFromJson(Map<String, dynamic> json) {
  return _ActivityEntry.fromJson(json);
}

/// @nodoc
mixin _$ActivityEntry {
  @JsonKey(includeFromJson: false, includeToJson: false)
  String get id => throw _privateConstructorUsedError;
  @TimestampConverterRequired()
  DateTime get timestamp => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _typeFromJson, toJson: _typeToJson)
  ActivityType get activityType => throw _privateConstructorUsedError;
  int? get durationMinutes => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _effectFromJson, toJson: _effectToJson)
  EffectOnSymptoms get effectOnSymptoms => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String? get correctsEntryId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ActivityEntryCopyWith<ActivityEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActivityEntryCopyWith<$Res> {
  factory $ActivityEntryCopyWith(
          ActivityEntry value, $Res Function(ActivityEntry) then) =
      _$ActivityEntryCopyWithImpl<$Res, ActivityEntry>;
  @useResult
  $Res call(
      {@JsonKey(includeFromJson: false, includeToJson: false) String id,
      @TimestampConverterRequired() DateTime timestamp,
      @JsonKey(fromJson: _typeFromJson, toJson: _typeToJson)
      ActivityType activityType,
      int? durationMinutes,
      @JsonKey(fromJson: _effectFromJson, toJson: _effectToJson)
      EffectOnSymptoms effectOnSymptoms,
      String? notes,
      String? correctsEntryId});
}

/// @nodoc
class _$ActivityEntryCopyWithImpl<$Res, $Val extends ActivityEntry>
    implements $ActivityEntryCopyWith<$Res> {
  _$ActivityEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? timestamp = null,
    Object? activityType = null,
    Object? durationMinutes = freezed,
    Object? effectOnSymptoms = null,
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
      activityType: null == activityType
          ? _value.activityType
          : activityType // ignore: cast_nullable_to_non_nullable
              as ActivityType,
      durationMinutes: freezed == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      effectOnSymptoms: null == effectOnSymptoms
          ? _value.effectOnSymptoms
          : effectOnSymptoms // ignore: cast_nullable_to_non_nullable
              as EffectOnSymptoms,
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
abstract class _$$ActivityEntryImplCopyWith<$Res>
    implements $ActivityEntryCopyWith<$Res> {
  factory _$$ActivityEntryImplCopyWith(
          _$ActivityEntryImpl value, $Res Function(_$ActivityEntryImpl) then) =
      __$$ActivityEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(includeFromJson: false, includeToJson: false) String id,
      @TimestampConverterRequired() DateTime timestamp,
      @JsonKey(fromJson: _typeFromJson, toJson: _typeToJson)
      ActivityType activityType,
      int? durationMinutes,
      @JsonKey(fromJson: _effectFromJson, toJson: _effectToJson)
      EffectOnSymptoms effectOnSymptoms,
      String? notes,
      String? correctsEntryId});
}

/// @nodoc
class __$$ActivityEntryImplCopyWithImpl<$Res>
    extends _$ActivityEntryCopyWithImpl<$Res, _$ActivityEntryImpl>
    implements _$$ActivityEntryImplCopyWith<$Res> {
  __$$ActivityEntryImplCopyWithImpl(
      _$ActivityEntryImpl _value, $Res Function(_$ActivityEntryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? timestamp = null,
    Object? activityType = null,
    Object? durationMinutes = freezed,
    Object? effectOnSymptoms = null,
    Object? notes = freezed,
    Object? correctsEntryId = freezed,
  }) {
    return _then(_$ActivityEntryImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      activityType: null == activityType
          ? _value.activityType
          : activityType // ignore: cast_nullable_to_non_nullable
              as ActivityType,
      durationMinutes: freezed == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      effectOnSymptoms: null == effectOnSymptoms
          ? _value.effectOnSymptoms
          : effectOnSymptoms // ignore: cast_nullable_to_non_nullable
              as EffectOnSymptoms,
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
class _$ActivityEntryImpl implements _ActivityEntry {
  const _$ActivityEntryImpl(
      {@JsonKey(includeFromJson: false, includeToJson: false) this.id = '',
      @TimestampConverterRequired() required this.timestamp,
      @JsonKey(fromJson: _typeFromJson, toJson: _typeToJson)
      required this.activityType,
      this.durationMinutes,
      @JsonKey(fromJson: _effectFromJson, toJson: _effectToJson)
      required this.effectOnSymptoms,
      this.notes,
      this.correctsEntryId});

  factory _$ActivityEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$ActivityEntryImplFromJson(json);

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String id;
  @override
  @TimestampConverterRequired()
  final DateTime timestamp;
  @override
  @JsonKey(fromJson: _typeFromJson, toJson: _typeToJson)
  final ActivityType activityType;
  @override
  final int? durationMinutes;
  @override
  @JsonKey(fromJson: _effectFromJson, toJson: _effectToJson)
  final EffectOnSymptoms effectOnSymptoms;
  @override
  final String? notes;
  @override
  final String? correctsEntryId;

  @override
  String toString() {
    return 'ActivityEntry(id: $id, timestamp: $timestamp, activityType: $activityType, durationMinutes: $durationMinutes, effectOnSymptoms: $effectOnSymptoms, notes: $notes, correctsEntryId: $correctsEntryId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ActivityEntryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.activityType, activityType) ||
                other.activityType == activityType) &&
            (identical(other.durationMinutes, durationMinutes) ||
                other.durationMinutes == durationMinutes) &&
            (identical(other.effectOnSymptoms, effectOnSymptoms) ||
                other.effectOnSymptoms == effectOnSymptoms) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.correctsEntryId, correctsEntryId) ||
                other.correctsEntryId == correctsEntryId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, timestamp, activityType,
      durationMinutes, effectOnSymptoms, notes, correctsEntryId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ActivityEntryImplCopyWith<_$ActivityEntryImpl> get copyWith =>
      __$$ActivityEntryImplCopyWithImpl<_$ActivityEntryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ActivityEntryImplToJson(
      this,
    );
  }
}

abstract class _ActivityEntry implements ActivityEntry {
  const factory _ActivityEntry(
      {@JsonKey(includeFromJson: false, includeToJson: false) final String id,
      @TimestampConverterRequired() required final DateTime timestamp,
      @JsonKey(fromJson: _typeFromJson, toJson: _typeToJson)
      required final ActivityType activityType,
      final int? durationMinutes,
      @JsonKey(fromJson: _effectFromJson, toJson: _effectToJson)
      required final EffectOnSymptoms effectOnSymptoms,
      final String? notes,
      final String? correctsEntryId}) = _$ActivityEntryImpl;

  factory _ActivityEntry.fromJson(Map<String, dynamic> json) =
      _$ActivityEntryImpl.fromJson;

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  String get id;
  @override
  @TimestampConverterRequired()
  DateTime get timestamp;
  @override
  @JsonKey(fromJson: _typeFromJson, toJson: _typeToJson)
  ActivityType get activityType;
  @override
  int? get durationMinutes;
  @override
  @JsonKey(fromJson: _effectFromJson, toJson: _effectToJson)
  EffectOnSymptoms get effectOnSymptoms;
  @override
  String? get notes;
  @override
  String? get correctsEntryId;
  @override
  @JsonKey(ignore: true)
  _$$ActivityEntryImplCopyWith<_$ActivityEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
