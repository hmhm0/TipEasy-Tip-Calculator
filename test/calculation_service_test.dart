import 'package:flutter_test/flutter_test.dart';
import 'package:tipeasy/src/features/tip_calculator/models/tip_calculation.dart';
import 'package:tipeasy/src/features/tip_calculator/services/calculation_service.dart';

void main() {
  const service = CalculationService();

  group('CalculationService Tests', () {
    test('calculateRawTip should return correct tip', () {
      expect(service.calculateRawTip(100, 15), 15.0);
      expect(service.calculateRawTip(50, 10), 5.0);
      expect(service.calculateRawTip(0, 15), 0.0);
    });

    test('calculateRawTotal should return bill + tip', () {
      expect(service.calculateRawTotal(100, 15), 115.0);
    });

    test('calculateTotalPerPerson with no rounding', () {
      const state = TipCalculation(
        billAmount: 100,
        tipPercentage: 20,
        splitCount: 2,
        roundingOption: RoundingOption.none,
      );
      expect(service.calculateTotalPerPerson(state), 60.0);
    });

    test('calculateTotalPerPerson with round up per person', () {
      const state = TipCalculation(
        billAmount: 100,
        tipPercentage: 15,
        splitCount: 3,
        roundingOption: RoundingOption.roundUpPerPerson,
      );
      expect(service.calculateTotalPerPerson(state), 39.0);
    });

    test('calculateFinalTotal with round up total', () {
      const state = TipCalculation(
        billAmount: 100.50,
        tipPercentage: 15,
        splitCount: 1,
        roundingOption: RoundingOption.roundUpTotal,
      );
      expect(service.calculateFinalTotal(state), 116.0);
    });

    test('calculateFinalTotal should handle zero bill gracefully', () {
      const state = TipCalculation(billAmount: 0);
      expect(service.calculateFinalTotal(state), 0.0);
    });
  });
}
