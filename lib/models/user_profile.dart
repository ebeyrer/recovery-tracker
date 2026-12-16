import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'timestamp_converter.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

@freezed
abstract class UserProfile with _$UserProfile {
  const factory UserProfile({
    @JsonKey(includeFromJson: false, includeToJson: false) @Default('') String uid,
    required String displayName,
    @TimestampConverterRequired() required DateTime injuryStartDate,
    required String timezone,
    required String amCheckinTime,
    required String pmCheckinTime,
    required bool notificationsEnabled,
    @TimestampConverterRequired() required DateTime createdAt,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) => _$UserProfileFromJson(json);
}
