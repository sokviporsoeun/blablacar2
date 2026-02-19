import 'package:flutter/material.dart';
import 'package:blabla/model/ride_pref/ride_pref.dart';

class BlaButton extends StatelessWidget {
  final VoidCallback? onPress;
  final IconData? icon;
  final String label;
  final bool isPrimary;
  final RidePref? ridePref;

  const BlaButton({
    super.key,
    required this.onPress,
    this.icon,
    required this.label,
    required this.isPrimary,
    this.ridePref,
  });

  @override
  Widget build(BuildContext context) {
    return _button;
  }

  String get _labelText {
    if (ridePref != null) {
      final d = ridePref!.departure.name;
      final a = ridePref!.arrival.name;
      return '$d → $a';
    }
    return label;
  }

  Widget get _iconWidget {
    if (icon == null) return const SizedBox.shrink();
    return Icon(icon, color: Colors.white);
  }

  Widget get _button {
    return ElevatedButton.icon(
      onPressed: onPress,
      icon: _iconWidget,
      label: Text(_labelText),
      style: ElevatedButton.styleFrom(
        backgroundColor: isPrimary ? Colors.blue : Colors.grey,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
