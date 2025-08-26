import 'package:flutter_riverpod/flutter_riverpod.dart';

class CaptionSegment {
  final String id;
  final String text;
  final Duration start;
  final Duration end;
  const CaptionSegment({required this.id, required this.text, required this.start, required this.end});
}

class CaptionsNotifier extends Notifier<List<CaptionSegment>> {
  @override
  List<CaptionSegment> build() => [];

  void clear() => state = [];

  void generateMock(Duration total) {
    // 5 segmentów równych długością
    final count = 5;
    final seg = total.inMilliseconds ~/ count;
    final generated = List.generate(count, (i) {
      final start = Duration(milliseconds: i * seg);
      final end = Duration(milliseconds: (i + 1) * seg);
      return CaptionSegment(
        id: DateTime.now().microsecondsSinceEpoch.toString() + '_$i',
        text: 'Przykładowy tekst ${i + 1}',
        start: start,
        end: end,
      );
    });
    state = generated;
  }
}

final captionsProvider = NotifierProvider<CaptionsNotifier, List<CaptionSegment>>(CaptionsNotifier.new);
