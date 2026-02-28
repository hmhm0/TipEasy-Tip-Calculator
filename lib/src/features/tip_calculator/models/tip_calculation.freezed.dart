// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tip_calculation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TipCalculation {

 double get billAmount; String get billInput; double get tipPercentage; int get splitCount; RoundingOption get roundingOption; String get customCurrency;
/// Create a copy of TipCalculation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TipCalculationCopyWith<TipCalculation> get copyWith => _$TipCalculationCopyWithImpl<TipCalculation>(this as TipCalculation, _$identity);

  /// Serializes this TipCalculation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TipCalculation&&(identical(other.billAmount, billAmount) || other.billAmount == billAmount)&&(identical(other.billInput, billInput) || other.billInput == billInput)&&(identical(other.tipPercentage, tipPercentage) || other.tipPercentage == tipPercentage)&&(identical(other.splitCount, splitCount) || other.splitCount == splitCount)&&(identical(other.roundingOption, roundingOption) || other.roundingOption == roundingOption)&&(identical(other.customCurrency, customCurrency) || other.customCurrency == customCurrency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,billAmount,billInput,tipPercentage,splitCount,roundingOption,customCurrency);

@override
String toString() {
  return 'TipCalculation(billAmount: $billAmount, billInput: $billInput, tipPercentage: $tipPercentage, splitCount: $splitCount, roundingOption: $roundingOption, customCurrency: $customCurrency)';
}


}

/// @nodoc
abstract mixin class $TipCalculationCopyWith<$Res>  {
  factory $TipCalculationCopyWith(TipCalculation value, $Res Function(TipCalculation) _then) = _$TipCalculationCopyWithImpl;
@useResult
$Res call({
 double billAmount, String billInput, double tipPercentage, int splitCount, RoundingOption roundingOption, String customCurrency
});




}
/// @nodoc
class _$TipCalculationCopyWithImpl<$Res>
    implements $TipCalculationCopyWith<$Res> {
  _$TipCalculationCopyWithImpl(this._self, this._then);

  final TipCalculation _self;
  final $Res Function(TipCalculation) _then;

/// Create a copy of TipCalculation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? billAmount = null,Object? billInput = null,Object? tipPercentage = null,Object? splitCount = null,Object? roundingOption = null,Object? customCurrency = null,}) {
  return _then(_self.copyWith(
billAmount: null == billAmount ? _self.billAmount : billAmount // ignore: cast_nullable_to_non_nullable
as double,billInput: null == billInput ? _self.billInput : billInput // ignore: cast_nullable_to_non_nullable
as String,tipPercentage: null == tipPercentage ? _self.tipPercentage : tipPercentage // ignore: cast_nullable_to_non_nullable
as double,splitCount: null == splitCount ? _self.splitCount : splitCount // ignore: cast_nullable_to_non_nullable
as int,roundingOption: null == roundingOption ? _self.roundingOption : roundingOption // ignore: cast_nullable_to_non_nullable
as RoundingOption,customCurrency: null == customCurrency ? _self.customCurrency : customCurrency // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TipCalculation].
extension TipCalculationPatterns on TipCalculation {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TipCalculation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TipCalculation() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TipCalculation value)  $default,){
final _that = this;
switch (_that) {
case _TipCalculation():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TipCalculation value)?  $default,){
final _that = this;
switch (_that) {
case _TipCalculation() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double billAmount,  String billInput,  double tipPercentage,  int splitCount,  RoundingOption roundingOption,  String customCurrency)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TipCalculation() when $default != null:
return $default(_that.billAmount,_that.billInput,_that.tipPercentage,_that.splitCount,_that.roundingOption,_that.customCurrency);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double billAmount,  String billInput,  double tipPercentage,  int splitCount,  RoundingOption roundingOption,  String customCurrency)  $default,) {final _that = this;
switch (_that) {
case _TipCalculation():
return $default(_that.billAmount,_that.billInput,_that.tipPercentage,_that.splitCount,_that.roundingOption,_that.customCurrency);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double billAmount,  String billInput,  double tipPercentage,  int splitCount,  RoundingOption roundingOption,  String customCurrency)?  $default,) {final _that = this;
switch (_that) {
case _TipCalculation() when $default != null:
return $default(_that.billAmount,_that.billInput,_that.tipPercentage,_that.splitCount,_that.roundingOption,_that.customCurrency);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TipCalculation implements TipCalculation {
  const _TipCalculation({this.billAmount = 0.0, this.billInput = '0', this.tipPercentage = 15.0, this.splitCount = 1, this.roundingOption = RoundingOption.none, this.customCurrency = ''});
  factory _TipCalculation.fromJson(Map<String, dynamic> json) => _$TipCalculationFromJson(json);

@override@JsonKey() final  double billAmount;
@override@JsonKey() final  String billInput;
@override@JsonKey() final  double tipPercentage;
@override@JsonKey() final  int splitCount;
@override@JsonKey() final  RoundingOption roundingOption;
@override@JsonKey() final  String customCurrency;

/// Create a copy of TipCalculation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TipCalculationCopyWith<_TipCalculation> get copyWith => __$TipCalculationCopyWithImpl<_TipCalculation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TipCalculationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TipCalculation&&(identical(other.billAmount, billAmount) || other.billAmount == billAmount)&&(identical(other.billInput, billInput) || other.billInput == billInput)&&(identical(other.tipPercentage, tipPercentage) || other.tipPercentage == tipPercentage)&&(identical(other.splitCount, splitCount) || other.splitCount == splitCount)&&(identical(other.roundingOption, roundingOption) || other.roundingOption == roundingOption)&&(identical(other.customCurrency, customCurrency) || other.customCurrency == customCurrency));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,billAmount,billInput,tipPercentage,splitCount,roundingOption,customCurrency);

@override
String toString() {
  return 'TipCalculation(billAmount: $billAmount, billInput: $billInput, tipPercentage: $tipPercentage, splitCount: $splitCount, roundingOption: $roundingOption, customCurrency: $customCurrency)';
}


}

/// @nodoc
abstract mixin class _$TipCalculationCopyWith<$Res> implements $TipCalculationCopyWith<$Res> {
  factory _$TipCalculationCopyWith(_TipCalculation value, $Res Function(_TipCalculation) _then) = __$TipCalculationCopyWithImpl;
@override @useResult
$Res call({
 double billAmount, String billInput, double tipPercentage, int splitCount, RoundingOption roundingOption, String customCurrency
});




}
/// @nodoc
class __$TipCalculationCopyWithImpl<$Res>
    implements _$TipCalculationCopyWith<$Res> {
  __$TipCalculationCopyWithImpl(this._self, this._then);

  final _TipCalculation _self;
  final $Res Function(_TipCalculation) _then;

/// Create a copy of TipCalculation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? billAmount = null,Object? billInput = null,Object? tipPercentage = null,Object? splitCount = null,Object? roundingOption = null,Object? customCurrency = null,}) {
  return _then(_TipCalculation(
billAmount: null == billAmount ? _self.billAmount : billAmount // ignore: cast_nullable_to_non_nullable
as double,billInput: null == billInput ? _self.billInput : billInput // ignore: cast_nullable_to_non_nullable
as String,tipPercentage: null == tipPercentage ? _self.tipPercentage : tipPercentage // ignore: cast_nullable_to_non_nullable
as double,splitCount: null == splitCount ? _self.splitCount : splitCount // ignore: cast_nullable_to_non_nullable
as int,roundingOption: null == roundingOption ? _self.roundingOption : roundingOption // ignore: cast_nullable_to_non_nullable
as RoundingOption,customCurrency: null == customCurrency ? _self.customCurrency : customCurrency // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
