import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';
import 'timestamp_converter.dart';

part 'activity_entry.freezed.dart';
part 'activity_entry.g.dart';

@freezed
abstract class ActivityEntry with _$ActivityEntry {
  const factory ActivityEntry({
    @JsonKey(includeFromJson: false, includeToJson: false) @Default('') String id,
    @TimestampConverterRequired() required DateTime timestamp,
    @JsonKey(fromJson: _typeFromJson, toJson: _typeToJson)
    required ActivityType activityType,
    int? durationMinutes,
    @JsonKey(fromJson: _effectFromJson, toJson: _effectToJson)
    required EffectOnSymptoms effectOnSymptoms,
    String? notes,
    String? correctsEntryId,
  }) = _ActivityEntry;

  factory ActivityEntry.fromJson(Map<String, dynamic> json) => _$ActivityEntryFromJson(json);
}

ActivityType _typeFromJson(String j) => ActivityType.fromWire(j);
String _typeToJson(ActivityType v) => v.wire;

EffectOnSymptoms _effectFromJson(String j) => EffectOnSymptoms.fromWire(j);
String _effectToJson(EffectOnSymptoms v) => v.wire;
