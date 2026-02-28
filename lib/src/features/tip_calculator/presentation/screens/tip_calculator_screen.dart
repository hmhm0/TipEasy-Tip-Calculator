import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../components/bill_input_zone.dart';
import '../components/tip_selector_zone.dart';
import '../components/split_zone.dart';
import '../components/results_zone.dart';
import '../components/rounding_zone.dart';
import '../components/currency_zone.dart';
import '../components/footer_zone.dart';
import '../components/ad_banner_widget.dart';
import '../../providers/tip_provider.dart';

class TipCalculatorScreen extends ConsumerWidget {
  const TipCalculatorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // Handle soft keyboard overlap
      appBar: AppBar(
        title: const Text(
          'TipEasy',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.read(tipProvider.notifier).reset(),
            tooltip: 'Clear All',
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: const [
                  BillInputZone(),
                  TipSelectorZone(),
                  SplitZone(),
                  RoundingZone(),
                  CurrencyZone(),
                  ResultsZone(),
                  FooterZone(),
                ],
              ),
            ),
          ),
          const AdBannerWidget(),
        ],
      ),
    );
  }
}
