import 'package:firebase_remote_config/firebase_remote_config.dart';


class RemoteConfigService {
RemoteConfigService._();
static final instance = RemoteConfigService._();


final _rc = FirebaseRemoteConfig.instance;


Future<void> init() async {
await _rc.setDefaults({
'free_max_seconds': 60,
'free_weekly_quota': 3,
'watermark_enabled': true,
'export_resolution_free': '720p',
});


await _rc.setConfigSettings(RemoteConfigSettings(
fetchTimeout: const Duration(seconds: 10),
minimumFetchInterval: const Duration(minutes: 0), // dev
));


await _rc.fetchAndActivate();
}


int get freeMaxSeconds => _rc.getInt('free_max_seconds');
int get freeWeeklyQuota => _rc.getInt('free_weekly_quota');
bool get watermarkEnabled => _rc.getBool('watermark_enabled');
String get freeExportRes => _rc.getString('export_resolution_free');
}