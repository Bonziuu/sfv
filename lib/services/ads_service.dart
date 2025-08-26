import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';


class AdsService {
AdsService._();
static final instance = AdsService._();


Future<void> init() async {
await MobileAds.instance.initialize();
}


static String get testBannerId => 'ca-app-pub-3940256099942544/6300978111';
}


class BannerAdWidget extends ConsumerStatefulWidget {
const BannerAdWidget({super.key});


@override
ConsumerState<BannerAdWidget> createState() => _BannerAdWidgetState();
}


class _BannerAdWidgetState extends ConsumerState<BannerAdWidget> {
BannerAd? _ad;
bool _loaded = false;


@override
void initState() {
super.initState();
_ad = BannerAd(
adUnitId: AdsService.testBannerId,
size: AdSize.banner,
listener: BannerAdListener(
onAdLoaded: (ad) => setState(() => _loaded = true),
onAdFailedToLoad: (ad, err) {
ad.dispose();
},
),
request: const AdRequest(),
)..load();
}


@override
void dispose() {
_ad?.dispose();
super.dispose();
}


@override
Widget build(BuildContext context) {
if (!_loaded || _ad == null) return const SizedBox(height: 0);
return SizedBox(height: _ad!.size.height.toDouble(), child: AdWidget(ad: _ad!));
}
}