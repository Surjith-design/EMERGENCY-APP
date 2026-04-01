import 'package:flutter/material.dart';

/// Custom Emergency Button Widget
/// Creates a large, attractive button with icon and text for main actions
class EmergencyButton extends StatelessWidget {
  /// The icon to display
  final IconData icon;
  
  /// The label text
  final String label;
  
  /// The background color
  final Color color;
  
  /// Callback when button is pressed
  final VoidCallback onPressed;
  
  /// Optional subtitle text
  final String? subtitle;

  const EmergencyButton({
    Key? key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onPressed,
    this.subtitle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Large icon
              Icon(
                icon,
                size: 50,
                color: Colors.white,
              ),
              
              const SizedBox(height: 12),
              
              // Label text
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              // Optional subtitle
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                Text(
                  subtitle!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 12,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
