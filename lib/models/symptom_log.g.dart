// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'symptom_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SymptomLogImpl _$$SymptomLogImplFromJson(Map<String, dynamic> json) =>
    _$SymptomLogImpl(
      timestamp: const TimestampConverterRequired()
          .fromJson(json['timestamp'] as Timestamp),
      symptoms: _symFromJson(json['symptoms'] as Map<String, dynamic>),
      notes: json['notes'] as String?,
      correctsEntryId: json['correctsEntryId'] as String?,
    );

Map<String, dynamic> _$$SymptomLogImplToJson(_$SymptomLogImpl instance) =>
    <String, dynamic>{
      'timestamp':
          const TimestampConverterRequired().toJson(instance.timestamp),
      'symptoms': _symToJson(instance.symptoms),
      'notes': instance.notes,
      'correctsEntryId': instance.correctsEntryId,
    };
