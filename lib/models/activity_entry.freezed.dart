// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activity_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActivityEntry {

@JsonKey(includeFromJson: false, includeToJson: false) String get id;@TimestampConverterRequired() DateTime get timestamp;@JsonKey(fromJson: _typeFromJson, toJson: _typeToJson) ActivityType get activityType; int? get durationMinutes;@JsonKey(fromJson: _effectFromJson, toJson: _effectToJson) EffectOnSymptoms get effectOnSymptoms; String? get notes; String? get correctsEntryId;
/// Create a copy of ActivityEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActivityEntryCopyWith<ActivityEntry> get copyWith => _$ActivityEntryCopyWithImpl<ActivityEntry>(this as ActivityEntry, _$identity);

  /// Serializes this ActivityEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ActivityEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActivityEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp)&&(identical(other.activityType, _this.activityType) || other.activityType == _this.activityType)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes)&&(identical(other.effectOnSymptoms, _this.effectOnSymptoms) || other.effectOnSymptoms == _this.effectOnSymptoms)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.correctsEntryId, _this.correctsEntryId) || other.correctsEntryId == _this.correctsEntryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ActivityEntry;
  return Object.hash(runtimeType,_this.id,_this.timestamp,_this.activityType,_this.durationMinutes,_this.effectOnSymptoms,_this.notes,_this.correctsEntryId);
}

@override
String toString() {
  final _this = this as ActivityEntry;
  return 'ActivityEntry(id: ${_this.id}, timestamp: ${_this.timestamp}, activityType: ${_this.activityType}, durationMinutes: ${_this.durationMinutes}, effectOnSymptoms: ${_this.effectOnSymptoms}, notes: ${_this.notes}, correctsEntryId: ${_this.correctsEntryId})';
}


}

/// @nodoc
abstract mixin class $ActivityEntryCopyWith<$Res>  {
  factory $ActivityEntryCopyWith(ActivityEntry value, $Res Function(ActivityEntry) _then) = _$ActivityEntryCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeFromJson: false, includeToJson: false) String id,@TimestampConverterRequired() DateTime timestamp,@JsonKey(fromJson: _typeFromJson, toJson: _typeToJson) ActivityType activityType, int? durationMinutes,@JsonKey(fromJson: _effectFromJson, toJson: _effectToJson) EffectOnSymptoms effectOnSymptoms, String? notes, String? correctsEntryId
});




}
/// @nodoc
class _$ActivityEntryCopyWithImpl<$Res>
    implements $ActivityEntryCopyWith<$Res> {
  _$ActivityEntryCopyWithImpl(this._self, this._then);

  final ActivityEntry _self;
  final $Res Function(ActivityEntry) _then;

/// Create a copy of ActivityEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? timestamp = null,Object? activityType = null,Object? durationMinutes = freezed,Object? effectOnSymptoms = null,Object? notes = freezed,Object? correctsEntryId = freezed,}) {
  return _then(ActivityEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,activityType: null == activityType ? _self.activityType : activityType // ignore: cast_nullable_to_non_nullable
as ActivityType,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,effectOnSymptoms: null == effectOnSymptoms ? _self.effectOnSymptoms : effectOnSymptoms // ignore: cast_nullable_to_non_nullable
as EffectOnSymptoms,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,correctsEntryId: freezed == correctsEntryId ? _self.correctsEntryId : correctsEntryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ActivityEntry].
extension ActivityEntryPatterns on ActivityEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActivityEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActivityEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActivityEntry value)  $default,){
final _that = this;
switch (_that) {
case _ActivityEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActivityEntry value)?  $default,){
final _that = this;
switch (_that) {
case _ActivityEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeFromJson: false, includeToJson: false)  String id, @TimestampConverterRequired()  DateTime timestamp, @JsonKey(fromJson: _typeFromJson, toJson: _typeToJson)  ActivityType activityType,  int? durationMinutes, @JsonKey(fromJson: _effectFromJson, toJson: _effectToJson)  EffectOnSymptoms effectOnSymptoms,  String? notes,  String? correctsEntryId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActivityEntry() when $default != null:
return $default(_that.id,_that.timestamp,_that.activityType,_that.durationMinutes,_that.effectOnSymptoms,_that.notes,_that.correctsEntryId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeFromJson: false, includeToJson: false)  String id, @TimestampConverterRequired()  DateTime timestamp, @JsonKey(fromJson: _typeFromJson, toJson: _typeToJson)  ActivityType activityType,  int? durationMinutes, @JsonKey(fromJson: _effectFromJson, toJson: _effectToJson)  EffectOnSymptoms effectOnSymptoms,  String? notes,  String? correctsEntryId)  $default,) {final _that = this;
switch (_that) {
case _ActivityEntry():
return $default(_that.id,_that.timestamp,_that.activityType,_that.durationMinutes,_that.effectOnSymptoms,_that.notes,_that.correctsEntryId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeFromJson: false, includeToJson: false)  String id, @TimestampConverterRequired()  DateTime timestamp, @JsonKey(fromJson: _typeFromJson, toJson: _typeToJson)  ActivityType activityType,  int? durationMinutes, @JsonKey(fromJson: _effectFromJson, toJson: _effectToJson)  EffectOnSymptoms effectOnSymptoms,  String? notes,  String? correctsEntryId)?  $default,) {final _that = this;
switch (_that) {
case _ActivityEntry() when $default != null:
return $default(_that.id,_that.timestamp,_that.activityType,_that.durationMinutes,_that.effectOnSymptoms,_that.notes,_that.correctsEntryId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActivityEntry implements ActivityEntry {
  const _ActivityEntry({@JsonKey(includeFromJson: false, includeToJson: false) this.id = '', @TimestampConverterRequired() required this.timestamp, @JsonKey(fromJson: _typeFromJson, toJson: _typeToJson) required this.activityType, this.durationMinutes, @JsonKey(fromJson: _effectFromJson, toJson: _effectToJson) required this.effectOnSymptoms, this.notes, this.correctsEntryId});
  factory _ActivityEntry.fromJson(Map<String, dynamic> json) => _$ActivityEntryFromJson(json);

@override@JsonKey(includeFromJson: false, includeToJson: false) final  String id;
@override@TimestampConverterRequired() final  DateTime timestamp;
@override@JsonKey(fromJson: _typeFromJson, toJson: _typeToJson) final  ActivityType activityType;
@override final  int? durationMinutes;
@override@JsonKey(fromJson: _effectFromJson, toJson: _effectToJson) final  EffectOnSymptoms effectOnSymptoms;
@override final  String? notes;
@override final  String? correctsEntryId;

/// Create a copy of ActivityEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActivityEntryCopyWith<_ActivityEntry> get copyWith => __$ActivityEntryCopyWithImpl<_ActivityEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActivityEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActivityEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.activityType, activityType) || other.activityType == activityType)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.effectOnSymptoms, effectOnSymptoms) || other.effectOnSymptoms == effectOnSymptoms)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.correctsEntryId, correctsEntryId) || other.correctsEntryId == correctsEntryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,timestamp,activityType,durationMinutes,effectOnSymptoms,notes,correctsEntryId);
}

@override
String toString() {
    return 'ActivityEntry(id: $id, timestamp: $timestamp, activityType: $activityType, durationMinutes: $durationMinutes, effectOnSymptoms: $effectOnSymptoms, notes: $notes, correctsEntryId: $correctsEntryId)';
}


}

/// @nodoc
abstract mixin class _$ActivityEntryCopyWith<$Res> implements $ActivityEntryCopyWith<$Res> {
  factory _$ActivityEntryCopyWith(_ActivityEntry value, $Res Function(_ActivityEntry) _then) = __$ActivityEntryCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeFromJson: false, includeToJson: false) String id,@TimestampConverterRequired() DateTime timestamp,@JsonKey(fromJson: _typeFromJson, toJson: _typeToJson) ActivityType activityType, int? durationMinutes,@JsonKey(fromJson: _effectFromJson, toJson: _effectToJson) EffectOnSymptoms effectOnSymptoms, String? notes, String? correctsEntryId
});




}
/// @nodoc
class __$ActivityEntryCopyWithImpl<$Res>
    implements _$ActivityEntryCopyWith<$Res> {
  __$ActivityEntryCopyWithImpl(this._self, this._then);

  final _ActivityEntry _self;
  final $Res Function(_ActivityEntry) _then;

/// Create a copy of ActivityEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? timestamp = null,Object? activityType = null,Object? durationMinutes = freezed,Object? effectOnSymptoms = null,Object? notes = freezed,Object? correctsEntryId = freezed,}) {
  return _then(_ActivityEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,activityType: null == activityType ? _self.activityType : activityType // ignore: cast_nullable_to_non_nullable
as ActivityType,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,effectOnSymptoms: null == effectOnSymptoms ? _self.effectOnSymptoms : effectOnSymptoms // ignore: cast_nullable_to_non_nullable
as EffectOnSymptoms,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,correctsEntryId: freezed == correctsEntryId ? _self.correctsEntryId : correctsEntryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
