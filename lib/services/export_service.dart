/// Export Service — wypalanie napisów w wideo (FFmpeg libass)
/// Użyj pluginu ffmpeg_kit_flutter_full i komendy z filtrem subtitles.
class ExportService {
  Future<void> exportWithHardSubs({
    required String inputVideoPath,
    required String inputSrtPath,
    required String outputPath,
    String forceStyle = "FontName=Inter,FontSize=48,OutlineColour=&H80000000,BorderStyle=3,Outline=2,Shadow=0,PrimaryColour=&H00FFFFFF",
  }) async {
    // TODO: zawołaj FFmpegKit.execute z odpowiednią komendą
    // final cmd = "-i \"$inputVideoPath\" -vf subtitles=\"$inputSrtPath\":force_style=\"$forceStyle\" -c:a copy \"$outputPath\"";
    // await FFmpegKit.execute(cmd);
  }
}
