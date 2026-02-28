import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/tip_provider.dart';

class CurrencyZone extends ConsumerWidget {
  const CurrencyZone({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Optimization: Only rebuild when customCurrency changes
    final currentCustomCurrency = ref.watch(
      tipProvider.select((s) => s.customCurrency),
    );
    final notifier = ref.read(tipProvider.notifier);

    final currencies = const [
      {'label': 'Auto', 'val': ''},
      {'label': '\$', 'val': '\$'},
      {'label': '€', 'val': '€'},
      {'label': '£', 'val': '£'},
      {'label': '¥', 'val': '¥'},
      {'label': '₹', 'val': '₹'},
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Currency', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: currencies
                  .map(
                    (c) => Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: ChoiceChip(
                        label: Text(c['label']!),
                        selected: currentCustomCurrency == c['val'],
                        onSelected: (selected) {
                          if (selected) {
                            notifier.updateCurrency(c['val']!);
                          }
                        },
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
