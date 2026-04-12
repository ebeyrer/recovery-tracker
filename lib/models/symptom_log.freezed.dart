// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'symptom_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SymptomLog _$SymptomLogFromJson(Map<String, dynamic> json) {
  return _SymptomLog.fromJson(json);
}

/// @nodoc
mixin _$SymptomLog {
  @JsonKey(includeFromJson: false, includeToJson: false)
  String get id => throw _privateConstructorUsedError;
  @TimestampConverterRequired()
  DateTime get timestamp => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _symFromJson, toJson: _symToJson)
  Map<SymptomName, int> get symptoms => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String? get correctsEntryId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SymptomLogCopyWith<SymptomLog> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SymptomLogCopyWith<$Res> {
  factory $SymptomLogCopyWith(
          SymptomLog value, $Res Function(SymptomLog) then) =
      _$SymptomLogCopyWithImpl<$Res, SymptomLog>;
  @useResult
  $Res call(
      {@JsonKey(includeFromJson: false, includeToJson: false) String id,
      @TimestampConverterRequired() DateTime timestamp,
      @JsonKey(fromJson: _symFromJson, toJson: _symToJson)
      Map<SymptomName, int> symptoms,
      String? notes,
      String? correctsEntryId});
}

/// @nodoc
class _$SymptomLogCopyWithImpl<$Res, $Val extends SymptomLog>
    implements $SymptomLogCopyWith<$Res> {
  _$SymptomLogCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? timestamp = null,
    Object? symptoms = null,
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
      symptoms: null == symptoms
          ? _value.symptoms
          : symptoms // ignore: cast_nullable_to_non_nullable
              as Map<SymptomName, int>,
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
abstract class _$$SymptomLogImplCopyWith<$Res>
    implements $SymptomLogCopyWith<$Res> {
  factory _$$SymptomLogImplCopyWith(
          _$SymptomLogImpl value, $Res Function(_$SymptomLogImpl) then) =
      __$$SymptomLogImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(includeFromJson: false, includeToJson: false) String id,
      @TimestampConverterRequired() DateTime timestamp,
      @JsonKey(fromJson: _symFromJson, toJson: _symToJson)
      Map<SymptomName, int> symptoms,
      String? notes,
      String? correctsEntryId});
}

/// @nodoc
class __$$SymptomLogImplCopyWithImpl<$Res>
    extends _$SymptomLogCopyWithImpl<$Res, _$SymptomLogImpl>
    implements _$$SymptomLogImplCopyWith<$Res> {
  __$$SymptomLogImplCopyWithImpl(
      _$SymptomLogImpl _value, $Res Function(_$SymptomLogImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? timestamp = null,
    Object? symptoms = null,
    Object? notes = freezed,
    Object? correctsEntryId = freezed,
  }) {
    return _then(_$SymptomLogImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      symptoms: null == symptoms
          ? _value._symptoms
          : symptoms // ignore: cast_nullable_to_non_nullable
              as Map<SymptomName, int>,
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
class _$SymptomLogImpl implements _SymptomLog {
  const _$SymptomLogImpl(
      {@JsonKey(includeFromJson: false, includeToJson: false) this.id = '',
      @TimestampConverterRequired() required this.timestamp,
      @JsonKey(fromJson: _symFromJson, toJson: _symToJson)
      required final Map<SymptomName, int> symptoms,
      this.notes,
      this.correctsEntryId})
      : _symptoms = symptoms;

  factory _$SymptomLogImpl.fromJson(Map<String, dynamic> json) =>
      _$$SymptomLogImplFromJson(json);

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final String id;
  @override
  @TimestampConverterRequired()
  final DateTime timestamp;
  final Map<SymptomName, int> _symptoms;
  @override
  @JsonKey(fromJson: _symFromJson, toJson: _symToJson)
  Map<SymptomName, int> get symptoms {
    if (_symptoms is EqualUnmodifiableMapView) return _symptoms;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_symptoms);
  }

  @override
  final String? notes;
  @override
  final String? correctsEntryId;

  @override
  String toString() {
    return 'SymptomLog(id: $id, timestamp: $timestamp, symptoms: $symptoms, notes: $notes, correctsEntryId: $correctsEntryId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SymptomLogImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            const DeepCollectionEquality().equals(other._symptoms, _symptoms) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.correctsEntryId, correctsEntryId) ||
                other.correctsEntryId == correctsEntryId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, timestamp,
      const DeepCollectionEquality().hash(_symptoms), notes, correctsEntryId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SymptomLogImplCopyWith<_$SymptomLogImpl> get copyWith =>
      __$$SymptomLogImplCopyWithImpl<_$SymptomLogImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SymptomLogImplToJson(
      this,
    );
  }
}

abstract class _SymptomLog implements SymptomLog {
  const factory _SymptomLog(
      {@JsonKey(includeFromJson: false, includeToJson: false) final String id,
      @TimestampConverterRequired() required final DateTime timestamp,
      @JsonKey(fromJson: _symFromJson, toJson: _symToJson)
      required final Map<SymptomName, int> symptoms,
      final String? notes,
      final String? correctsEntryId}) = _$SymptomLogImpl;

  factory _SymptomLog.fromJson(Map<String, dynamic> json) =
      _$SymptomLogImpl.fromJson;

  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  String get id;
  @override
  @TimestampConverterRequired()
  DateTime get timestamp;
  @override
  @JsonKey(fromJson: _symFromJson, toJson: _symToJson)
  Map<SymptomName, int> get symptoms;
  @override
  String? get notes;
  @override
  String? get correctsEntryId;
  @override
  @JsonKey(ignore: true)
  _$$SymptomLogImplCopyWith<_$SymptomLogImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
