import 'package:flutter/material.dart';
import '../screens/ai_menu_page.dart';

class AiFloatingButton extends StatefulWidget {
  const AiFloatingButton({super.key});

  @override
  State<AiFloatingButton> createState() => _AiFloatingButtonState();
}

class _AiFloatingButtonState extends State<AiFloatingButton> {
  Offset position = const Offset(300, 620);

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: position.dx,
      top: position.dy,
      child: Draggable(
        feedback: _button(),
        childWhenDragging: const SizedBox(),
        onDragEnd: (details) {
          setState(() => position = details.offset);
        },
        child: _button(),
      ),
    );
  }

  Widget _button() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AiMenuPage()),
        );
      },
      child: Container(
        width: 62,
        height: 62,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            colors: [Color(0xFF43A047), Color(0xFF1B5E20)],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: 10,
            ),
          ],
        ),
        child: const Icon(Icons.smart_toy, color: Colors.white, size: 32),
      ),
    );
  }
}