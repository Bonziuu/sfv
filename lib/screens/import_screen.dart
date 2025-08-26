import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/selected_media.dart';
import 'package:firebase_analytics/firebase_analytics.dart';

class ImportScreen extends ConsumerWidget {
  const ImportScreen({super.key});

  Future<void> _pickVideo(BuildContext context, WidgetRef ref) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['mp4', 'mov', 'm4v', 'webm', 'mkv'],
      allowMultiple: false,
      withData: false,
    );

    if (result == null) return;

    final f = result.files.single;

    Uri uri;
    if (f.path == null) {
      // W praktyce na Androidzie z SAF zwykle jest ścieżka content://
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nie udało się uzyskać ścieżki do pliku.')),
      );
      return;
    }

    // Może być zwykła ścieżka ("D:/..."), lub content URI ("content://...")
    final raw = f.path!;
    if (raw.startsWith('content://')) {
      uri = Uri.parse(raw);
    } else if (raw.startsWith('file://')) {
      uri = Uri.parse(raw);
    } else {
      uri = Uri.file(raw);
    }

    ref.read(selectedMediaProvider.notifier).state =
        SelectedMedia(uri: uri, displayName: f.name);

    // Prosty event analityczny
    await FirebaseAnalytics.instance.logEvent(
      name: 'import_completed',
      parameters: {'name': f.name ?? 'unknown'},
    );

    if (context.mounted) {
      context.go('/edit');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('SFV — Import')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Wybierz wideo, które chcesz otworzyć',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () => _pickVideo(context, ref),
                icon: const Icon(Icons.video_file),
                label: const Text('Wybierz wideo'),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Import audio – wkrótce'),
                    ),
                  );
                },
                child: const Text('Masz tylko audio? (wkrótce)'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
