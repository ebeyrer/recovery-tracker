import 'dart:typed_data';
import 'package:equatable/equatable.dart';

import '../../repositories/pdf_repository.dart';

class ExportState extends Equatable {
  final DateTime from;
  final DateTime to;
  final PdfSections sections;
  final bool generating;
  final Uint8List? bytes;
  final String? errorMessage;
  const ExportState({
    required this.from, required this.to,
    this.sections = const PdfSections(),
    this.generating = false, this.bytes, this.errorMessage,
  });

  ExportState copyWith({
    DateTime? from, DateTime? to, PdfSections? sections,
    bool? generating, Uint8List? bytes, String? errorMessage,
  }) => ExportState(
    from: from ?? this.from,
    to: to ?? this.to,
    sections: sections ?? this.sections,
    generating: generating ?? this.generating,
    bytes: bytes ?? this.bytes,
    errorMessage: errorMessage,
  );

  @override List<Object?> get props => [from, to, sections, generating, bytes?.length, errorMessage];
}
