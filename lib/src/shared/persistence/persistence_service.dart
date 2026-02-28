import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/tip_calculator/models/tip_calculation.dart';

class PersistenceService {
  static const String _historyKey = 'tip_history';
  static const String _presetsKey = 'tip_presets';
  static const String _premiumKey = 'is_premium';

  final SharedPreferences _prefs;

  PersistenceService(this._prefs);

  Future<void> saveCalculation(TipCalculation calc) async {
    final history = getHistory();
    history.insert(0, calc);
    if (history.length > 10) history.removeLast();

    final jsonList = history.map((e) => jsonEncode(e.toJson())).toList();
    await _prefs.setStringList(_historyKey, jsonList);
  }

  List<TipCalculation> getHistory() {
    final list = _prefs.getStringList(_historyKey) ?? [];
    return list.map((e) => TipCalculation.fromJson(jsonDecode(e))).toList();
  }

  Future<void> savePresets(List<double> presets) async {
    await _prefs.setStringList(
      _presetsKey,
      presets.map((e) => e.toString()).toList(),
    );
  }

  List<double> getPresets() {
    final list =
        _prefs.getStringList(_presetsKey) ?? ['10', '15', '18', '20', '25'];
    return list.map((e) => double.parse(e)).toList();
  }

  Future<void> setPremium(bool value) async {
    await _prefs.setBool(_premiumKey, value);
  }

  bool isPremium() {
    return _prefs.getBool(_premiumKey) ?? false;
  }
}
