// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pain_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PainEntry _$PainEntryFromJson(Map<String, dynamic> json) {
  return _PainEntry.fromJson(json);
}

/// @nodoc
mixin _$PainEntry {
  @JsonKey(includeFromJson: false, includeToJson: false)
  String get id => throw _privateConstructorUsedError;
  @TimestampConverterRequired()
  DateTime get timestamp => throw _privateConstructorUsedError;
  int get score => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _locsFromJson, toJson: _locsToJson)
  List<PainLocation> get locations => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _qualFromJson, toJson: _qualToJson)
  PainQuality get quality => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _trigFromJson, toJson: _trigToJson)
  List<ActivityType>? get triggers => throw _privateConstructorUsedError;
  String? get relievedBy => throw _privateConstructorUsedError;
  String? get correctsEntryId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PainEntryCopyWith<PainEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PainEntryCopyWith<$Res> {
  factory $PainEntryCopyWith(PainEntry value, $Res Function(PainEntry) then) =
      _$PainEntryCopyWithImpl<$Res, PainEntry>;
  @useResult
  $Res call(
      {@JsonKey(includeFromJson: false, includeToJson: false) String id,
      @TimestampConverterRequired() DateTime timestamp,
      int score,
      @JsonKey(fromJson: _locsFromJson, toJson: _locsToJson)
      List<PainLocation> locations,
      @JsonKey(fromJson: _qualFromJson, toJson: _qualToJson)
      PainQuality quality,
      String? notes,
      @JsonKey(fromJson: _trigFromJson, toJson: _trigToJson)
      List<ActivityType>? triggers,
      String? relievedBy,
      String? correctsEntryId});
}

/// @nodoc
class _$PainEntryCopyWithImpl<$Res, $Val extends PainEntry>
    implements $PainEntryCopyWith<$Res> {
  _$PainEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? timestamp = null,
    Object? score = null,
    Object? locations = null,
    Object? quality = null,
    Object? notes = freezed,
    Object? triggers = freezed,
    Object? relievedBy = freezed,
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
      score: null == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as int,
      locations: null == locations
          ? _value.locations
          : locations // ignore: cast_nullable_to_non_nullable
              as List<PainLocation>,
      quality: null == quality
          ? _value.quality
          : quality // ignore: cast_nullable_to_non_nullable
              as PainQuality,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      triggers: freezed == triggers
          ? _value.triggers
          : triggers // ignore: cast_nullable_to_non_nullable
              as List<ActivityType>?,
      relievedBy: freezed == relievedBy
          ? _value.relievedBy
          : relievedBy // ignore: cast_nullable_to_non_nullable
              as String?,
      correctsEntryId: freezed == correctsEntryId
          ? _value.correctsEntryId
          : correctsEntryId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PainEntryImplCopyWith<$Res>
    implements $PainEntryCopyWith<$Res> {
  factory _$$PainEntryImplCopyWith(
          _$PainEntryImpl value, $Res Function(_$PainEntryImpl) then) =
      __$$PainEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(includeFromJson: false, includeToJson: false) String id,
      @TimestampConverterRequired() DateTime timestamp,
      int score,
      @JsonKey(fromJson: _locsFromJson, toJson: _locsToJson)
      List<PainLocation> locations,
      @JsonKey(fromJson: _qualFromJson, toJson: _qualToJson)
      PainQuality quality,
      String? notes,
      @JsonKey(fromJson: _trigFromJson, toJson: _trigToJson)
      List<ActivityType>? triggers,
      String? relievedBy,
      String? correctsEntryId});
}

/// @nodoc
class __$$PainEntryImplCopyWithImpl<$Res>
    extends _$PainEntryCopyWithImpl<$Res, _$PainEntryImpl>
    implements _$$PainEntryImplCopyWith<$Res> {
  __$$PainEntryImplCopyWithImpl(
      _$PainEntryImpl _value, $Res Function(_$PainEntryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? timestamp = null,
    Object? score = null,
    Object? locations = null,
    Object? quality = null,
    Object? notes = freezed,
    Object? triggers = freezed,
    Object? relievedBy = freezed,
    Object? correctsEntryId = freezed,
  }) {
    return _then(_$PainEntryImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      score: null == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as int,
      locations: null == locations
          ? _value._locations
          : locations // ignore: cast_nullable_to_non_nullable
              as List<PainLocation>,
      quality: null == quality
          ? _value.quality
          : quality // ignore: cast_nullable_to_non_nullable
              as PainQuality,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      triggers: freezed == triggers
          ? _value._triggers
          : triggers // ignore: cast_nullable_to_non_nullable
              as List<ActivityType>?,
      relievedBy: freezed == relievedBy
          ? _value.relievedBy
          : relievedBy // ignore: cast_nullable_to_non_nullable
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
class _$PainEntryImpl implements _PainEntry {
  const _$PainEntryImpl(
      {@JsonKey(includeFromJson: false, includeToJson: false) this.id = '',
      @TimestampConverterRequired() required this.timestamp,
      required this.score,
      @JsonKey(fromJson: _locsFromJson, toJson: _locsToJson)
      required final List<PainLocation> locations,
      @JsonKey(fromJson: _qualFromJson, toJson: _qualToJson)
      required this.quality,
      this.notes,
      @JsonKey(fromJson: _trigFromJson, toJson: _trigToJson)
      final List<ActivityType>? triggers,
      this.relievedBy,
      this.correctsEntryId})
      : _locations = locations,
        _triggers = triggers;

  factory _$PainEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$PainEntryImplFromJson(json);

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String id;
  @override
  @TimestampConverterRequired()
  final DateTime timestamp;
  @override
  final int score;
  final List<PainLocation> _locations;
  @override
  @JsonKey(fromJson: _locsFromJson, toJson: _locsToJson)
  List<PainLocation> get locations {
    if (_locations is EqualUnmodifiableListView) return _locations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_locations);
  }

  @override
  @JsonKey(fromJson: _qualFromJson, toJson: _qualToJson)
  final PainQuality quality;
  @override
  final String? notes;
  final List<ActivityType>? _triggers;
  @override
  @JsonKey(fromJson: _trigFromJson, toJson: _trigToJson)
  List<ActivityType>? get triggers {
    final value = _triggers;
    if (value == null) return null;
    if (_triggers is EqualUnmodifiableListView) return _triggers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? relievedBy;
  @override
  final String? correctsEntryId;

  @override
  String toString() {
    return 'PainEntry(id: $id, timestamp: $timestamp, score: $score, locations: $locations, quality: $quality, notes: $notes, triggers: $triggers, relievedBy: $relievedBy, correctsEntryId: $correctsEntryId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PainEntryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.score, score) || other.score == score) &&
            const DeepCollectionEquality()
                .equals(other._locations, _locations) &&
            (identical(other.quality, quality) || other.quality == quality) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            const DeepCollectionEquality().equals(other._triggers, _triggers) &&
            (identical(other.relievedBy, relievedBy) ||
                other.relievedBy == relievedBy) &&
            (identical(other.correctsEntryId, correctsEntryId) ||
                other.correctsEntryId == correctsEntryId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      timestamp,
      score,
      const DeepCollectionEquality().hash(_locations),
      quality,
      notes,
      const DeepCollectionEquality().hash(_triggers),
      relievedBy,
      correctsEntryId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PainEntryImplCopyWith<_$PainEntryImpl> get copyWith =>
      __$$PainEntryImplCopyWithImpl<_$PainEntryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PainEntryImplToJson(
      this,
    );
  }
}

abstract class _PainEntry implements PainEntry {
  const factory _PainEntry(
      {@JsonKey(includeFromJson: false, includeToJson: false) final String id,
      @TimestampConverterRequired() required final DateTime timestamp,
      required final int score,
      @JsonKey(fromJson: _locsFromJson, toJson: _locsToJson)
      required final List<PainLocation> locations,
      @JsonKey(fromJson: _qualFromJson, toJson: _qualToJson)
      required final PainQuality quality,
      final String? notes,
      @JsonKey(fromJson: _trigFromJson, toJson: _trigToJson)
      final List<ActivityType>? triggers,
      final String? relievedBy,
      final String? correctsEntryId}) = _$PainEntryImpl;

  factory _PainEntry.fromJson(Map<String, dynamic> json) =
      _$PainEntryImpl.fromJson;

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  String get id;
  @override
  @TimestampConverterRequired()
  DateTime get timestamp;
  @override
  int get score;
  @override
  @JsonKey(fromJson: _locsFromJson, toJson: _locsToJson)
  List<PainLocation> get locations;
  @override
  @JsonKey(fromJson: _qualFromJson, toJson: _qualToJson)
  PainQuality get quality;
  @override
  String? get notes;
  @override
  @JsonKey(fromJson: _trigFromJson, toJson: _trigToJson)
  List<ActivityType>? get triggers;
  @override
  String? get relievedBy;
  @override
  String? get correctsEntryId;
  @override
  @JsonKey(ignore: true)
  _$$PainEntryImplCopyWith<_$PainEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
