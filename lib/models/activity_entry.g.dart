// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ActivityEntryImpl _$$ActivityEntryImplFromJson(Map<String, dynamic> json) =>
    _$ActivityEntryImpl(
      timestamp: const TimestampConverterRequired()
          .fromJson(json['timestamp'] as Timestamp),
      activityType: _typeFromJson(json['activityType'] as String),
      durationMinutes: (json['durationMinutes'] as num?)?.toInt(),
      effectOnSymptoms: _effectFromJson(json['effectOnSymptoms'] as String),
      notes: json['notes'] as String?,
      correctsEntryId: json['correctsEntryId'] as String?,
    );

Map<String, dynamic> _$$ActivityEntryImplToJson(_$ActivityEntryImpl instance) =>
    <String, dynamic>{
      'timestamp':
          const TimestampConverterRequired().toJson(instance.timestamp),
      'activityType': _typeToJson(instance.activityType),
      'durationMinutes': instance.durationMinutes,
      'effectOnSymptoms': _effectToJson(instance.effectOnSymptoms),
      'notes': instance.notes,
      'correctsEntryId': instance.correctsEntryId,
    };
