import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';
import 'timestamp_converter.dart';

part 'pain_entry.freezed.dart';
part 'pain_entry.g.dart';

@freezed
abstract class PainEntry with _$PainEntry {
  const factory PainEntry({
    @JsonKey(includeFromJson: false, includeToJson: false) @Default('') String id,
    @TimestampConverterRequired() required DateTime timestamp,
    required int score,
    @JsonKey(fromJson: _locsFromJson, toJson: _locsToJson)
    required List<PainLocation> locations,
    @JsonKey(fromJson: _qualFromJson, toJson: _qualToJson)
    required PainQuality quality,
    String? notes,
    @JsonKey(fromJson: _trigFromJson, toJson: _trigToJson)
    List<ActivityType>? triggers,
    String? relievedBy,
    String? correctsEntryId,
  }) = _PainEntry;

  factory PainEntry.fromJson(Map<String, dynamic> json) => _$PainEntryFromJson(json);
}

List<PainLocation> _locsFromJson(List<dynamic> j) =>
    j.map((s) => PainLocation.fromWire(s as String)).toList();
List<String> _locsToJson(List<PainLocation> v) => v.map((e) => e.wire).toList();

PainQuality _qualFromJson(String j) => PainQuality.fromWire(j);
String _qualToJson(PainQuality v) => v.wire;

List<ActivityType>? _trigFromJson(List<dynamic>? j) =>
    j?.map((s) => ActivityType.fromWire(s as String)).toList();
List<String>? _trigToJson(List<ActivityType>? v) => v?.map((e) => e.wire).toList();
