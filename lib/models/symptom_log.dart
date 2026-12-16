import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';
import 'timestamp_converter.dart';

part 'symptom_log.freezed.dart';
part 'symptom_log.g.dart';

@freezed
abstract class SymptomLog with _$SymptomLog {
  const factory SymptomLog({
    @JsonKey(includeFromJson: false, includeToJson: false) @Default('') String id,
    @TimestampConverterRequired() required DateTime timestamp,
    @JsonKey(fromJson: _symFromJson, toJson: _symToJson)
    required Map<SymptomName, int> symptoms,
    String? notes,
    String? correctsEntryId,
  }) = _SymptomLog;

  factory SymptomLog.fromJson(Map<String, dynamic> json) => _$SymptomLogFromJson(json);
}

Map<SymptomName, int> _symFromJson(Map<String, dynamic> j) =>
    j.map((k, v) => MapEntry(SymptomName.fromWire(k), v as int));
Map<String, int> _symToJson(Map<SymptomName, int> v) =>
    v.map((k, v) => MapEntry(k.wire, v));
