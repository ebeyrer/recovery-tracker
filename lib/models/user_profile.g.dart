// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserProfile _$UserProfileFromJson(Map<String, dynamic> json) => _UserProfile(
  displayName: json['displayName'] as String,
  injuryStartDate: const TimestampConverterRequired().fromJson(
    json['injuryStartDate'] as Timestamp,
  ),
  timezone: json['timezone'] as String,
  amCheckinTime: json['amCheckinTime'] as String,
  pmCheckinTime: json['pmCheckinTime'] as String,
  notificationsEnabled: json['notificationsEnabled'] as bool,
  createdAt: const TimestampConverterRequired().fromJson(
    json['createdAt'] as Timestamp,
  ),
);

Map<String, dynamic> _$UserProfileToJson(
  _UserProfile instance,
) => <String, dynamic>{
  'displayName': instance.displayName,
  'injuryStartDate': const TimestampConverterRequired().toJson(
    instance.injuryStartDate,
  ),
  'timezone': instance.timezone,
  'amCheckinTime': instance.amCheckinTime,
  'pmCheckinTime': instance.pmCheckinTime,
  'notificationsEnabled': instance.notificationsEnabled,
  'createdAt': const TimestampConverterRequired().toJson(instance.createdAt),
};
