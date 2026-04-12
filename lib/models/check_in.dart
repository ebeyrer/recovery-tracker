import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';
import 'timestamp_converter.dart';

part 'check_in.freezed.dart';
part 'check_in.g.dart';

@freezed
class CheckIn with _$CheckIn {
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

  static String buildDocId(String dateLocal, CheckInPeriod period) =>
      '$dateLocal-${period.wire}';
}

CheckInPeriod _periodFromJson(String j) => CheckInPeriod.fromWire(j);
String _periodToJson(CheckInPeriod v) => v.wire;
