import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../providers/tip_provider.dart';

class ResultsZone extends ConsumerWidget {
  const ResultsZone({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Optimization: Watch specific fields or just tipState if all are used
    final tipState = ref.watch(tipProvider);
    final calcService = ref.watch(calculationServiceProvider);

    final currency = tipState.customCurrency.isNotEmpty
        ? tipState.customCurrency
        : NumberFormat.simpleCurrency().currencySymbol;

    final tipAmount = calcService.calculateRawTip(
      tipState.billAmount,
      tipState.tipPercentage,
    );
    final totalAmount = calcService.calculateFinalTotal(tipState);
    final perPerson = calcService.calculateTotalPerPerson(tipState);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Card(
        elevation: 8,
        shadowColor: Theme.of(context).colorScheme.primary.withAlpha(50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        color: Theme.of(context).colorScheme.primary,
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              _ResultRow(
                label: 'Total Tip',
                value: tipAmount,
                currency: currency,
                color: Theme.of(context).colorScheme.onPrimary.withAlpha(200),
              ),
              const SizedBox(height: 8),
              _ResultRow(
                label: 'Total Bill',
                value: totalAmount,
                currency: currency,
                color: Theme.of(context).colorScheme.onPrimary.withAlpha(200),
              ),
              const Divider(height: 32, thickness: 1, color: Colors.white24),
              _ResultRow(
                label: 'Per Person',
                value: perPerson,
                currency: currency,
                color: Theme.of(context).colorScheme.onPrimary,
                isLarge: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  final String label;
  final double value;
  final String currency;
  final Color color;
  final bool isLarge;

  const _ResultRow({
    required this.label,
    required this.value,
    required this.currency,
    required this.color,
    this.isLarge = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style:
              (isLarge
                      ? Theme.of(context).textTheme.titleLarge
                      : Theme.of(context).textTheme.bodyLarge)
                  ?.copyWith(color: color),
        ),
        Text(
          '$currency${value.toStringAsFixed(2)}',
          style:
              (isLarge
                      ? Theme.of(context).textTheme.headlineMedium
                      : Theme.of(context).textTheme.titleLarge)
                  ?.copyWith(fontWeight: FontWeight.bold, color: color),
        ),
      ],
    );
  }
}
