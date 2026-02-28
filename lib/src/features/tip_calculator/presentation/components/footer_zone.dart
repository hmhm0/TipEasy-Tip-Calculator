import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // Added for ConsumerWidget and WidgetRef
import 'package:tipeasy/src/features/tip_calculator/providers/premium_provider.dart';

import 'history_sheet.dart';

class FooterZone extends ConsumerWidget {
  const FooterZone({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isPremium = ref.watch(premiumProvider);
    final premiumNotifier = ref.read(premiumProvider.notifier);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          if (!isPremium) ...[
            Card(
              elevation: 0,
              color: Theme.of(context).colorScheme.tertiaryContainer,
              child: ListTile(
                leading: const Icon(Icons.star_outline),
                title: const Text('Go Premium (\$0.99)'),
                subtitle: const Text('Remove ads & unlock custom presets'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => premiumNotifier.purchaseRemoveAds(),
              ),
            ),
            const SizedBox(height: 16),
          ],
          ExpansionTile(
            title: const Text('Tipping Guide'),
            leading: const Icon(Icons.info_outline),
            childrenPadding: const EdgeInsets.all(16),
            children: const [
              _GuideItem(type: 'Restaurant', range: '15-20%'),
              _GuideItem(type: 'Taxi/Uber', range: '10-15%'),
              _GuideItem(type: 'Hotel Bellhop', range: '\$2-\$5 per bag'),
              _GuideItem(type: 'Barber/Salon', range: '15-20%'),
            ],
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                builder: (context) => const HistorySheet(),
              );
            },
            icon: const Icon(Icons.history),
            label: const Text('View History'),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          if (!isPremium)
            TextButton(
              onPressed: () => premiumNotifier.restorePurchases(),
              child: const Text('Restore Purchase'),
            ),
        ],
      ),
    );
  }
}

class _GuideItem extends StatelessWidget {
  final String type;
  final String range;

  const _GuideItem({required this.type, required this.range});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(type, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(
            range,
            style: TextStyle(color: Theme.of(context).colorScheme.primary),
          ),
        ],
      ),
    );
  }
}
