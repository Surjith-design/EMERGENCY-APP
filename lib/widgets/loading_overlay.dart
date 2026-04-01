import 'package:flutter/material.dart';

/// Loading Overlay Widget
/// Shows a loading spinner overlay on top of the current screen
class LoadingOverlay extends StatelessWidget {
  /// Whether to show loading overlay
  final bool isLoading;
  
  /// Child widget to show behind the overlay
  final Widget child;
  
  /// Optional custom message to display with loading spinner
  final String? message;

  const LoadingOverlay({
    Key? key,
    required this.isLoading,
    required this.child,
    this.message,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Child widget
        child,
        
        // Loading overlay (only visible when isLoading is true)
        if (isLoading)
          Container(
            color: Colors.black.withOpacity(0.3),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Circular loading spinner
                  const CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
                    strokeWidth: 4,
                  ),
                  
                  // Optional message below spinner
                  if (message != null) ...[
                    const SizedBox(height: 16),
                    Text(
                      message!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
      ],
    );
  }
}
