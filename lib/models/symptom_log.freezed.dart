// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'symptom_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SymptomLog {

@JsonKey(includeFromJson: false, includeToJson: false) String get id;@TimestampConverterRequired() DateTime get timestamp;@JsonKey(fromJson: _symFromJson, toJson: _symToJson) Map<SymptomName, int> get symptoms; String? get notes; String? get correctsEntryId;
/// Create a copy of SymptomLog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SymptomLogCopyWith<SymptomLog> get copyWith => _$SymptomLogCopyWithImpl<SymptomLog>(this as SymptomLog, _$identity);

  /// Serializes this SymptomLog to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SymptomLog;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SymptomLog&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp)&&const DeepCollectionEquality().equals(other.symptoms, _this.symptoms)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.correctsEntryId, _this.correctsEntryId) || other.correctsEntryId == _this.correctsEntryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SymptomLog;
  return Object.hash(runtimeType,_this.id,_this.timestamp,const DeepCollectionEquality().hash(_this.symptoms),_this.notes,_this.correctsEntryId);
}

@override
String toString() {
  final _this = this as SymptomLog;
  return 'SymptomLog(id: ${_this.id}, timestamp: ${_this.timestamp}, symptoms: ${_this.symptoms}, notes: ${_this.notes}, correctsEntryId: ${_this.correctsEntryId})';
}


}

/// @nodoc
abstract mixin class $SymptomLogCopyWith<$Res>  {
  factory $SymptomLogCopyWith(SymptomLog value, $Res Function(SymptomLog) _then) = _$SymptomLogCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeFromJson: false, includeToJson: false) String id,@TimestampConverterRequired() DateTime timestamp,@JsonKey(fromJson: _symFromJson, toJson: _symToJson) Map<SymptomName, int> symptoms, String? notes, String? correctsEntryId
});




}
/// @nodoc
class _$SymptomLogCopyWithImpl<$Res>
    implements $SymptomLogCopyWith<$Res> {
  _$SymptomLogCopyWithImpl(this._self, this._then);

  final SymptomLog _self;
  final $Res Function(SymptomLog) _then;

/// Create a copy of SymptomLog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? timestamp = null,Object? symptoms = null,Object? notes = freezed,Object? correctsEntryId = freezed,}) {
  return _then(SymptomLog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,symptoms: null == symptoms ? _self.symptoms : symptoms // ignore: cast_nullable_to_non_nullable
as Map<SymptomName, int>,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,correctsEntryId: freezed == correctsEntryId ? _self.correctsEntryId : correctsEntryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SymptomLog].
extension SymptomLogPatterns on SymptomLog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SymptomLog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SymptomLog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SymptomLog value)  $default,){
final _that = this;
switch (_that) {
case _SymptomLog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SymptomLog value)?  $default,){
final _that = this;
switch (_that) {
case _SymptomLog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeFromJson: false, includeToJson: false)  String id, @TimestampConverterRequired()  DateTime timestamp, @JsonKey(fromJson: _symFromJson, toJson: _symToJson)  Map<SymptomName, int> symptoms,  String? notes,  String? correctsEntryId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SymptomLog() when $default != null:
return $default(_that.id,_that.timestamp,_that.symptoms,_that.notes,_that.correctsEntryId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeFromJson: false, includeToJson: false)  String id, @TimestampConverterRequired()  DateTime timestamp, @JsonKey(fromJson: _symFromJson, toJson: _symToJson)  Map<SymptomName, int> symptoms,  String? notes,  String? correctsEntryId)  $default,) {final _that = this;
switch (_that) {
case _SymptomLog():
return $default(_that.id,_that.timestamp,_that.symptoms,_that.notes,_that.correctsEntryId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeFromJson: false, includeToJson: false)  String id, @TimestampConverterRequired()  DateTime timestamp, @JsonKey(fromJson: _symFromJson, toJson: _symToJson)  Map<SymptomName, int> symptoms,  String? notes,  String? correctsEntryId)?  $default,) {final _that = this;
switch (_that) {
case _SymptomLog() when $default != null:
return $default(_that.id,_that.timestamp,_that.symptoms,_that.notes,_that.correctsEntryId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SymptomLog implements SymptomLog {
  const _SymptomLog({@JsonKey(includeFromJson: false, includeToJson: false) this.id = '', @TimestampConverterRequired() required this.timestamp, @JsonKey(fromJson: _symFromJson, toJson: _symToJson) required  Map<SymptomName, int> symptoms, this.notes, this.correctsEntryId}): _symptoms = symptoms;
  factory _SymptomLog.fromJson(Map<String, dynamic> json) => _$SymptomLogFromJson(json);

@override@JsonKey(includeFromJson: false, includeToJson: false) final  String id;
@override@TimestampConverterRequired() final  DateTime timestamp;
 final  Map<SymptomName, int> _symptoms;
@override@JsonKey(fromJson: _symFromJson, toJson: _symToJson) Map<SymptomName, int> get symptoms {
  if (_symptoms is EqualUnmodifiableMapView) return _symptoms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_symptoms);
}

@override final  String? notes;
@override final  String? correctsEntryId;

/// Create a copy of SymptomLog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SymptomLogCopyWith<_SymptomLog> get copyWith => __$SymptomLogCopyWithImpl<_SymptomLog>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SymptomLogToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SymptomLog&&(identical(other.id, id) || other.id == id)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&const DeepCollectionEquality().equals(other.symptoms, _symptoms)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.correctsEntryId, correctsEntryId) || other.correctsEntryId == correctsEntryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,timestamp,const DeepCollectionEquality().hash(_symptoms),notes,correctsEntryId);
}

@override
String toString() {
    return 'SymptomLog(id: $id, timestamp: $timestamp, symptoms: $symptoms, notes: $notes, correctsEntryId: $correctsEntryId)';
}


}

/// @nodoc
abstract mixin class _$SymptomLogCopyWith<$Res> implements $SymptomLogCopyWith<$Res> {
  factory _$SymptomLogCopyWith(_SymptomLog value, $Res Function(_SymptomLog) _then) = __$SymptomLogCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeFromJson: false, includeToJson: false) String id,@TimestampConverterRequired() DateTime timestamp,@JsonKey(fromJson: _symFromJson, toJson: _symToJson) Map<SymptomName, int> symptoms, String? notes, String? correctsEntryId
});




}
/// @nodoc
class __$SymptomLogCopyWithImpl<$Res>
    implements _$SymptomLogCopyWith<$Res> {
  __$SymptomLogCopyWithImpl(this._self, this._then);

  final _SymptomLog _self;
  final $Res Function(_SymptomLog) _then;

/// Create a copy of SymptomLog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? timestamp = null,Object? symptoms = null,Object? notes = freezed,Object? correctsEntryId = freezed,}) {
  return _then(_SymptomLog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,symptoms: null == symptoms ? _self._symptoms : symptoms // ignore: cast_nullable_to_non_nullable
as Map<SymptomName, int>,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,correctsEntryId: freezed == correctsEntryId ? _self.correctsEntryId : correctsEntryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
