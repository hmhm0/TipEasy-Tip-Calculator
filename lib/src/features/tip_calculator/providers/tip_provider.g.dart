// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tip_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(prefs)
final prefsProvider = PrefsProvider._();

final class PrefsProvider
    extends
        $FunctionalProvider<
          AsyncValue<SharedPreferences>,
          SharedPreferences,
          FutureOr<SharedPreferences>
        >
    with
        $FutureModifier<SharedPreferences>,
        $FutureProvider<SharedPreferences> {
  PrefsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'prefsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$prefsHash();

  @$internal
  @override
  $FutureProviderElement<SharedPreferences> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SharedPreferences> create(Ref ref) {
    return prefs(ref);
  }
}

String _$prefsHash() => r'72c810c81ec4e71574d451a1a915ba427ad6af98';

@ProviderFor(calculationService)
final calculationServiceProvider = CalculationServiceProvider._();

final class CalculationServiceProvider
    extends
        $FunctionalProvider<
          CalculationService,
          CalculationService,
          CalculationService
        >
    with $Provider<CalculationService> {
  CalculationServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calculationServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calculationServiceHash();

  @$internal
  @override
  $ProviderElement<CalculationService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CalculationService create(Ref ref) {
    return calculationService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CalculationService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CalculationService>(value),
    );
  }
}

String _$calculationServiceHash() =>
    r'28d708b7e7c5ac4bc081a3d2148abde910c31cb7';

@ProviderFor(tipPresets)
final tipPresetsProvider = TipPresetsProvider._();

final class TipPresetsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<double>>,
          List<double>,
          FutureOr<List<double>>
        >
    with $FutureModifier<List<double>>, $FutureProvider<List<double>> {
  TipPresetsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tipPresetsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tipPresetsHash();

  @$internal
  @override
  $FutureProviderElement<List<double>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<double>> create(Ref ref) {
    return tipPresets(ref);
  }
}

String _$tipPresetsHash() => r'7fbc42f93290e2eb1aeabe9b077c9979f6a516af';

@ProviderFor(TipNotifier)
final tipProvider = TipNotifierProvider._();

final class TipNotifierProvider
    extends $NotifierProvider<TipNotifier, TipCalculation> {
  TipNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tipProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tipNotifierHash();

  @$internal
  @override
  TipNotifier create() => TipNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TipCalculation value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TipCalculation>(value),
    );
  }
}

String _$tipNotifierHash() => r'900cbd9f7dd7ede0e08c17a1fa57ffcbf5c2f8d0';

abstract class _$TipNotifier extends $Notifier<TipCalculation> {
  TipCalculation build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<TipCalculation, TipCalculation>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TipCalculation, TipCalculation>,
              TipCalculation,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(history)
final historyProvider = HistoryProvider._();

final class HistoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<TipCalculation>>,
          List<TipCalculation>,
          FutureOr<List<TipCalculation>>
        >
    with
        $FutureModifier<List<TipCalculation>>,
        $FutureProvider<List<TipCalculation>> {
  HistoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'historyProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$historyHash();

  @$internal
  @override
  $FutureProviderElement<List<TipCalculation>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<TipCalculation>> create(Ref ref) {
    return history(ref);
  }
}

String _$historyHash() => r'a9d5b34f8239a834824c65ca4d746cdc8a66ad5b';
