
import 'package:flutter/material.dart';
import 'package:resources/resources.dart';

class MyBitmapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint shadowCirclePaint = Paint()..color = AppColor.primary;
    var path = Path();
    path.moveTo((size.width / 2) - 8, size.height - 4);
    path.lineTo((size.width / 2) + 8, size.height - 4);
    path.lineTo((size.width / 2), size.height + 8);
    path.lineTo((size.width / 2) - 8, size.height - 4);
    path.addOval(Rect.fromCircle(center: Offset(size.width / 2, size.height / 2), radius: size.width / 2));
    path.close();
    canvas.drawPath(path, shadowCirclePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
