import 'package:flutter_riverpod/flutter_riverpod.dart';

class SelectedMedia {
  final Uri uri;              // content://... lub file://...
  final String? displayName;  // nazwa do UI
  final Duration? duration;   // uzupełnimy później

  SelectedMedia({
    required this.uri,
    this.displayName,
    this.duration,
  });
}

final selectedMediaProvider = StateProvider<SelectedMedia?>((ref) => null);
