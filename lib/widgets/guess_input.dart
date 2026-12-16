import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

class GuessInput extends StatelessWidget {
  const GuessInput({
    super.key,
    required this.controller,
    required this.enabled,
    required this.validationMessage,
    required this.onChanged,
  });

  final TextEditingController controller;
  final bool enabled;
  final String? validationMessage;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      enabled: enabled,
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.done,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      onChanged: onChanged,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        letterSpacing: 1,
      ),
      decoration: InputDecoration(
        labelText: 'Your guess',
        hintText: 'Enter a number',
        errorText: validationMessage,
        prefixIcon: const Icon(Icons.tag_rounded),
      ),
    );
  }
}
