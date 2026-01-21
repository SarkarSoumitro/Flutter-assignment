import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomThermostat extends StatelessWidget {
  final double temperature;
  final double width;
  final double height;

  const CustomThermostat({
    super.key,
    required this.temperature,
    this.width = 50,
    this.height = 100,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(painter: _ThermostatPainter(temperature: temperature)),
    );
  }
}

class _ThermostatPainter extends CustomPainter {
  final double temperature;
  final double maxTemp = 45.0;
  final double minTemp = 0.0;

  _ThermostatPainter({required this.temperature});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..style = PaintingStyle.fill
      ..strokeCap = StrokeCap.round;

    final double centerX = size.width * 0.6;
    final double stemWidth = size.width * 0.31;
    final double bulbRadius = size.width * 0.29;
    final double stemHeight = size.height - bulbRadius * 2;

    paint.color = Colors.white;
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 3;

    final Path borderPath = Path();
    borderPath.addRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(centerX, stemHeight / 2),
          width: stemWidth,
          height: stemHeight,
        ),
        Radius.circular(stemWidth / 2),
      ),
    );
    borderPath.addOval(
      Rect.fromCircle(
        center: Offset(centerX, size.height - bulbRadius),
        radius: bulbRadius,
      ),
    );

    paint.color = Colors.black;
    canvas.drawPath(borderPath, paint);

    paint.style = PaintingStyle.fill;
    paint.color = Colors.white;
    canvas.drawPath(borderPath, paint);

    Color liquidColor;
    if (temperature < 15) {
      liquidColor = Colors.blue;
    } else if (temperature < 25) {
      liquidColor = Colors.cyan;
    } else if (temperature < 35) {
      liquidColor = Colors.orange;
    } else {
      liquidColor = Colors.red;
    }

    if (temperature <= 20) {
      liquidColor = const Color.fromARGB(255, 14, 163, 255);
    } else if (temperature < 30) {
      liquidColor = const Color.fromARGB(255, 0, 71, 64);
    } else {
      liquidColor = const Color.fromARGB(255, 255, 0, 0);
    }

    paint.color = liquidColor;
    paint.style = PaintingStyle.fill;

    final double clampedTemp = temperature.clamp(minTemp, maxTemp);
    final double ratio = clampedTemp / maxTemp;

    canvas.drawCircle(
      Offset(centerX, size.height - bulbRadius),
      bulbRadius - 3,
      paint,
    );

    final Rect stemRect = Rect.fromCenter(
      center: Offset(centerX, stemHeight / 2),
      width: stemWidth - 6,
      height: stemHeight,
    );

    final double liquidTop = stemRect.bottom - (stemRect.height * ratio);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(
          stemRect.left,
          liquidTop,
          stemRect.right,
          stemRect.bottom + 5,
        ),
        Radius.circular((stemWidth - 6) / 2),
      ),
      paint,
    );

    final TextPainter textPainter = TextPainter(
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.right,
    );

    final List<int> labels = [45, 30, 15, 0];
    for (int label in labels) {
      textPainter.text = TextSpan(
        text: '$label°C',
        style: GoogleFonts.inter(
          color: Colors.black,
          fontSize: 8,
          fontWeight: FontWeight.bold,
        ),
      );
      textPainter.layout();

      final double normalizedVal = label / maxTemp;
      final double yPos =
          stemRect.bottom -
          (stemRect.height * normalizedVal) -
          textPainter.height / 2;

      canvas.drawLine(
        Offset(centerX - stemWidth / 2, yPos + textPainter.height / 2),
        Offset(centerX - stemWidth / 2 - 4, yPos + textPainter.height / 2),
        Paint()
          ..color = Colors.black
          ..strokeWidth = 1,
      );

      textPainter.paint(
        canvas,
        Offset(centerX - stemWidth / 2 - textPainter.width - 6, yPos),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ThermostatPainter oldDelegate) {
    return oldDelegate.temperature != temperature;
  }
}
