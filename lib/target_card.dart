// ─── Select Target Variable Card ─────────────────────────────────────────────
import 'package:flutter/material.dart';
const _cyan = Color(0xFF00E5FF);
const _bg = Color(0xFF0B0F12);
const _cardBg = Color(0xFF0D1F23);
const _innerCard = Color(0xFF0D1519);
const _border = Color(0xFF1C2D35);
class SelectTargetCard extends StatelessWidget {
  final String? selectedVariable;
  final List<String> variables;
  final ValueChanged<String?> onChanged;

  const SelectTargetCard({super.key, 
    required this.selectedVariable,
    required this.variables,
    required this.onChanged,
  });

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
          // Header row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 28,
                height: 28,
                child: CustomPaint(painter: _TargetIconPainter()),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'SELECT TARGET\nVARIABLE',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.4,
                    height: 1.35,
                    fontFamily: 'monospace',
                  ),
                ),
              ),
              Text(
                'Required',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.35),
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Label
          Text(
            'TARGET COLUMN',
            style: TextStyle(
              color: Colors.white.withOpacity(0.55),
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.6,
              fontFamily: 'monospace',
            ),
          ),
          const SizedBox(height: 10),

          // Dropdown
          _StyledDropdown(
            value: selectedVariable,
            items: variables,
            onChanged: onChanged,
          ),

          const SizedBox(height: 16),

          // Helper text
          Text(
            'The target variable is the output feature you want your model to predict. Ensure it contains the primary metric for this workflow.',
            style: TextStyle(
              color: Colors.white.withOpacity(0.38),
              fontSize: 12.5,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Styled Dropdown ──────────────────────────────────────────────────────────
class _StyledDropdown extends StatelessWidget {
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _StyledDropdown({
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      decoration: BoxDecoration(
        color: _innerCard,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: _border, width: 1.2),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          hint: Text(
            'Choose a variable...',
            style: TextStyle(
              color: Colors.white.withOpacity(0.35),
              fontSize: 14,
            ),
          ),
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Colors.white.withOpacity(0.5),
            size: 22,
          ),
          dropdownColor: const Color(0xFF0F1C22),
          isExpanded: true,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
          ),
          borderRadius: BorderRadius.circular(10),
          items: items
              .map(
                (v) => DropdownMenuItem<String>(
                  value: v,
                  child: Text(
                    v,
                    style: const TextStyle(
                      color: Colors.white,
                      fontFamily: 'monospace',
                      fontSize: 13,
                    ),
                  ),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
/// Concentric circles target icon
class _TargetIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = _cyan
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;

    final center = Offset(size.width / 2, size.height / 2);
    final r = size.width / 2;

    canvas.drawCircle(center, r * 0.95, paint);
    canvas.drawCircle(center, r * 0.60, paint);

    final dotPaint = Paint()
      ..color = _cyan
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, r * 0.18, dotPaint);
  }

  @override
  bool shouldRepaint(_TargetIconPainter old) => false;
}