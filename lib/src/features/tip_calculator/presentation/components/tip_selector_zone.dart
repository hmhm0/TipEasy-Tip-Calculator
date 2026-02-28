import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tipeasy/src/features/tip_calculator/providers/tip_provider.dart';
import 'package:tipeasy/src/features/tip_calculator/providers/premium_provider.dart';
import 'package:tipeasy/src/shared/constants.dart';
import 'preset_editor_dialog.dart';

class TipSelectorZone extends ConsumerWidget {
  const TipSelectorZone({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Optimization: Only watch specific tipPercentage
    final currentTipPercentage = ref.watch(
      tipProvider.select((s) => s.tipPercentage),
    );
    final isPremium = ref.watch(premiumProvider);
    final presetsAsync = ref.watch(tipPresetsProvider);
    final notifier = ref.read(tipProvider.notifier);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Tip Percentage',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              if (isPremium)
                IconButton(
                  icon: const Icon(Icons.edit, size: 20),
                  onPressed: () async {
                    final current =
                        presetsAsync.value ?? AppConstants.defaultTipPresets;
                    final result = await showDialog<List<double>>(
                      context: context,
                      builder: (context) =>
                          PresetEditorDialog(initialPresets: current),
                    );
                    if (result != null) {
                      notifier.updatePresets(result);
                    }
                  },
                ),
            ],
          ),
          const SizedBox(height: 8),
          presetsAsync.when(
            data: (presets) => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: presets
                  .map(
                    (p) => FilterChip(
                      label: Text('${p.toInt()}%'),
                      selected: currentTipPercentage == p,
                      onSelected: (_) => notifier.updateTipPercentage(p),
                    ),
                  )
                  .toList(),
            ),
            loading: () => const LinearProgressIndicator(),
            error: (_, __) => const Text('Error loading presets'),
          ),
          const SizedBox(height: 8),
          Slider(
            value: currentTipPercentage,
            min: 0,
            max: AppConstants.maxTipPercentage,
            divisions: AppConstants.maxTipPercentage.toInt(),
            label: '${currentTipPercentage.toInt()}%',
            onChanged: (value) => notifier.updateTipPercentage(value),
          ),
        ],
      ),
    );
  }
}
