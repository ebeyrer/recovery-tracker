// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pain_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PainEntry {

@JsonKey(includeFromJson: false, includeToJson: false) String get id;@TimestampConverterRequired() DateTime get timestamp; int get score;@JsonKey(fromJson: _locsFromJson, toJson: _locsToJson) List<PainLocation> get locations;@JsonKey(fromJson: _qualFromJson, toJson: _qualToJson) PainQuality get quality; String? get notes;@JsonKey(fromJson: _trigFromJson, toJson: _trigToJson) List<ActivityType>? get triggers; String? get relievedBy; String? get correctsEntryId;
/// Create a copy of PainEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PainEntryCopyWith<PainEntry> get copyWith => _$PainEntryCopyWithImpl<PainEntry>(this as PainEntry, _$identity);

  /// Serializes this PainEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PainEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PainEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp)&&(identical(other.score, _this.score) || other.score == _this.score)&&const DeepCollectionEquality().equals(other.locations, _this.locations)&&(identical(other.quality, _this.quality) || other.quality == _this.quality)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&const DeepCollectionEquality().equals(other.triggers, _this.triggers)&&(identical(other.relievedBy, _this.relievedBy) || other.relievedBy == _this.relievedBy)&&(identical(other.correctsEntryId, _this.correctsEntryId) || other.correctsEntryId == _this.correctsEntryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PainEntry;
  return Object.hash(runtimeType,_this.id,_this.timestamp,_this.score,const DeepCollectionEquality().hash(_this.locations),_this.quality,_this.notes,const DeepCollectionEquality().hash(_this.triggers),_this.relievedBy,_this.correctsEntryId);
}

@override
String toString() {
  final _this = this as PainEntry;
  return 'PainEntry(id: ${_this.id}, timestamp: ${_this.timestamp}, score: ${_this.score}, locations: ${_this.locations}, quality: ${_this.quality}, notes: ${_this.notes}, triggers: ${_this.triggers}, relievedBy: ${_this.relievedBy}, correctsEntryId: ${_this.correctsEntryId})';
}


}

/// @nodoc
abstract mixin class $PainEntryCopyWith<$Res>  {
  factory $PainEntryCopyWith(PainEntry value, $Res Function(PainEntry) _then) = _$PainEntryCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeFromJson: false, includeToJson: false) String id,@TimestampConverterRequired() DateTime timestamp, int score,@JsonKey(fromJson: _locsFromJson, toJson: _locsToJson) List<PainLocation> locations,@JsonKey(fromJson: _qualFromJson, toJson: _qualToJson) PainQuality quality, String? notes,@JsonKey(fromJson: _trigFromJson, toJson: _trigToJson) List<ActivityType>? triggers, String? relievedBy, String? correctsEntryId
});




}
/// @nodoc
class _$PainEntryCopyWithImpl<$Res>
    implements $PainEntryCopyWith<$Res> {
  _$PainEntryCopyWithImpl(this._self, this._then);

  final PainEntry _self;
  final $Res Function(PainEntry) _then;

/// Create a copy of PainEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? timestamp = null,Object? score = null,Object? locations = null,Object? quality = null,Object? notes = freezed,Object? triggers = freezed,Object? relievedBy = freezed,Object? correctsEntryId = freezed,}) {
  return _then(PainEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,locations: null == locations ? _self.locations : locations // ignore: cast_nullable_to_non_nullable
as List<PainLocation>,quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as PainQuality,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,triggers: freezed == triggers ? _self.triggers : triggers // ignore: cast_nullable_to_non_nullable
as List<ActivityType>?,relievedBy: freezed == relievedBy ? _self.relievedBy : relievedBy // ignore: cast_nullable_to_non_nullable
as String?,correctsEntryId: freezed == correctsEntryId ? _self.correctsEntryId : correctsEntryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PainEntry].
extension PainEntryPatterns on PainEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PainEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PainEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PainEntry value)  $default,){
final _that = this;
switch (_that) {
case _PainEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PainEntry value)?  $default,){
final _that = this;
switch (_that) {
case _PainEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeFromJson: false, includeToJson: false)  String id, @TimestampConverterRequired()  DateTime timestamp,  int score, @JsonKey(fromJson: _locsFromJson, toJson: _locsToJson)  List<PainLocation> locations, @JsonKey(fromJson: _qualFromJson, toJson: _qualToJson)  PainQuality quality,  String? notes, @JsonKey(fromJson: _trigFromJson, toJson: _trigToJson)  List<ActivityType>? triggers,  String? relievedBy,  String? correctsEntryId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PainEntry() when $default != null:
return $default(_that.id,_that.timestamp,_that.score,_that.locations,_that.quality,_that.notes,_that.triggers,_that.relievedBy,_that.correctsEntryId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeFromJson: false, includeToJson: false)  String id, @TimestampConverterRequired()  DateTime timestamp,  int score, @JsonKey(fromJson: _locsFromJson, toJson: _locsToJson)  List<PainLocation> locations, @JsonKey(fromJson: _qualFromJson, toJson: _qualToJson)  PainQuality quality,  String? notes, @JsonKey(fromJson: _trigFromJson, toJson: _trigToJson)  List<ActivityType>? triggers,  String? relievedBy,  String? correctsEntryId)  $default,) {final _that = this;
switch (_that) {
case _PainEntry():
return $default(_that.id,_that.timestamp,_that.score,_that.locations,_that.quality,_that.notes,_that.triggers,_that.relievedBy,_that.correctsEntryId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeFromJson: false, includeToJson: false)  String id, @TimestampConverterRequired()  DateTime timestamp,  int score, @JsonKey(fromJson: _locsFromJson, toJson: _locsToJson)  List<PainLocation> locations, @JsonKey(fromJson: _qualFromJson, toJson: _qualToJson)  PainQuality quality,  String? notes, @JsonKey(fromJson: _trigFromJson, toJson: _trigToJson)  List<ActivityType>? triggers,  String? relievedBy,  String? correctsEntryId)?  $default,) {final _that = this;
switch (_that) {
case _PainEntry() when $default != null:
return $default(_that.id,_that.timestamp,_that.score,_that.locations,_that.quality,_that.notes,_that.triggers,_that.relievedBy,_that.correctsEntryId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PainEntry implements PainEntry {
  const _PainEntry({@JsonKey(includeFromJson: false, includeToJson: false) this.id = '', @TimestampConverterRequired() required this.timestamp, required this.score, @JsonKey(fromJson: _locsFromJson, toJson: _locsToJson) required  List<PainLocation> locations, @JsonKey(fromJson: _qualFromJson, toJson: _qualToJson) required this.quality, this.notes, @JsonKey(fromJson: _trigFromJson, toJson: _trigToJson)  List<ActivityType>? triggers, this.relievedBy, this.correctsEntryId}): _locations = locations,_triggers = triggers;
  factory _PainEntry.fromJson(Map<String, dynamic> json) => _$PainEntryFromJson(json);

@override@JsonKey(includeFromJson: false, includeToJson: false) final  String id;
@override@TimestampConverterRequired() final  DateTime timestamp;
@override final  int score;
 final  List<PainLocation> _locations;
@override@JsonKey(fromJson: _locsFromJson, toJson: _locsToJson) List<PainLocation> get locations {
  if (_locations is EqualUnmodifiableListView) return _locations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_locations);
}

@override@JsonKey(fromJson: _qualFromJson, toJson: _qualToJson) final  PainQuality quality;
@override final  String? notes;
 final  List<ActivityType>? _triggers;
@override@JsonKey(fromJson: _trigFromJson, toJson: _trigToJson) List<ActivityType>? get triggers {
  final value = _triggers;
  if (value == null) return null;
  if (_triggers is EqualUnmodifiableListView) return _triggers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? relievedBy;
@override final  String? correctsEntryId;

/// Create a copy of PainEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PainEntryCopyWith<_PainEntry> get copyWith => __$PainEntryCopyWithImpl<_PainEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PainEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PainEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.score, score) || other.score == score)&&const DeepCollectionEquality().equals(other.locations, _locations)&&(identical(other.quality, quality) || other.quality == quality)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other.triggers, _triggers)&&(identical(other.relievedBy, relievedBy) || other.relievedBy == relievedBy)&&(identical(other.correctsEntryId, correctsEntryId) || other.correctsEntryId == correctsEntryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,timestamp,score,const DeepCollectionEquality().hash(_locations),quality,notes,const DeepCollectionEquality().hash(_triggers),relievedBy,correctsEntryId);
}

@override
String toString() {
    return 'PainEntry(id: $id, timestamp: $timestamp, score: $score, locations: $locations, quality: $quality, notes: $notes, triggers: $triggers, relievedBy: $relievedBy, correctsEntryId: $correctsEntryId)';
}


}

/// @nodoc
abstract mixin class _$PainEntryCopyWith<$Res> implements $PainEntryCopyWith<$Res> {
  factory _$PainEntryCopyWith(_PainEntry value, $Res Function(_PainEntry) _then) = __$PainEntryCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeFromJson: false, includeToJson: false) String id,@TimestampConverterRequired() DateTime timestamp, int score,@JsonKey(fromJson: _locsFromJson, toJson: _locsToJson) List<PainLocation> locations,@JsonKey(fromJson: _qualFromJson, toJson: _qualToJson) PainQuality quality, String? notes,@JsonKey(fromJson: _trigFromJson, toJson: _trigToJson) List<ActivityType>? triggers, String? relievedBy, String? correctsEntryId
});




}
/// @nodoc
class __$PainEntryCopyWithImpl<$Res>
    implements _$PainEntryCopyWith<$Res> {
  __$PainEntryCopyWithImpl(this._self, this._then);

  final _PainEntry _self;
  final $Res Function(_PainEntry) _then;

/// Create a copy of PainEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? timestamp = null,Object? score = null,Object? locations = null,Object? quality = null,Object? notes = freezed,Object? triggers = freezed,Object? relievedBy = freezed,Object? correctsEntryId = freezed,}) {
  return _then(_PainEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,locations: null == locations ? _self._locations : locations // ignore: cast_nullable_to_non_nullable
as List<PainLocation>,quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as PainQuality,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,triggers: freezed == triggers ? _self._triggers : triggers // ignore: cast_nullable_to_non_nullable
as List<ActivityType>?,relievedBy: freezed == relievedBy ? _self.relievedBy : relievedBy // ignore: cast_nullable_to_non_nullable
as String?,correctsEntryId: freezed == correctsEntryId ? _self.correctsEntryId : correctsEntryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
