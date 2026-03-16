import 'dart:convert';

import 'package:auto_ml/dataset_card.dart';
import 'package:auto_ml/load_screen.dart';
import 'package:auto_ml/target_card.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// ─── Constants ───────────────────────────────────────────────────────────────
const _cyan = Color(0xFF00E5FF);
const _bg = Color(0xFF090E10);
const _cardBg = Color(0xFF0D1F23);
const _tileBg = Color(0xFF0F1E22);
const _borderColor = Color(0xFF1A3038);

// ─── Data model ──────────────────────────────────────────────────────────────
enum EncodingType { nominal, ordinal }
Map<String, EncodingType?> columnEncoding = {};
class FeatureColumn {
  final String name;

  EncodingType encoding;

  FeatureColumn({
    required this.name,

    this.encoding = EncodingType.nominal,
  });
}

// ─── Screen ──────────────────────────────────────────────────────────────────
class ConfigurePipelineScreen extends StatefulWidget {
  const ConfigurePipelineScreen({super.key});

  @override
  State<ConfigurePipelineScreen> createState() =>
      _ConfigurePipelineScreenState();
}

class _ConfigurePipelineScreenState extends State<ConfigurePipelineScreen> {
  final TextEditingController _searchController = TextEditingController();
  String? _selectedVariable;
int rows = 0;
int columns = 0;

List<String> allColumns = [];
List<String> categoricalColumns = [];
List<FeatureColumn> features = [];



@override
void initState() {
  super.initState();
  fetchDatasetInfo();
}


  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }



Future<void> fetchDatasetInfo() async {
  final url = Uri.parse("https://auto-ml-mt2y.onrender.com/dataset-info/");

  final response = await http.get(url);
print(response.body);
  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);

    setState(() {
      rows = data["rows"] ?? 0;
columns = data["columns"] ?? 0;

     allColumns = List<String>.from(data["column_names"] ?? []);
categoricalColumns = List<String>.from(data["categorical_columns"] ?? []);
  features = categoricalColumns
      .map((col) => FeatureColumn(name: col))
      .toList();
    });

    print(allColumns.length);
  } else {
    print("Failed to load dataset info");
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true,title: Text(
                'CONFIGURE PIPELINE',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.8,
                  fontFamily: 'monospace',
                ),
              ),),
      backgroundColor: _bg,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                 DatasetOverviewCard(rows: rows,columns: columns,),
                    const SizedBox(height: 16),
                     SelectTargetCard(
                selectedVariable: _selectedVariable,
                variables: allColumns,
                onChanged: (val) => setState(() => _selectedVariable = val),
              ),
              SizedBox(height: 28,),
                    _CategoricalHeader(columnCount: categoricalColumns.length),
                    const SizedBox(height: 16),
                categoricalColumns.isEmpty?  Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text('No categorical columns in dataset',style: TextStyle(color: Colors.white),),
                )  :ListView.builder(
                        shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
                      itemCount: categoricalColumns.length,
                      itemBuilder: (context, index) {
                                  final f = features[index];
                    
                    return  Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _FeatureTile(
                          feature: f,
                         
                          onEncoding: (enc) =>
                              setState(() => f.encoding = enc),
                        ),
                      );
                      }
                      ),
            
                    const SizedBox(height: 12),
                    _ProTipCard(),
                    const SizedBox(height: 24),
                       _TrainButton(selectedVariable: _selectedVariable,features: features,),
                  ],
                ),
              ),
            ),
         
          ],
        ),
      ),
    );
  }
}



// ─── Categorical Header ───────────────────────────────────────────────────────
class _CategoricalHeader extends StatelessWidget {
  final int columnCount;
  const _CategoricalHeader({required this.columnCount});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Shape cluster icon
        SizedBox(
          width: 32,
          height: 32,
          child: CustomPaint(painter: _ShapeClusterPainter()),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Text(
            'CATEGORICAL\nFEATURES',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.4,
              height: 1.3,
              fontFamily: 'monospace',
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: _cardBg,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: _borderColor),
          ),
          child: Text(
            '$columnCount Columns\nDetected',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 11.5,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Feature Tile ─────────────────────────────────────────────────────────────
class _FeatureTile extends StatelessWidget {
  final FeatureColumn feature;

  final ValueChanged<EncodingType> onEncoding;

  const _FeatureTile({
    required this.feature,

    required this.onEncoding,
  });

  @override
  Widget build(BuildContext context) {


    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: _tileBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color:  _borderColor ,
          width: 1.2,
        ),
      ),
      child: Row(
        children: [
      
                Expanded(
                  child: Text(
                    feature.name,
                    style: TextStyle(
                      color:  Colors.white,
                         
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                      fontFamily: 'monospace',
                    ),
                  ),
                ),
          const SizedBox(width: 10),
          // Encoding toggle
          _EncodingToggle(
            selected: feature.encoding,

            onSelect: onEncoding,
          ),
        ],
      ),
    );
  }

}

// ─── Encoding Toggle ──────────────────────────────────────────────────────────
class _EncodingToggle extends StatelessWidget {
  final EncodingType selected;

  final ValueChanged<EncodingType> onSelect;

  const _EncodingToggle({
    required this.selected,

    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _toggleBtn('NOMINAL', EncodingType.nominal),
        const SizedBox(width: 6),
        _toggleBtn('ORDINAL', EncodingType.ordinal),
      ],
    );
  }

  Widget _toggleBtn(String label, EncodingType type) {
final isActive = selected == type;

    return GestureDetector(
      onTap:() => onSelect(type) ,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: isActive ? _cyan : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
        color: isActive
    ? Colors.black
    : Colors.white.withOpacity(0.55),
               
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
      color: isActive
    ? Colors.black
    : Colors.white.withOpacity(0.55),
            fontSize: 10,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.8,
            fontFamily: 'monospace',
          ),
        ),
      ),
    );
  }
}

// ─── Pro Tip Card ─────────────────────────────────────────────────────────────
class _ProTipCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _cyan.withOpacity(0.25), width: 1.2),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: _cyan.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.info_outline, color: _cyan, size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'PRO TIP',
                  style: TextStyle(
                    color: _cyan,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.5,
                    fontFamily: 'monospace',
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Ordinal encoding is best for categorical data where the order matters (e.g., Low, Medium, High). Nominal encoding (One-Hot) is best for categories with no inherent ranking.',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: 13,
                    height: 1.55,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Train Button ─────────────────────────────────────────────────────────────
class _TrainButton extends StatelessWidget {

final String? selectedVariable;
final List<FeatureColumn> features;
const _TrainButton({required this.selectedVariable, required this.features});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
       if(selectedVariable==null){
   ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: _cyan.withOpacity(0.15),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: Row(
          children: [
            const Icon(Icons.check_circle_outline, color: _cyan, size: 18),
            const SizedBox(width: 10),
            Text(
              'Please select target variable',
              style: TextStyle(
                color: _cyan,
                fontFamily: 'monospace',
                fontSize: 13,
              ),
            ),
          ],
        ),
        duration: const Duration(seconds: 2),
      ),
    );
    return;
       }

Navigator.push(context, MaterialPageRoute(builder: (context) => LoadScreen(features: features, target: selectedVariable!),));


      },
      child: Container(
        width: double.infinity,
        height: 62,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
        decoration: BoxDecoration(
          color: _cyan,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: _cyan.withOpacity(0.35),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'TRAIN MODELS',
              style: TextStyle(
                color: Colors.black,
                fontSize: 15,
                fontWeight: FontWeight.w900,
                letterSpacing: 2.5,
                fontFamily: 'monospace',
              ),
            ),
            SizedBox(width: 10),
            Icon(Icons.bolt, color: Colors.black, size: 22),
          ],
        ),
      ),
    );
  }
}

// ─── Custom Painters ──────────────────────────────────────────────────────────



/// Triangle + square cluster icon
class _ShapeClusterPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cyanPaint = Paint()
      ..color = _cyan
      ..style = PaintingStyle.fill;

    final dimPaint = Paint()
      ..color = _cyan.withOpacity(0.4)
      ..style = PaintingStyle.fill;

    // Triangle (top)
    final triPath = Path()
      ..moveTo(size.width * 0.5, 0)
      ..lineTo(size.width * 0.88, size.height * 0.52)
      ..lineTo(size.width * 0.12, size.height * 0.52)
      ..close();
    canvas.drawPath(triPath, cyanPaint);

    // Square (bottom-left)
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, size.height * 0.58, size.width * 0.42, size.height * 0.42),
        const Radius.circular(3),
      ),
      dimPaint,
    );

    // Square (bottom-right)
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.52, size.height * 0.58, size.width * 0.42, size.height * 0.42),
        const Radius.circular(3),
      ),
      dimPaint,
    );
  }

  @override
  bool shouldRepaint(_ShapeClusterPainter old) => false;
}
