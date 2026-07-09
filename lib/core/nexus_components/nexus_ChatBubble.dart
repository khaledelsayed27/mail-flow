import 'package:flutter/material.dart';

class NexusChatbubble extends StatelessWidget {
  final String message;
  final String time;

  const NexusChatbubble({super.key, required this.message, required this.time});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Bubble tail
        Positioned(
          left: 0,
          top: 20,
          child: CustomPaint(painter: BubbleTailPainter()),
        ),

        // Main bubble
        Container(
          margin: const EdgeInsets.only(left: 10),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.blue.shade700,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              // avatar icon
              const Icon(Icons.face, size: 40, color: Colors.white),

              const SizedBox(width: 12),

              // message + time
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      message,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        time,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class BubbleTailPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = Colors.blue.shade700
          ..style = PaintingStyle.fill;

    Path path = Path();
    path.moveTo(0, 10);
    path.quadraticBezierTo(10, 20, 20, 25);
    path.quadraticBezierTo(10, 20, 0, 30);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
