import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/result.dart';
import '../../repositories/entries_repository.dart';
import '../../repositories/pdf_repository.dart';
import '../../repositories/user_repository.dart';
import 'export_state.dart';

class ExportCubit extends Cubit<ExportState> {
  ExportCubit({
    required this.uid, required UserRepository users,
    required EntriesRepository entries, required PdfRepository pdf,
  }) : _users = users, _entries = entries, _pdf = pdf,
       super(ExportState(
         from: DateTime.now().subtract(const Duration(days: 30)),
         to: DateTime.now(),
       ));
  final String uid;
  final UserRepository _users;
  final EntriesRepository _entries;
  final PdfRepository _pdf;

  void setFrom(DateTime d) => emit(state.copyWith(from: d, bytes: null));
  void setTo(DateTime d) => emit(state.copyWith(to: d, bytes: null));
  void setSections(PdfSections s) => emit(state.copyWith(sections: s, bytes: null));

  Future<void> generate() async {
    emit(state.copyWith(generating: true, errorMessage: null, bytes: null));
    try {
      final pres = await _users.getProfile(uid);
      final profile = pres.valueOrNull;
      if (profile == null) {
        emit(state.copyWith(generating: false, errorMessage: 'Profile missing'));
        return;
      }
      final since = state.from.toUtc();
      final pain = await _entries.listPainSince(uid, since);
      final sym = await _entries.listSymptomsSince(uid, since);
      final ci = await _entries.listCheckInsSince(uid, since);
      final act = await _entries.listActivitiesSince(uid, since);
      bool inRange(DateTime t) => !t.isAfter(state.to);
      final bytes = await _pdf.build(
        profile: profile, from: state.from, to: state.to,
        pain: pain.valueOrNull!.where((p) => inRange(p.timestamp)).toList(),
        symptoms: sym.valueOrNull!.where((s) => inRange(s.timestamp)).toList(),
        checkIns: ci.valueOrNull!.where((c) => inRange(c.timestamp)).toList(),
        activities: act.valueOrNull!.where((a) => inRange(a.timestamp)).toList(),
        sections: state.sections,
      );
      emit(state.copyWith(generating: false, bytes: bytes));
    } catch (e) {
      emit(state.copyWith(generating: false, errorMessage: e.toString()));
    }
  }
}
