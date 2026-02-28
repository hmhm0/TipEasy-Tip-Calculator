import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'src/app.dart';

void main() {
  // 1. Global Error Handling
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    // Add custom error reporting here (e.g., Firebase Crashlytics)
    debugPrint('Flutter Error: ${details.exception}');
  };

  PlatformDispatcher.instance.onError = (error, stack) {
    // Handle async errors
    debugPrint('Platform Error: $error');
    return true;
  };

  WidgetsFlutterBinding.ensureInitialized();

  runApp(const ProviderScope(child: TipEasyApp()));

  // 2. Performance: Initialize AdMob post-first-frame
  WidgetsBinding.instance.addPostFrameCallback((_) {
    MobileAds.instance.initialize();
  });
}
