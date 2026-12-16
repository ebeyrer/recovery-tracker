// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pain_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PainEntry _$PainEntryFromJson(Map<String, dynamic> json) => _PainEntry(
  timestamp: const TimestampConverterRequired().fromJson(
    json['timestamp'] as Timestamp,
  ),
  score: (json['score'] as num).toInt(),
  locations: _locsFromJson(json['locations'] as List),
  quality: _qualFromJson(json['quality'] as String),
  notes: json['notes'] as String?,
  triggers: _trigFromJson(json['triggers'] as List?),
  relievedBy: json['relievedBy'] as String?,
  correctsEntryId: json['correctsEntryId'] as String?,
);

Map<String, dynamic> _$PainEntryToJson(
  _PainEntry instance,
) => <String, dynamic>{
  'timestamp': const TimestampConverterRequired().toJson(instance.timestamp),
  'score': instance.score,
  'locations': _locsToJson(instance.locations),
  'quality': _qualToJson(instance.quality),
  'notes': instance.notes,
  'triggers': _trigToJson(instance.triggers),
  'relievedBy': instance.relievedBy,
  'correctsEntryId': instance.correctsEntryId,
};
