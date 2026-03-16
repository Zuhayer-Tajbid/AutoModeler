import 'package:flutter/material.dart';



// ─── Constants ────────────────────────────────────────────────────────────────
const _cyan = Color(0xFF00E5FF);
const _bg = Color(0xFF0B0F12);
const _cardBg = Color(0xFF111820);
const _innerCard = Color(0xFF0D1519);
const _border = Color(0xFF1C2D35);

// ─── Screen ───────────────────────────────────────────────────────────────────
class DatasetOverviewScreen extends StatefulWidget {
  const DatasetOverviewScreen({super.key});

  @override
  State<DatasetOverviewScreen> createState() => _DatasetOverviewScreenState();
}

class _DatasetOverviewScreenState extends State<DatasetOverviewScreen> {
  String? _selectedVariable;

  final List<String> _variables = [
    'churn',
    'revenue',
    'session_duration',
    'clicks',
    'conversion_rate',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _DatasetOverviewCard(),
              const SizedBox(height: 16),
              _SelectTargetCard(
                selectedVariable: _selectedVariable,
                variables: _variables,
                onChanged: (val) => setState(() => _selectedVariable = val),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Dataset Overview Card ────────────────────────────────────────────────────
class _DatasetOverviewCard extends StatelessWidget {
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
                child: _StatCard(label: 'NUMBER OF\nROWS', value: '130'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(label: 'NUMBER OF\nCOLUMNS', value: '5'),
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

// ─── Select Target Variable Card ─────────────────────────────────────────────
class _SelectTargetCard extends StatelessWidget {
  final String? selectedVariable;
  final List<String> variables;
  final ValueChanged<String?> onChanged;

  const _SelectTargetCard({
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

// ─── Custom Painters ──────────────────────────────────────────────────────────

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
