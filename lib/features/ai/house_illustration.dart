import 'package:flutter/material.dart';

import '../../app/theme/app_theme.dart';

const _colorByName = {
  'Blanco': Color(0xFFF8FAFC),
  'Gris': Color(0xFF9CA3AF),
  'Beige': Color(0xFFE7D8BF),
  'Negro': Color(0xFF374151),
  'Terracota': Color(0xFFC2410C),
  'Azul': Color(0xFF60A5FA),
  'Verde': Color(0xFF86C29A),
};

const _flatRoofStyles = {'modern', 'minimalist', 'industrial', 'contemporary'};

/// Dibujo esquemático de una casa a partir de los datos del proyecto.
/// Se usa en el modo de demostración; NO es una imagen generada por IA.
class HouseIllustration extends StatelessWidget {
  const HouseIllustration({
    super.key,
    required this.floors,
    required this.styleKey,
    required this.roofType,
    required this.exteriorColor,
    this.showDemoLabel = true,
  });

  final int floors;
  final String styleKey;
  final String roofType;
  final String exteriorColor;
  final bool showDemoLabel;

  bool get flatRoof => roofType.isNotEmpty
      ? roofType == 'Losa plana'
      : _flatRoofStyles.contains(styleKey);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: AspectRatio(
        aspectRatio: 16 / 10,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CustomPaint(
              painter: _HousePainter(
                floors: floors.clamp(1, 3),
                flatRoof: flatRoof,
                wall: _colorByName[exteriorColor] ?? const Color(0xFFF1F5F9),
              ),
            ),
            if (showDemoLabel)
              const Positioned(
                left: 8,
                top: 8,
                child: DemoBadge(
                  text: 'Ilustración de demostración · no generada por IA',
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class DemoBadge extends StatelessWidget {
  const DemoBadge({super.key, required this.text, this.color});

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: (color ?? AppColors.orange).withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _HousePainter extends CustomPainter {
  _HousePainter({
    required this.floors,
    required this.flatRoof,
    required this.wall,
  });

  final int floors;
  final bool flatRoof;
  final Color wall;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    // Cielo y suelo.
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFBFDBFE), Color(0xFFEFF6FF)],
        ).createShader(Offset.zero & size),
    );
    final ground = h * 0.86;
    canvas.drawRect(
      Rect.fromLTWH(0, ground, w, h - ground),
      Paint()..color = const Color(0xFF86C29A),
    );

    final houseW = w * 0.56;
    final left = (w - houseW) / 2;
    final roofH = flatRoof ? h * 0.05 : h * 0.17;
    final floorH = (ground - h * 0.12 - roofH) / floors;
    final top = ground - floorH * floors;
    final outline = Paint()
      ..color = AppColors.navy
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // Paredes.
    final body = Rect.fromLTWH(left, top, houseW, ground - top);
    canvas.drawRect(body, Paint()..color = wall);
    canvas.drawRect(body, outline);
    for (var f = 1; f < floors; f++) {
      final y = ground - floorH * f;
      canvas.drawLine(Offset(left, y), Offset(left + houseW, y), outline);
    }

    // Cubierta.
    final roofPaint = Paint()..color = AppColors.navy;
    if (flatRoof) {
      canvas.drawRect(
        Rect.fromLTWH(left - 8, top - roofH, houseW + 16, roofH),
        roofPaint,
      );
    } else {
      final path = Path()
        ..moveTo(left - 14, top)
        ..lineTo(left + houseW / 2, top - roofH)
        ..lineTo(left + houseW + 14, top)
        ..close();
      canvas.drawPath(path, Paint()..color = const Color(0xFFB45309));
      canvas.drawPath(path, outline);
    }

    // Ventanas y puerta.
    final glass = Paint()..color = const Color(0xFF93C5FD);
    final winW = houseW * 0.16;
    final winH = floorH * 0.38;
    for (var f = 0; f < floors; f++) {
      final yBase = ground - floorH * (f + 1);
      final xs = f == 0
          ? [left + houseW * 0.1, left + houseW * 0.74]
          : [left + houseW * 0.1, left + houseW * 0.42, left + houseW * 0.74];
      for (final x in xs) {
        final r = Rect.fromLTWH(x, yBase + floorH * 0.25, winW, winH);
        canvas.drawRect(r, glass);
        canvas.drawRect(r, outline);
      }
    }
    final doorW = houseW * 0.14;
    final door = Rect.fromLTWH(
      left + houseW / 2 - doorW / 2,
      ground - floorH * 0.62,
      doorW,
      floorH * 0.62,
    );
    canvas.drawRect(door, Paint()..color = const Color(0xFF92400E));
    canvas.drawRect(door, outline);
  }

  @override
  bool shouldRepaint(_HousePainter old) =>
      old.floors != floors || old.flatRoof != flatRoof || old.wall != wall;
}
