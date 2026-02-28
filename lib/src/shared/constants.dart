class AppConstants {
  // --- AdMob IDs ---
  // RELEASE_STEP: Replace with your actual IDs from AdMob console
  static const String admobAppIdAndroid =
      'ca-app-pub-3940256099942544~3347511713';
  static const String admobBannerIdAndroid =
      'ca-app-pub-3940256099942544/6300978111';

  // --- In-App Purchase IDs ---
  // RELEASE_STEP: Replace with your actual Product ID from Google Play Console
  static const String premiumProductId = 'remove_ads';

  // --- Default Tip Layout ---
  static const List<double> defaultTipPresets = [10.0, 15.0, 18.0, 20.0, 25.0];
  static const double maxTipPercentage = 50.0;
  static const int maxSplitCount = 20;

  // --- Persistence Keys ---
  static const String keyHistory = 'calculation_history';
  static const String keyPresets = 'tip_presets';
  static const String keyIsPremium = 'is_premium_user';

  // --- Design Tokens ---
  static const double defaultPadding = 16.0;
  static const double cardBorderRadius = 24.0;
}
