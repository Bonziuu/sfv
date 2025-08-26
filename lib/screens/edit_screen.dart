import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player/video_player.dart';
import '../providers/selected_media.dart';
import 'package:firebase_analytics/firebase_analytics.dart';

class EditScreen extends ConsumerStatefulWidget {
  const EditScreen({super.key});

  @override
  ConsumerState<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends ConsumerState<EditScreen> {
  VideoPlayerController? _controller;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _initPlayer();
  }

  Future<void> _initPlayer() async {
    final media = ref.read(selectedMediaProvider);
    if (media == null) {
      setState(() => _loading = false);
      return;
    }

    try {
      if (media.uri.scheme == 'content') {
        _controller = VideoPlayerController.contentUri(media.uri);
      } else {
        _controller = VideoPlayerController.file(File.fromUri(media.uri));
      }

      await _controller!.initialize();
      await _controller!.setLooping(true);
      await _controller!.play();

      await FirebaseAnalytics.instance.logEvent(
        name: 'edit_opened',
        parameters: {'file': media.displayName ?? media.uri.toString()},
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Nie udało się wczytać wideo: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final media = ref.watch(selectedMediaProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(media?.displayName ?? 'Edycja'),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Wyślij do transkrypcji — wkrótce')),
              );
            },
            icon: const Icon(Icons.subtitles),
            tooltip: 'Wyślij do transkrypcji',
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : media == null
              ? const Center(child: Text('Nie wybrano pliku'))
              : Column(
                  children: [
                    if (_controller != null && _controller!.value.isInitialized)
                      AspectRatio(
                        aspectRatio: _controller!.value.aspectRatio,
                        child: VideoPlayer(_controller!),
                      )
                    else
                      const Padding(
                        padding: EdgeInsets.all(24),
                        child: Text('Brak podglądu wideo'),
                      ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      children: [
                        FilledButton.icon(
                          onPressed: () {
                            if (_controller == null) return;
                            _controller!.value.isPlaying
                                ? _controller!.pause()
                                : _controller!.play();
                            setState(() {});
                          },
                          icon: Icon(
                            _controller?.value.isPlaying == true
                                ? Icons.pause
                                : Icons.play_arrow,
                          ),
                          label: Text(
                            _controller?.value.isPlaying == true
                                ? 'Pauza'
                                : 'Odtwarzaj',
                          ),
                        ),
                        OutlinedButton.icon(
                          onPressed: () {
                            ref.read(selectedMediaProvider.notifier).state = null;
                            Navigator.of(context).pop();
                          },
                          icon: const Icon(Icons.undo),
                          label: const Text('Wybierz inny plik'),
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Tu będzie edycja segmentów (timeline) – wkrótce',
                          style: TextStyle(fontStyle: FontStyle.italic),
                        ),
                      ),
                    ),
                  ],
                ),
    );
  }
}
