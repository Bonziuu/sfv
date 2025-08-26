class CaptionSegment {
final String text;
final int startMs;
final int endMs;
final String styleId; // np. "minimal", "karaoke"


CaptionSegment({
required this.text,
required this.startMs,
required this.endMs,
this.styleId = 'minimal',
});
}