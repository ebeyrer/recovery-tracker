// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'check_in.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CheckIn {

@JsonKey(includeFromJson: false, includeToJson: false) String get id;@TimestampConverterRequired() DateTime get timestamp;@JsonKey(fromJson: _periodFromJson, toJson: _periodToJson) CheckInPeriod get period; String get dateLocal; int get overallFeel; double? get sleepHours; int? get sleepQuality; int get mood; String? get notes; String? get correctsEntryId;
/// Create a copy of CheckIn
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckInCopyWith<CheckIn> get copyWith => _$CheckInCopyWithImpl<CheckIn>(this as CheckIn, _$identity);

  /// Serializes this CheckIn to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CheckIn;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckIn&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp)&&(identical(other.period, _this.period) || other.period == _this.period)&&(identical(other.dateLocal, _this.dateLocal) || other.dateLocal == _this.dateLocal)&&(identical(other.overallFeel, _this.overallFeel) || other.overallFeel == _this.overallFeel)&&(identical(other.sleepHours, _this.sleepHours) || other.sleepHours == _this.sleepHours)&&(identical(other.sleepQuality, _this.sleepQuality) || other.sleepQuality == _this.sleepQuality)&&(identical(other.mood, _this.mood) || other.mood == _this.mood)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.correctsEntryId, _this.correctsEntryId) || other.correctsEntryId == _this.correctsEntryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CheckIn;
  return Object.hash(runtimeType,_this.id,_this.timestamp,_this.period,_this.dateLocal,_this.overallFeel,_this.sleepHours,_this.sleepQuality,_this.mood,_this.notes,_this.correctsEntryId);
}

@override
String toString() {
  final _this = this as CheckIn;
  return 'CheckIn(id: ${_this.id}, timestamp: ${_this.timestamp}, period: ${_this.period}, dateLocal: ${_this.dateLocal}, overallFeel: ${_this.overallFeel}, sleepHours: ${_this.sleepHours}, sleepQuality: ${_this.sleepQuality}, mood: ${_this.mood}, notes: ${_this.notes}, correctsEntryId: ${_this.correctsEntryId})';
}


}

/// @nodoc
abstract mixin class $CheckInCopyWith<$Res>  {
  factory $CheckInCopyWith(CheckIn value, $Res Function(CheckIn) _then) = _$CheckInCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeFromJson: false, includeToJson: false) String id,@TimestampConverterRequired() DateTime timestamp,@JsonKey(fromJson: _periodFromJson, toJson: _periodToJson) CheckInPeriod period, String dateLocal, int overallFeel, double? sleepHours, int? sleepQuality, int mood, String? notes, String? correctsEntryId
});




}
/// @nodoc
class _$CheckInCopyWithImpl<$Res>
    implements $CheckInCopyWith<$Res> {
  _$CheckInCopyWithImpl(this._self, this._then);

  final CheckIn _self;
  final $Res Function(CheckIn) _then;

/// Create a copy of CheckIn
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? timestamp = null,Object? period = null,Object? dateLocal = null,Object? overallFeel = null,Object? sleepHours = freezed,Object? sleepQuality = freezed,Object? mood = null,Object? notes = freezed,Object? correctsEntryId = freezed,}) {
  return _then(CheckIn(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as CheckInPeriod,dateLocal: null == dateLocal ? _self.dateLocal : dateLocal // ignore: cast_nullable_to_non_nullable
as String,overallFeel: null == overallFeel ? _self.overallFeel : overallFeel // ignore: cast_nullable_to_non_nullable
as int,sleepHours: freezed == sleepHours ? _self.sleepHours : sleepHours // ignore: cast_nullable_to_non_nullable
as double?,sleepQuality: freezed == sleepQuality ? _self.sleepQuality : sleepQuality // ignore: cast_nullable_to_non_nullable
as int?,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as int,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,correctsEntryId: freezed == correctsEntryId ? _self.correctsEntryId : correctsEntryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CheckIn].
extension CheckInPatterns on CheckIn {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckIn value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckIn() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckIn value)  $default,){
final _that = this;
switch (_that) {
case _CheckIn():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckIn value)?  $default,){
final _that = this;
switch (_that) {
case _CheckIn() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeFromJson: false, includeToJson: false)  String id, @TimestampConverterRequired()  DateTime timestamp, @JsonKey(fromJson: _periodFromJson, toJson: _periodToJson)  CheckInPeriod period,  String dateLocal,  int overallFeel,  double? sleepHours,  int? sleepQuality,  int mood,  String? notes,  String? correctsEntryId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckIn() when $default != null:
return $default(_that.id,_that.timestamp,_that.period,_that.dateLocal,_that.overallFeel,_that.sleepHours,_that.sleepQuality,_that.mood,_that.notes,_that.correctsEntryId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeFromJson: false, includeToJson: false)  String id, @TimestampConverterRequired()  DateTime timestamp, @JsonKey(fromJson: _periodFromJson, toJson: _periodToJson)  CheckInPeriod period,  String dateLocal,  int overallFeel,  double? sleepHours,  int? sleepQuality,  int mood,  String? notes,  String? correctsEntryId)  $default,) {final _that = this;
switch (_that) {
case _CheckIn():
return $default(_that.id,_that.timestamp,_that.period,_that.dateLocal,_that.overallFeel,_that.sleepHours,_that.sleepQuality,_that.mood,_that.notes,_that.correctsEntryId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeFromJson: false, includeToJson: false)  String id, @TimestampConverterRequired()  DateTime timestamp, @JsonKey(fromJson: _periodFromJson, toJson: _periodToJson)  CheckInPeriod period,  String dateLocal,  int overallFeel,  double? sleepHours,  int? sleepQuality,  int mood,  String? notes,  String? correctsEntryId)?  $default,) {final _that = this;
switch (_that) {
case _CheckIn() when $default != null:
return $default(_that.id,_that.timestamp,_that.period,_that.dateLocal,_that.overallFeel,_that.sleepHours,_that.sleepQuality,_that.mood,_that.notes,_that.correctsEntryId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CheckIn extends CheckIn {
  const _CheckIn({@JsonKey(includeFromJson: false, includeToJson: false) this.id = '', @TimestampConverterRequired() required this.timestamp, @JsonKey(fromJson: _periodFromJson, toJson: _periodToJson) required this.period, required this.dateLocal, required this.overallFeel, this.sleepHours, this.sleepQuality, required this.mood, this.notes, this.correctsEntryId}): super._();
  factory _CheckIn.fromJson(Map<String, dynamic> json) => _$CheckInFromJson(json);

@override@JsonKey(includeFromJson: false, includeToJson: false) final  String id;
@override@TimestampConverterRequired() final  DateTime timestamp;
@override@JsonKey(fromJson: _periodFromJson, toJson: _periodToJson) final  CheckInPeriod period;
@override final  String dateLocal;
@override final  int overallFeel;
@override final  double? sleepHours;
@override final  int? sleepQuality;
@override final  int mood;
@override final  String? notes;
@override final  String? correctsEntryId;

/// Create a copy of CheckIn
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckInCopyWith<_CheckIn> get copyWith => __$CheckInCopyWithImpl<_CheckIn>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CheckInToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckIn&&(identical(other.id, id) || other.id == id)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.period, period) || other.period == period)&&(identical(other.dateLocal, dateLocal) || other.dateLocal == dateLocal)&&(identical(other.overallFeel, overallFeel) || other.overallFeel == overallFeel)&&(identical(other.sleepHours, sleepHours) || other.sleepHours == sleepHours)&&(identical(other.sleepQuality, sleepQuality) || other.sleepQuality == sleepQuality)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.correctsEntryId, correctsEntryId) || other.correctsEntryId == correctsEntryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,timestamp,period,dateLocal,overallFeel,sleepHours,sleepQuality,mood,notes,correctsEntryId);
}

@override
String toString() {
    return 'CheckIn(id: $id, timestamp: $timestamp, period: $period, dateLocal: $dateLocal, overallFeel: $overallFeel, sleepHours: $sleepHours, sleepQuality: $sleepQuality, mood: $mood, notes: $notes, correctsEntryId: $correctsEntryId)';
}


}

/// @nodoc
abstract mixin class _$CheckInCopyWith<$Res> implements $CheckInCopyWith<$Res> {
  factory _$CheckInCopyWith(_CheckIn value, $Res Function(_CheckIn) _then) = __$CheckInCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeFromJson: false, includeToJson: false) String id,@TimestampConverterRequired() DateTime timestamp,@JsonKey(fromJson: _periodFromJson, toJson: _periodToJson) CheckInPeriod period, String dateLocal, int overallFeel, double? sleepHours, int? sleepQuality, int mood, String? notes, String? correctsEntryId
});




}
/// @nodoc
class __$CheckInCopyWithImpl<$Res>
    implements _$CheckInCopyWith<$Res> {
  __$CheckInCopyWithImpl(this._self, this._then);

  final _CheckIn _self;
  final $Res Function(_CheckIn) _then;

/// Create a copy of CheckIn
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? timestamp = null,Object? period = null,Object? dateLocal = null,Object? overallFeel = null,Object? sleepHours = freezed,Object? sleepQuality = freezed,Object? mood = null,Object? notes = freezed,Object? correctsEntryId = freezed,}) {
  return _then(_CheckIn(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as CheckInPeriod,dateLocal: null == dateLocal ? _self.dateLocal : dateLocal // ignore: cast_nullable_to_non_nullable
as String,overallFeel: null == overallFeel ? _self.overallFeel : overallFeel // ignore: cast_nullable_to_non_nullable
as int,sleepHours: freezed == sleepHours ? _self.sleepHours : sleepHours // ignore: cast_nullable_to_non_nullable
as double?,sleepQuality: freezed == sleepQuality ? _self.sleepQuality : sleepQuality // ignore: cast_nullable_to_non_nullable
as int?,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as int,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,correctsEntryId: freezed == correctsEntryId ? _self.correctsEntryId : correctsEntryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
