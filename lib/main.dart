import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:flutter/material.dart';
import 'dart:math';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MobileAds.instance.initialize();
  runApp(LudoLoveApp());
}

class LudoLoveApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LUDO LOVE',
      theme: ThemeData(primarySwatch: Colors.pink),
      home: LudoHome(),
    );
  }
}

class LudoHome extends StatefulWidget {
  @override
  _LudoHomeState createState() => _LudoHomeState();
}

class _LudoHomeState extends State<LudoHome> {
  int dice = 1;
  int playerPos = 0;
  int computerPos = 0;
  String msg = "TAP DICE TO PLAY";
  BannerAd? _bannerAd;
  bool _isBannerLoaded = false;

  @override
  void initState() {
    super.initState();
    _loadBanner();
  }

  void _loadBanner() {
    _bannerAd = BannerAd(
      adUnitId: 'ca-app-pub-3940256099942544/6300978111',
      size: AdSize.banner,
      request: AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          setState(() {
            _isBannerLoaded = true;
          });
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
        },
      ),
    )..load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }
  void rollDice() {
    setState(() {
      dice = Random().nextInt(6) + 1;
      playerPos += dice;
      if (playerPos > 50) playerPos = 50;
      computerPos += Random().nextInt(6) + 1;
      if (computerPos > 50) computerPos = 50;
      if (playerPos >= 50) msg = "YOU WIN!";
      else if (computerPos >= 50) msg = "COMPUTER WIN";
      else msg = "YOU: $playerPos | COMPUTER: $computerPos";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1A0A2E),
      appBar: AppBar(
        title: Text('LUDO LOVE'),
        backgroundColor: Colors.pink,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('LUDO LOVE', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text(msg, style: TextStyle(color: Colors.yellow, fontSize: 20)),
            SizedBox(height: 30),
            Container(
              width: 120, height: 120,
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
              child: Center(child: Text('$dice', style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold))),
            ),
            SizedBox(height: 20),
            Text('YOU: $playerPos / 50', style: TextStyle(color: Colors.white, fontSize: 18)),
            Text('COMPUTER: $computerPos / 50', style: TextStyle(color: Colors.white70, fontSize: 18)),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: rollDice,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.pink, padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15)),
              child: Text('ROLL DICE', style: TextStyle(fontSize: 22)),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: () {}, child: Text('CHAT')),
                SizedBox(width: 10),
                ElevatedButton(onPressed: () {}, child: Text('VIDEO CALL')),
                SizedBox(width: 10),
                ElevatedButton(onPressed: () {}, child: Text('FRIENDS')),
              ],
            ),
              if (_isBannerLoaded && _bannerAd != null)
                Container(
                  alignment: Alignment.center,
                  width: _bannerAd!.size.width.toDouble(),
                  height: _bannerAd!.size.height.toDouble(),
                  child: AdWidget(ad: _bannerAd!),
                ),          ],
        ),
      ),
    );
  }
}