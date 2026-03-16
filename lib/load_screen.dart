import 'dart:convert';

import 'package:auto_ml/classification_leaderboard.dart';
import 'package:auto_ml/configure_pipeline_screen.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:loading_animation_widget/loading_animation_widget.dart';

class LoadScreen extends StatefulWidget {
  const LoadScreen({super.key, required this.features, required this.target});
 final List<FeatureColumn> features;
  final String target;
  @override
  State<LoadScreen> createState() => _LoadScreenState();
}

class _LoadScreenState extends State<LoadScreen> {
    static const Color _cyan = Color(0xFF00E5FF);
  static const Color _bg = Color(0xFF090E10);

 @override
  void initState() {
    // TODO: implement initState
    super.initState();
    runPipeline();
  } 

Future<void> runPipeline() async {

  const minLoadingTime = Duration(seconds: 3);

  final startTime = DateTime.now();

  List<String> nominal = widget.features
      .where((f) => f.encoding == EncodingType.nominal)
      .map((f) => f.name)
      .toList();

  List<String> ordinal = widget.features
      .where((f) => f.encoding == EncodingType.ordinal)
      .map((f) => f.name)
      .toList();

  final body = {
    "target": widget.target,
    "nominal_columns": nominal,
    "ordinal_columns": ordinal,
  };

  final response = await http.post(
    Uri.parse("https://auto-ml-mt2y.onrender.com/run-pipeline/"),
    headers: {"Content-Type": "application/json"},
    body: jsonEncode(body),
  );


  final elapsed = DateTime.now().difference(startTime);

    // wait remaining time if API finished too fast
  if (elapsed < minLoadingTime) {
    await Future.delayed(minLoadingTime - elapsed);
  }

  if (!mounted) return;


  if (response.statusCode == 200) {

final data = jsonDecode(response.body);

Map<String, dynamic> scores = Map<String, dynamic>.from(data["scores"]);

final sortedScores = scores.entries.toList()
  ..sort((a, b) => b.value.compareTo(a.value)); // descending
final sortedMap = Map.fromEntries(sortedScores);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ClassificationScreen(
          type: data["problem_type"],
          models: sortedMap,
        ),
      ),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            LoadingAnimationWidget.twoRotatingArc(color: _cyan, size: 100),
            SizedBox(height: 20,),
             Padding(
               padding: const EdgeInsets.all(20),
               child: Text(
                           'Analyzing your dataset and training models...',
                           style: TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.normal,
                letterSpacing: 1.5,
                fontFamily: 'monospace',
                           ),
                           textAlign: TextAlign.center,),
             )
            //LoadingAnimationWidget.hexagonDots(color: _cyan, size:50 )
          ],
        ),
      ),
    );
  }
}