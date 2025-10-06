import 'package:ewan_mobile_app/presentation/widgets/flagWidget.dart';
import 'package:flutter/material.dart';
// import your normalize + flagWidget functions

class NationalityFieldWidget extends StatelessWidget {
  final String? selectedNationality;
  final Function(String?) onChanged;
  final String? Function(String?)? validator;

  const NationalityFieldWidget({
    super.key,
    required this.selectedNationality,
    required this.onChanged,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Replace this with a complete country list (ISO names or common names)
    final nationalities = [
      "Qatar",
      "Egypt",
      "Saudi Arabia",
      "sudan",
      "United Arab Emirates",
      "India",
      "Pakistan",
      "United States",
      "United Kingdom",
      "France",
      "Germany",
      "Canada",
      "Brazil",
      "Australia",
      "Japan",
      "China",
    ];

    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.9,
      child: DropdownButtonFormField<String>(
        
        value: selectedNationality,
        validator: validator,
        dropdownColor: theme.cardColor,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        items: nationalities
            .map((n) => DropdownMenuItem(
                  value: n,
                  child: Row(
                    children: [
                      flagWidget(n, width: 28, height: 18, borderRadius: 3),
                      const SizedBox(width: 8),
                      Text(n, style: const TextStyle(fontSize: 16)),
                    ],
                  ),
                ))
            .toList(),
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: "Select Nationality",
          filled: true,
          fillColor: theme.cardColor,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
