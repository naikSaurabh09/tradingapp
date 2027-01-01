
import 'package:flutter/widgets.dart';
import 'package:tradingapp/helper_function_widgets/color_codes.dart';

class GreetingBackground extends StatelessWidget {
  final Widget child;
  final double height;

  const GreetingBackground({
    super.key,
    required this.child,
    this.height = 170,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: ClipRRect(
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Background painter
            CustomPaint(
              painter: GreetingBackgroundPainter(),
            ),

            // Greeting content
            Padding(
              padding: const EdgeInsets.all(20),
              child: child,
            ),
          ],
        ),
      ),
    );
  }
}

class GreetingBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Base background
    final backgroundPaint = Paint()
      ..shader = const LinearGradient(
        colors: [
          ColorCodes.cyanColor,
          ColorCodes.foregroundColor,
          // Color(0xFFEAF2F8),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(
        Rect.fromLTWH(0, 0, size.width, size.height),
      );

    canvas.drawRect(
      Offset.zero & size,
      backgroundPaint,
    );

    // Soft faded circular area on the right
    final circlePaint = Paint()
      ..shader = RadialGradient(
        colors: [
          ColorCodes.cyanColor.withValues(alpha: 0.8),
          ColorCodes.cyanColor.withValues(alpha: 0.0),
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(size.width * 0.90, size.height * 0.15),
          radius: size.height * 0.85,
        ),
      );

    canvas.drawCircle(
      Offset(size.width * 0.90, size.height * 0.15),
      size.height * 0.85,
      circlePaint,
    );

    // First wave
    final wavePaint = Paint()
      // ..color = const Color(0xFFDCE8F1).withValues(alpha: 0.65)
      ..color = ColorCodes.cyanColor
      ..style = PaintingStyle.fill;

    final wavePath = Path()
      ..moveTo(0, size.height * 0.62)
      ..cubicTo(
        size.width * 0.25,
        size.height * 0.40,
        size.width * 0.48,
        size.height * 0.88,
        size.width * 0.72,
        size.height * 0.64,
      )
      ..cubicTo(
        size.width * 0.86,
        size.height * 0.52,
        size.width * 0.94,
        size.height * 0.48,
        size.width,
        size.height * 0.55,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(wavePath, wavePaint);

    // Second softer wave
    final secondWavePaint = Paint()
      ..color = ColorCodes.cyanLightColor.withValues(alpha: 0.6)
      ..style = PaintingStyle.fill;

    final secondWave = Path()
      ..moveTo(0, size.height * 0.78)
      ..cubicTo(
        size.width * 0.30,
        size.height * 0.58,
        size.width * 0.62,
        size.height * 0.98,
        size.width,
        size.height * 0.70,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(secondWave, secondWavePaint);
  }

  @override
  bool shouldRepaint(
      covariant GreetingBackgroundPainter oldDelegate,
      ) {
    return false;
  }
}