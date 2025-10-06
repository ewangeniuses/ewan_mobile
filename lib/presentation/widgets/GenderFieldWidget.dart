import 'package:flutter/material.dart';

class GenderFieldWidget extends StatelessWidget {
  final String? selectedGender;
  final Function(String?) onChanged;
  final String? Function(String?)? validator;

  const GenderFieldWidget({
    super.key,
    required this.selectedGender,
    required this.onChanged,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final genders = ["Male", "Female"];

    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.9,
      child: DropdownButtonFormField<String>(
        value: selectedGender,
        validator: validator,
        items: genders
            .map((g) => DropdownMenuItem(
                  value: g.toLowerCase(),
                  child: Text(g, style: const TextStyle(fontSize: 16)),
                ))
            .toList(),
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: "Select Gender",
          filled: true,
          fillColor: theme.cardColor,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: theme.primaryColor, width: 1),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.red),
          ),
        ),
      ),
    );
  }
}
