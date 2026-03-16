import 'package:flutter/material.dart';


class ClassificationScreen extends StatelessWidget {
  const ClassificationScreen({super.key,required this.type,required this.models});

  final String type;
  final Map<String,dynamic> models;

  @override
  Widget build(BuildContext context) {

   
    return Scaffold(
      backgroundColor: const Color(0xFF0A1628),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              _buildCurrentTaskCard(type),
              const SizedBox(height: 32),
              _buildLeaderboardHeader(),
              const SizedBox(height: 16),
              _buildLeaderboardList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentTaskCard(String type) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF0D2137),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF1A3A55),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'CURRENT TASK',
                    style: TextStyle(
                      color: Color(0xFF00D4D4),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 6),
                 Text(
                   type[0].toUpperCase() + type.substring(1).toLowerCase(),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFF0A2540),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: const Color(0xFF1A3A55),
                    width: 1,
                  ),
                ),
                child: const Icon(
                  Icons.analytics_outlined,
                  color: Color(0xFF00D4D4),
                  size: 22,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Gradient preview area
          Container(
            height: 80,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: const LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  Color(0xFF0A2540),
                  Color(0xFF00A8A8),
                  Color(0xFF0A3A4A),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeaderboardHeader() {
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Leaderboard',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: const Color(0xFF00D4D4),
              width: 1,
            ),
          ),
          child: const Text(
            'Sorted by Accuracy',
            style: TextStyle(
              color: Color(0xFF00D4D4),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLeaderboardList() {


    return Column(
        children: models.entries.map((entry) {

    String modelName = entry.key;
    double score = entry.value;
return Padding(padding: EdgeInsets.only(bottom: 12),child: _ModelCard(modelName: modelName, score: "${score.toStringAsFixed(2)}%"),);
    // return ListTile(
    //   title: Text(modelName),
    //   trailing: Text("${score.toStringAsFixed(2)}%"),
    // );

  }).toList(),
      // children: models
      //     .map((model) => Padding(
      //           padding: const EdgeInsets.only(bottom: 12),
      //           child: _ModelCard(model: model),
      //         ))
      //     .toList(),
    );
  }
}



class _ModelCard extends StatelessWidget {
  final String modelName;
  final String score;

  const _ModelCard({required this.modelName,required this.score});

  @override
  Widget build(BuildContext context) {
    const Map<String, IconData> modelIcons = {
  'Logistic Regression': Icons.show_chart,
  'Decision Tree': Icons.account_tree_outlined,
  'Random Forest': Icons.park,
  'KNN': Icons.grain,
  'Linear Regression': Icons.trending_up,
}; 
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      decoration: BoxDecoration(
        color: const Color(0xFF0D2137),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFF1A3A55),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Icon box
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFF0A3050),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              modelIcons[modelName],
              color: const Color(0xFF00D4D4),
              size: 24,
            ),
          ),
          const SizedBox(width: 14),
          // Name + subtitle
          Expanded(
            child: Text(
                  modelName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
          ),
          // Accuracy
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                score,
                style: const TextStyle(
                  color: Color(0xFF00D4D4),
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.5,
                ),
              ),
              const Text(
                'ACCURACY',
                style: TextStyle(
                  color: Color(0xFF5A7A9A),
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
