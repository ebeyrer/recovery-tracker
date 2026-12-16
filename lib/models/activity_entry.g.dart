// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ActivityEntry _$ActivityEntryFromJson(Map<String, dynamic> json) =>
    _ActivityEntry(
      timestamp: const TimestampConverterRequired().fromJson(
        json['timestamp'] as Timestamp,
      ),
      activityType: _typeFromJson(json['activityType'] as String),
      durationMinutes: (json['durationMinutes'] as num?)?.toInt(),
      effectOnSymptoms: _effectFromJson(json['effectOnSymptoms'] as String),
      notes: json['notes'] as String?,
      correctsEntryId: json['correctsEntryId'] as String?,
    );

Map<String, dynamic> _$ActivityEntryToJson(
  _ActivityEntry instance,
) => <String, dynamic>{
  'timestamp': const TimestampConverterRequired().toJson(instance.timestamp),
  'activityType': _typeToJson(instance.activityType),
  'durationMinutes': instance.durationMinutes,
  'effectOnSymptoms': _effectToJson(instance.effectOnSymptoms),
  'notes': instance.notes,
  'correctsEntryId': instance.correctsEntryId,
};
