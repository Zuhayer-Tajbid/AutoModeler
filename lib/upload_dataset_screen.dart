
import 'dart:ui';

import 'package:auto_ml/configure_pipeline_screen.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;


class UploadDatasetScreen extends StatefulWidget {
  const UploadDatasetScreen({super.key});

  @override
  State<UploadDatasetScreen> createState() => _UploadDatasetScreenState();
}

class _UploadDatasetScreenState extends State<UploadDatasetScreen>
    with TickerProviderStateMixin {
  static const Color _cyan = Color(0xFF00E5FF);
  static const Color _bg = Color(0xFF090E10);
  static const Color _cardBg = Color(0xFF0D1518);
  static const Color _navBg = Color(0xFF111920);

  bool _isDragging = false;
  bool isLoading=false;
  String? _pickedFileName;
PlatformFile? selectedFile;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnim;

  late AnimationController _borderController;
  late Animation<double> _borderAnim;

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _pulseAnim = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _borderController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    _borderAnim = Tween<double>(begin: 0.0, end: 1.0).animate(_borderController);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _borderController.dispose();
    super.dispose();
  }


Future<void> pickCSV() async{
  FilePickerResult? result=await FilePicker.platform.pickFiles(
    type: FileType.custom,
    allowedExtensions: ['csv'],
      withData: true,
  );
if(result!=null){
   setState(() {
      selectedFile = result.files.first;
      _pickedFileName=selectedFile!.name;
    });
    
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
              'CSV file picked',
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

}

}

Future uploadCSV(PlatformFile file) async {

  var uri = Uri.parse("https://auto-ml-mt2y.onrender.com/upload-csv/");

  var request = http.MultipartRequest("POST", uri);

  request.files.add(
    await http.MultipartFile.fromPath(
      "file",
      file.path!,
    ),
  );

setState(() {
  isLoading=true;
});

  var response = await request.send();

  var responseBody = await response.stream.bytesToString();

if (response.statusCode == 200) {
  setState(() {
  isLoading=false;
});

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => ConfigurePipelineScreen(),
    ),
  );
}
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 30,),
            Text(
            'UPLOAD DATASET',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w800,
              letterSpacing: 2.5,
              fontFamily: 'monospace',
            ),
          ),
          SizedBox(height: 60,),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 48),
                    _buildDropZone(),
                    const SizedBox(height: 28),
                    _buildInfoBadge(),
                    const Spacer(),
                  ],
                ),
              ),
            ),
           isLoading?    Text(
                          'Please wait untill file is uploaded',
                          style: TextStyle(
                            color: _cyan.withOpacity(0.6),
                            fontSize: 13,
                            fontFamily: 'monospace',
                          ),
                        ):Container(),
          
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 30),
            child: InkWell(
              onTap:() async {

    if (selectedFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please select a CSV file first")),
      );
      return;
    }

    await uploadCSV(selectedFile!);

  },
              child: Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color:  _cyan ,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child:isLoading?CircularProgressIndicator(
  strokeWidth: 6.0,
  valueColor: AlwaysStoppedAnimation<Color>(Colors.black),
  backgroundColor: Colors.grey[300],
): Icon(
                      Icons.upload_outlined,
                      color: Colors.black ,
                      size: 30,
                    ),
                  ),
            ),
          )
          ],
        ),
      ),
    );
  }




  Widget _buildDropZone() {
    return GestureDetector(
      onTap: pickCSV,
      child: AnimatedBuilder(
        animation: _borderAnim,
        builder: (context, child) {
          return CustomPaint(
            painter: _DashedBorderPainter(
              progress: _borderAnim.value,
              color: _isDragging ? _cyan : _cyan.withOpacity(0.6),
              isDragging: _isDragging,
            ),
            child: Container(
              width: double.infinity,
              height: 320,
              decoration: BoxDecoration(
                color: _isDragging
                    ? _cyan.withOpacity(0.05)
                    : _cardBg,
                borderRadius: BorderRadius.circular(4),
              ),
              child: child,
            ),
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildPlusButton(),
            const SizedBox(height: 28),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _pickedFileName != null
                  ? Column(
                      key: const ValueKey('picked'),
                      children: [
                        Text(
                          _pickedFileName!,
                          style: const TextStyle(
                            color: _cyan,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            fontFamily: 'monospace',
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Ready to upload',
                          style: TextStyle(
                            color: _cyan.withOpacity(0.6),
                            fontSize: 13,
                            fontFamily: 'monospace',
                          ),
                        ),
                      ],
                    )
                  : Column(
                      key: const ValueKey('empty'),
                      children: [
                        const Text(
                          'Tap to pick .CSV file',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.2,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Select your ML training data source',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.4),
                            fontSize: 13.5,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlusButton() {
    return AnimatedBuilder(
      animation: _pulseAnim,
      builder: (context, child) {
        return Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: const Color(0xFF1A2830),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: _cyan.withOpacity(0.15 * _pulseAnim.value),
                blurRadius: 24,
                spreadRadius: 4,
              ),
            ],
          ),
          child: Icon(
            _pickedFileName != null ? Icons.check : Icons.add,
            color: _pickedFileName != null ? _cyan : Colors.white,
            size: 32,
          ),
        );
      },
    );
  }

  Widget _buildInfoBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.info_outline, color: _cyan, size: 16),
          const SizedBox(width: 10),
          Text(
            'SUPPORTS FILES UP TO 50MB',
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.4,
              fontFamily: 'monospace',
            ),
          ),
        ],
      ),
    );
  }

}

/// Custom painter for animated dashed border with corner brackets
class _DashedBorderPainter extends CustomPainter {
  final double progress;
  final Color color;
  final bool isDragging;

  _DashedBorderPainter({
    required this.progress,
    required this.color,
    required this.isDragging,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    const double cornerLen = 24.0;
    const double dashLen = 8.0;
    const double gapLen = 6.0;
    const double r = 4.0;

    // Draw corner brackets
    final cornerPaint = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.square;

    // Top-left
    canvas.drawLine(Offset(0, cornerLen), Offset(0, r), cornerPaint);
    canvas.drawLine(Offset(r, 0), Offset(cornerLen, 0), cornerPaint);

    // Top-right
    canvas.drawLine(Offset(size.width - cornerLen, 0), Offset(size.width - r, 0), cornerPaint);
    canvas.drawLine(Offset(size.width, r), Offset(size.width, cornerLen), cornerPaint);

    // Bottom-left
    canvas.drawLine(Offset(0, size.height - cornerLen), Offset(0, size.height - r), cornerPaint);
    canvas.drawLine(Offset(r, size.height), Offset(cornerLen, size.height), cornerPaint);

    // Bottom-right
    canvas.drawLine(Offset(size.width - cornerLen, size.height), Offset(size.width - r, size.height), cornerPaint);
    canvas.drawLine(Offset(size.width, size.height - r), Offset(size.width, size.height - cornerLen), cornerPaint);

    // Draw animated dashes between corners
    _drawDashedLine(
      canvas, paint,
      Offset(cornerLen, 0), Offset(size.width - cornerLen, 0),
      dashLen, gapLen,
    );
    _drawDashedLine(
      canvas, paint,
      Offset(size.width, cornerLen), Offset(size.width, size.height - cornerLen),
      dashLen, gapLen,
    );
    _drawDashedLine(
      canvas, paint,
      Offset(size.width - cornerLen, size.height), Offset(cornerLen, size.height),
      dashLen, gapLen,
    );
    _drawDashedLine(
      canvas, paint,
      Offset(0, size.height - cornerLen), Offset(0, cornerLen),
      dashLen, gapLen,
    );
  }

  void _drawDashedLine(
    Canvas canvas,
    Paint paint,
    Offset start,
    Offset end,
    double dashLen,
    double gapLen,
  ) {
    final dx = end.dx - start.dx;
    final dy = end.dy - start.dy;
    final length = (Offset(dx, dy)).distance;
    final unitX = dx / length;
    final unitY = dy / length;

    double drawn = 0;
    bool drawing = true;

    while (drawn < length) {
      final segLen = drawing ? dashLen : gapLen;
      final next = (drawn + segLen).clamp(0.0, length);
      if (drawing) {
        canvas.drawLine(
          Offset(start.dx + unitX * drawn, start.dy + unitY * drawn),
          Offset(start.dx + unitX * next, start.dy + unitY * next),
          paint,
        );
      }
      drawn = next;
      drawing = !drawing;
    }
  }

  @override
  bool shouldRepaint(_DashedBorderPainter old) =>
      old.progress != progress || old.color != color || old.isDragging != isDragging;
}
