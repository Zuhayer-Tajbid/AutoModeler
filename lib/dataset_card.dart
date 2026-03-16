// ─── Dataset Overview Card ────────────────────────────────────────────────────
import 'package:flutter/material.dart';
// ─── Constants ────────────────────────────────────────────────────────────────
const _cyan = Color(0xFF00E5FF);
const _bg = Color(0xFF0B0F12);
const _cardBg = Color(0xFF0D1F23);
const _innerCard = Color(0xFF0D1519);
const _border = Color(0xFF1C2D35);

class DatasetOverviewCard extends StatelessWidget {
  const DatasetOverviewCard({super.key, required this.rows, required this.columns,});
final int rows;
final int  columns;
  
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _border, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              SizedBox(
                width: 26,
                height: 26,
                child: CustomPaint(painter: _StackedLayersPainter()),
              ),
              const SizedBox(width: 10),
              const Text(
                'DATASET OVERVIEW',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.8,
                  fontFamily: 'monospace',
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Stats row
          Row(
            children: [
              Expanded(
                child: _StatCard(label: 'NUMBER OF\nROWS', value: '$rows'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(label: 'NUMBER OF\nCOLUMNS', value: '$columns'),
              ),
            ],
          ),
        ],
      ),
    );
  }
  
}

// ─── Stat Card ────────────────────────────────────────────────────────────────
class _StatCard extends StatelessWidget {
  final String label;
  final String value;

  const _StatCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
      decoration: BoxDecoration(
        color: _innerCard,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: _border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.45),
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.0,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: _cyan,
              fontSize: 32,
              fontWeight: FontWeight.w300,
              letterSpacing: -0.5,
            ),
          ),
        ],
      ),
    );
  }
  
}


/// Stacked layers / database icon
class _StackedLayersPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = _cyan
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;

    final w = size.width;
    final h = size.height;

    // Three horizontal oval layers
    void drawLayer(double cy) {
      final rect = Rect.fromCenter(
        center: Offset(w / 2, cy),
        width: w * 0.9,
        height: h * 0.22,
      );
      canvas.drawOval(rect, paint);
    }

    drawLayer(h * 0.2);
    drawLayer(h * 0.5);
    drawLayer(h * 0.8);

    // Vertical side lines connecting layers
    final sidePaint = Paint()
      ..color = _cyan
      ..strokeWidth = 1.6;

    canvas.drawLine(Offset(w * 0.05, h * 0.2), Offset(w * 0.05, h * 0.8), sidePaint);
    canvas.drawLine(Offset(w * 0.95, h * 0.2), Offset(w * 0.95, h * 0.8), sidePaint);
  }

  @override
  bool shouldRepaint(_StackedLayersPainter old) => false;
}