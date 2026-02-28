import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../providers/tip_provider.dart';

class BillInputZone extends ConsumerWidget {
  const BillInputZone({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Optimization: Only rebuild when billInput or customCurrency changes
    final billInput = ref.watch(tipProvider.select((s) => s.billInput));
    final customCurrency = ref.watch(
      tipProvider.select((s) => s.customCurrency),
    );

    final tipNotifier = ref.read(tipProvider.notifier);
    final currencySymbol = customCurrency.isNotEmpty
        ? customCurrency
        : NumberFormat.simpleCurrency().currencySymbol;

    return Container(
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer.withAlpha(50),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                currencySymbol,
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                billInput,
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _CustomNumericKeypad(
            onKeyPress: (val) {
              tipNotifier.appendBillDigit(val);
            },
          ),
        ],
      ),
    );
  }
}

class _CustomNumericKeypad extends StatelessWidget {
  final Function(String) onKeyPress;

  const _CustomNumericKeypad({required this.onKeyPress});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var row in const [
          ['1', '2', '3'],
          ['4', '5', '6'],
          ['7', '8', '9'],
          ['.', '0', '⌫'],
        ])
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (var key in row)
                  _KeyButton(label: key, onPressed: () => onKeyPress(key)),
              ],
            ),
          ),
      ],
    );
  }
}

class _KeyButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const _KeyButton({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 70,
      height: 70,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
          backgroundColor: label == '⌫'
              ? null
              : Theme.of(context).colorScheme.surface,
        ),
        onPressed: onPressed,
        child: Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
