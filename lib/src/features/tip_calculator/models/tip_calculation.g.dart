// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tip_calculation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TipCalculation _$TipCalculationFromJson(Map<String, dynamic> json) =>
    _TipCalculation(
      billAmount: (json['billAmount'] as num?)?.toDouble() ?? 0.0,
      billInput: json['billInput'] as String? ?? '0',
      tipPercentage: (json['tipPercentage'] as num?)?.toDouble() ?? 15.0,
      splitCount: (json['splitCount'] as num?)?.toInt() ?? 1,
      roundingOption:
          $enumDecodeNullable(
            _$RoundingOptionEnumMap,
            json['roundingOption'],
          ) ??
          RoundingOption.none,
      customCurrency: json['customCurrency'] as String? ?? '',
    );

Map<String, dynamic> _$TipCalculationToJson(_TipCalculation instance) =>
    <String, dynamic>{
      'billAmount': instance.billAmount,
      'billInput': instance.billInput,
      'tipPercentage': instance.tipPercentage,
      'splitCount': instance.splitCount,
      'roundingOption': _$RoundingOptionEnumMap[instance.roundingOption]!,
      'customCurrency': instance.customCurrency,
    };

const _$RoundingOptionEnumMap = {
  RoundingOption.none: 'none',
  RoundingOption.roundUpTotal: 'roundUpTotal',
  RoundingOption.roundUpPerPerson: 'roundUpPerPerson',
};
