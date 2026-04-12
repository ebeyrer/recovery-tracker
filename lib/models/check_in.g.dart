// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'check_in.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CheckInImpl _$$CheckInImplFromJson(Map<String, dynamic> json) =>
    _$CheckInImpl(
      timestamp: const TimestampConverterRequired()
          .fromJson(json['timestamp'] as Timestamp),
      period: _periodFromJson(json['period'] as String),
      dateLocal: json['dateLocal'] as String,
      overallFeel: (json['overallFeel'] as num).toInt(),
      sleepHours: (json['sleepHours'] as num?)?.toDouble(),
      sleepQuality: (json['sleepQuality'] as num?)?.toInt(),
      mood: (json['mood'] as num).toInt(),
      notes: json['notes'] as String?,
      correctsEntryId: json['correctsEntryId'] as String?,
    );

Map<String, dynamic> _$$CheckInImplToJson(_$CheckInImpl instance) =>
    <String, dynamic>{
      'timestamp':
          const TimestampConverterRequired().toJson(instance.timestamp),
      'period': _periodToJson(instance.period),
      'dateLocal': instance.dateLocal,
      'overallFeel': instance.overallFeel,
      'sleepHours': instance.sleepHours,
      'sleepQuality': instance.sleepQuality,
      'mood': instance.mood,
      'notes': instance.notes,
      'correctsEntryId': instance.correctsEntryId,
    };
