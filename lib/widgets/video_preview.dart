import 'dart:io';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoPreview extends StatefulWidget {
  final String path;
  const VideoPreview({super.key, required this.path});

  @override
  State<VideoPreview> createState() => _VideoPreviewState();
}

class _VideoPreviewState extends State<VideoPreview> {
  VideoPlayerController? _controller;
  Future<void>? _init;

  @override
  void initState() {
    super.initState();
    _createController();
  }

  @override
  void didUpdateWidget(covariant VideoPreview oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.path != widget.path) {
      _disposeController();
      _createController();
    }
  }

  void _createController() {
    _controller = VideoPlayerController.file(File(widget.path));
    _init = _controller!.initialize().then((_) {
      if (mounted) setState(() {});
    });
  }

  void _disposeController() {
    _controller?.pause();
    _controller?.dispose();
    _controller = null;
  }

  @override
  void dispose() {
    _disposeController();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _init,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const SizedBox(height: 200, child: Center(child: CircularProgressIndicator()));
        }
        final ratio = _controller!.value.aspectRatio == 0 ? 16 / 9 : _controller!.value.aspectRatio;
        return Column(
          children: [
            AspectRatio(
              aspectRatio: ratio,
              child: VideoPlayer(_controller!),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () => _controller!.value.isPlaying ? _controller!.pause() : _controller!.play(),
                  child: Text(_controller!.value.isPlaying ? 'Pauza' : 'Odtwarzaj'),
                ),
                const SizedBox(width: 12),
                Text(_fmt(_controller!.value.position) + ' / ' + _fmt(_controller!.value.duration)),
              ],
            ),
          ],
        );
      },
    );
  }

  String _fmt(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(d.inMinutes % 60)}:${two(d.inSeconds % 60)}';
  }
}
