import 'package:firebase_analytics/firebase_analytics.dart';


class AnalyticsService {
AnalyticsService._();
static final instance = AnalyticsService._();
final _fa = FirebaseAnalytics.instance;


Future<void> logImportStarted() => _fa.logEvent(name: 'import_started');
Future<void> logImportCompleted() => _fa.logEvent(name: 'import_completed');
Future<void> logSttStarted() => _fa.logEvent(name: 'stt_started');
Future<void> logSttCompleted() => _fa.logEvent(name: 'stt_completed');
Future<void> logExportStarted() => _fa.logEvent(name: 'export_started');
Future<void> logExportCompleted() => _fa.logEvent(name: 'export_completed');
}