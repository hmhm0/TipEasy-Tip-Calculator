import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/tip_provider.dart';
import '../../models/tip_calculation.dart';

class RoundingZone extends ConsumerWidget {
  const RoundingZone({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Optimization: Only rebuild when roundingOption changes
    final roundingOption = ref.watch(
      tipProvider.select((s) => s.roundingOption),
    );
    final notifier = ref.read(tipProvider.notifier);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Rounding', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          SegmentedButton<RoundingOption>(
            segments: const [
              ButtonSegment<RoundingOption>(
                value: RoundingOption.none,
                label: Text('None'),
              ),
              ButtonSegment<RoundingOption>(
                value: RoundingOption.roundUpTotal,
                label: Text('Total'),
              ),
              ButtonSegment<RoundingOption>(
                value: RoundingOption.roundUpPerPerson,
                label: Text('Per Person'),
              ),
            ],
            selected: {roundingOption},
            onSelectionChanged: (Set<RoundingOption> newSelection) {
              notifier.updateRoundingOption(newSelection.first);
            },
          ),
        ],
      ),
    );
  }
}
