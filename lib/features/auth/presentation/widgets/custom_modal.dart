import 'package:flutter/material.dart';

class CustomModal extends StatelessWidget {
  final Widget child;
  final VoidCallback onClose;

  const CustomModal({
    super.key,
    required this.child,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background hitam transparan
        Positioned.fill(
          child: GestureDetector(
            onTap: onClose,
            child: Container(
              color: Colors.black.withOpacity(0.5),
            ),
          ),
        ),
        // Kontainer isi di tengah
        Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  blurRadius: 20,
                  color: Colors.black.withOpacity(0.2),
                ),
              ],
            ),
            width: MediaQuery.of(context).size.width * 0.8, // responsif
            height: 200, // bisa kamu sesuaikan
            child: child,
          ),
        ),
      ],
    );
  }
}
