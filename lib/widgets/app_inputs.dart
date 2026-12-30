import 'package:material_ui/material_ui.dart';
import 'package:sawari_saathi/theme/app_theme.dart';

class PageHeader extends StatelessWidget {
  const PageHeader({
    required this.smallText,
    required this.title,
    required this.subtitle,
    super.key,
  });

  final String smallText;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          smallText,
          style: const TextStyle(
            color: green,
            fontSize: 13,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 4),
        Text(title, style: headingStyle.copyWith(fontSize: 30)),
        const SizedBox(height: 8),
        Text(subtitle, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}

class AppLabel extends StatelessWidget {
  const AppLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 6),
      child: Text(
        text,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
      ),
    );
  }
}

class AppTextField extends StatelessWidget {
  const AppTextField({
    required this.controller,
    required this.hint,
    this.obscure = false,
    this.keyboardType = TextInputType.text,
    this.maxLength,
    this.prefixText,
    this.suffix,
    super.key,
  });

  final TextEditingController controller;
  final String hint;
  final bool obscure;
  final TextInputType keyboardType;
  final int? maxLength;
  final String? prefixText;
  final Widget? suffix;

  OutlineInputBorder _border(Color color, double width) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(6),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      maxLength: maxLength,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 13, color: Colors.black45),
        prefixText: prefixText,
        suffixIcon: suffix,
        counterText: '',
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 14,
        ),
        border: _border(Colors.black, 1.2),
        enabledBorder: _border(Colors.black, 1.2),
        focusedBorder: _border(green, 2),
      ),
    );
  }
}

// value can be null: then the hint (like "Select brand") is shown
class AppDropdown extends StatelessWidget {
  const AppDropdown({
    required this.items,
    required this.onChanged,
    this.value,
    this.hint,
    super.key,
  });

  final String? value;
  final String? hint;
  final List<String> items;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.black, width: 1.2),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          hint: hint == null
              ? null
              : Text(
                  hint!,
                  style: const TextStyle(fontSize: 13, color: Colors.black45),
                ),
          items: items
              .map(
                (String item) => DropdownMenuItem<String>(
                  value: item,
                  child: Text(item, style: const TextStyle(fontSize: 13)),
                ),
              )
              .toList(),
          onChanged: (String? selected) {
            if (selected != null) {
              onChanged(selected);
            }
          },
        ),
      ),
    );
  }
}

// "Vehicle Owner" / "Admin" buttons. The selected one is pink (Figma).
class RoleSelector extends StatelessWidget {
  const RoleSelector({
    required this.selectedRole,
    required this.onChanged,
    super.key,
  });

  final String selectedRole;
  final ValueChanged<String> onChanged;

  static const List<String> roles = <String>['Vehicle Owner', 'Admin'];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: roles.map((String role) {
        final bool isSelected = role == selectedRole;
        return Padding(
          padding: const EdgeInsets.only(right: 14),
          child: GestureDetector(
            onTap: () => onChanged(role),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 9),
              decoration: BoxDecoration(
                color: isSelected ? pink : Colors.white,
                border: isSelected
                    ? Border.all(color: pinkBorder, width: 1.5)
                    : null,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(role, style: const TextStyle(fontSize: 12)),
            ),
          ),
        );
      }).toList(),
    );
  }
}
