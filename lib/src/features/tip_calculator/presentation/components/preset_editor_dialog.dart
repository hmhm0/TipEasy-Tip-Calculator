import 'package:flutter/material.dart';

class PresetEditorDialog extends StatefulWidget {
  final List<double> initialPresets;
  const PresetEditorDialog({super.key, required this.initialPresets});

  @override
  State<PresetEditorDialog> createState() => _PresetEditorDialogState();
}

class _PresetEditorDialogState extends State<PresetEditorDialog> {
  late List<TextEditingController> _controllers;

  @override
  void initState() {
    super.initState();
    _controllers = widget.initialPresets
        .map((e) => TextEditingController(text: e.toInt().toString()))
        .toList();
  }

  @override
  void dispose() {
    // Correctly disposing all controllers to prevent memory leaks
    for (var c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Tip Presets'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(5, (index) {
            return TextField(
              controller: _controllers[index],
              // Specific number keyboard for better UX
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: 'Preset ${index + 1} (%)',
                suffixText: '%',
              ),
            );
          }),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            final newPresets = _controllers
                .map((c) => double.tryParse(c.text) ?? 15.0)
                .toList();
            Navigator.pop(context, newPresets);
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
