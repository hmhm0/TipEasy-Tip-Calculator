import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tipeasy/src/features/tip_calculator/models/tip_calculation.dart';
import 'package:tipeasy/src/shared/persistence/persistence_service.dart';
import 'package:tipeasy/src/features/tip_calculator/services/calculation_service.dart';

part 'tip_provider.g.dart';

@riverpod
Future<SharedPreferences> prefs(Ref ref) async {
  return await SharedPreferences.getInstance();
}

@riverpod
CalculationService calculationService(Ref ref) {
  return const CalculationService();
}

@riverpod
Future<List<double>> tipPresets(Ref ref) async {
  final p = await ref.watch(prefsProvider.future);
  final service = PersistenceService(p);
  return service.getPresets();
}

@Riverpod(keepAlive: true)
class TipNotifier extends _$TipNotifier {
  Timer? _saveTimer;

  @override
  TipCalculation build() {
    ref.onDispose(() => _saveTimer?.cancel());
    return const TipCalculation();
  }

  void _scheduleAutoSave() {
    _saveTimer?.cancel();
    if (state.billAmount <= 0) return;

    _saveTimer = Timer(const Duration(seconds: 3), () {
      saveToHistory();
    });
  }

  void appendBillDigit(String digit) {
    String currentInput = state.billInput;
    if (digit == '⌫') {
      currentInput = currentInput.length > 1
          ? currentInput.substring(0, currentInput.length - 1)
          : '0';
    } else if (digit == '.') {
      if (!currentInput.contains('.')) currentInput += '.';
    } else {
      if (currentInput == '0') {
        currentInput = digit;
      } else {
        if (!currentInput.contains('.') ||
            currentInput.split('.')[1].length < 2) {
          currentInput += digit;
        }
      }
    }
    state = state.copyWith(
      billInput: currentInput,
      billAmount: double.tryParse(currentInput) ?? 0.0,
    );
    _scheduleAutoSave();
  }

  void updateTipPercentage(double p) {
    state = state.copyWith(tipPercentage: p);
    _scheduleAutoSave();
  }

  void updateSplitCount(int c) {
    if (c >= 1 && c <= 20) {
      state = state.copyWith(splitCount: c);
      _scheduleAutoSave();
    }
  }

  void updateRoundingOption(RoundingOption o) {
    state = state.copyWith(roundingOption: o);
    _scheduleAutoSave();
  }

  void updateCurrency(String currency) {
    state = state.copyWith(customCurrency: currency);
  }

  Future<void> saveToHistory() async {
    if (state.billAmount <= 0) return;
    final p = await ref.read(prefsProvider.future);
    final service = PersistenceService(p);

    final historyPrev = service.getHistory();
    if (historyPrev.isNotEmpty && _isIdentical(historyPrev.first, state)) {
      return;
    }

    await service.saveCalculation(state);
    ref.invalidate(historyProvider);
  }

  bool _isIdentical(TipCalculation a, TipCalculation b) {
    return a.billAmount == b.billAmount &&
        a.tipPercentage == b.tipPercentage &&
        a.splitCount == b.splitCount &&
        a.roundingOption == b.roundingOption;
  }

  Future<void> updatePresets(List<double> newPresets) async {
    final p = await ref.read(prefsProvider.future);
    final service = PersistenceService(p);
    await service.savePresets(newPresets);
    ref.invalidate(tipPresetsProvider);
  }

  void reset() {
    state = const TipCalculation();
  }
}

@riverpod
Future<List<TipCalculation>> history(Ref ref) async {
  final p = await ref.watch(prefsProvider.future);
  final service = PersistenceService(p);
  return service.getHistory();
}
