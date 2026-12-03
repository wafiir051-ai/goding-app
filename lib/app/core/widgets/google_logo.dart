import 'dart:math';

import 'package:flutter/material.dart';

class GoogleLogo extends StatelessWidget {
  const GoogleLogo({super.key, this.size = 20});

  final double size;

  @override
  Widget build(BuildContext context) => CustomPaint(size: Size.square(size), painter: _GooglePainter());
}

class _GooglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final width = size.width * 0.2;
    final rect = (Offset.zero & size).deflate(width / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = width;

    void arc(int from, int to, Color color) =>
        canvas.drawArc(rect, from * pi / 180, (to - from) * pi / 180, false, paint..color = color);

    arc(0, 45, const Color(0xFF4285F4));
    arc(45, 150, const Color(0xFF34A853));
    arc(150, 210, const Color(0xFFFBBC05));
    arc(210, 318, const Color(0xFFEA4335));

    canvas.drawRect(
      Rect.fromLTRB(size.width / 2, (size.height - width) / 2, size.width, (size.height + width) / 2),
      Paint()..color = const Color(0xFF4285F4),
    );
  }

  @override
  bool shouldRepaint(_GooglePainter oldDelegate) => false;
}
