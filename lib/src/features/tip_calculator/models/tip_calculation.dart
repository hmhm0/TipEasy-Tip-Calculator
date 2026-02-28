import 'package:freezed_annotation/freezed_annotation.dart';

part 'tip_calculation.freezed.dart';
part 'tip_calculation.g.dart';

enum RoundingOption { none, roundUpTotal, roundUpPerPerson }

@freezed
abstract class TipCalculation with _$TipCalculation {
  const factory TipCalculation({
    @Default(0.0) double billAmount,
    @Default('0') String billInput,
    @Default(15.0) double tipPercentage,
    @Default(1) int splitCount,
    @Default(RoundingOption.none) RoundingOption roundingOption,
    @Default('') String customCurrency,
  }) = _TipCalculation;

  factory TipCalculation.fromJson(Map<String, dynamic> json) =>
      _$TipCalculationFromJson(json);
}
