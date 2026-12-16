import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';
import 'timestamp_converter.dart';

part 'check_in.freezed.dart';
part 'check_in.g.dart';

@freezed
abstract class CheckIn with _$CheckIn {
  const CheckIn._();
  const factory CheckIn({
    @JsonKey(includeFromJson: false, includeToJson: false) @Default('') String id,
    @TimestampConverterRequired() required DateTime timestamp,
    @JsonKey(fromJson: _periodFromJson, toJson: _periodToJson)
    required CheckInPeriod period,
    required String dateLocal,
    required int overallFeel,
    double? sleepHours,
    int? sleepQuality,
    required int mood,
    String? notes,
    String? correctsEntryId,
  }) = _CheckIn;

  factory CheckIn.fromJson(Map<String, dynamic> json) => _$CheckInFromJson(json);

  /// The calendar day this check-in belongs to. [dateLocal] is recorded on
  /// the device when the check-in is made and is what the doc id uses, so it
  /// is authoritative: re-deriving the day from [timestamp] in the device's
  /// current zone would move old check-ins after travel. Falls back to the
  /// timestamp only if [dateLocal] is malformed.
  DateTime get day {
    final m = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(dateLocal);
    if (m == null) {
      final l = timestamp.toLocal();
      return DateTime(l.year, l.month, l.day);
    }
    return DateTime(int.parse(m[1]!), int.parse(m[2]!), int.parse(m[3]!));
  }

  static String buildDocId(String dateLocal, CheckInPeriod period) =>
      '$dateLocal-${period.wire}';
}

CheckInPeriod _periodFromJson(String j) => CheckInPeriod.fromWire(j);
String _periodToJson(CheckInPeriod v) => v.wire;
