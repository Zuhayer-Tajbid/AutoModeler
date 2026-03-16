import 'package:auto_ml/configure_pipeline_screen.dart';
import 'package:auto_ml/load_screen.dart';
import 'package:auto_ml/spalsh_screen.dart';
import 'package:auto_ml/upload_dataset_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Upload Dataset',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF090E10),
      ),
      home: SplashScreen()
      //LoadScreen()
      //ConfigurePipelineScreen(),
      //const UploadDatasetScreen(),
    );
  }
}

