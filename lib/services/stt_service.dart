import '../models/caption_segment.dart';


class SttServiceMock {
Future<List<CaptionSegment>> transcribeMock() async {
await Future.delayed(const Duration(seconds: 1));
return [
CaptionSegment(text: 'Witaj w SFV!', startMs: 0, endMs: 1200),
CaptionSegment(text: 'To są przykładowe napisy.', startMs: 1200, endMs: 2600),
CaptionSegment(text: 'Za chwilę przejdziesz do edycji.', startMs: 2600, endMs: 5200),
];
}
}