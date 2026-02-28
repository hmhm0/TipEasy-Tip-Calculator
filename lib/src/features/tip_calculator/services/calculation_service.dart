import '../models/tip_calculation.dart';

class CalculationService {
  const CalculationService();

  double calculateRawTip(double billAmount, double tipPercentage) {
    if (billAmount <= 0) return 0.0;
    return billAmount * (tipPercentage / 100);
  }

  double calculateRawTotal(double billAmount, double tipPercentage) {
    return billAmount + calculateRawTip(billAmount, tipPercentage);
  }

  double calculateTotalPerPerson(TipCalculation state) {
    if (state.billAmount <= 0) return 0.0;

    final rawTotal = calculateRawTotal(state.billAmount, state.tipPercentage);

    // Safety check to prevent divide-by-zero
    final splitCount = state.splitCount < 1 ? 1 : state.splitCount;
    final rawPerPerson = rawTotal / splitCount;

    switch (state.roundingOption) {
      case RoundingOption.none:
        return rawPerPerson;
      case RoundingOption.roundUpTotal:
        return (rawTotal.ceilToDouble()) / splitCount;
      case RoundingOption.roundUpPerPerson:
        return rawPerPerson.ceilToDouble();
    }
  }

  double calculateFinalTotal(TipCalculation state) {
    if (state.billAmount <= 0) return 0.0;

    final splitCount = state.splitCount < 1 ? 1 : state.splitCount;
    if (state.roundingOption == RoundingOption.roundUpTotal) {
      return calculateRawTotal(
        state.billAmount,
        state.tipPercentage,
      ).ceilToDouble();
    }
    return calculateTotalPerPerson(state) * splitCount;
  }
}
