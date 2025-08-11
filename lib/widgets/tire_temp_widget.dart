import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class TireTempWidget extends StatelessWidget {
  final double tireTempFL;
  final double tireTempFR;
  final double tireTempRL;
  final double tireTempRR;
  final double tireWearFL;
  final double tireWearFR;
  final double tireWearRL;
  final double tireWearRR;

  const TireTempWidget({
    super.key,
    required this.tireTempFL,
    required this.tireTempFR,
    required this.tireTempRL,
    required this.tireTempRR,
    required this.tireWearFL,
    required this.tireWearFR,
    required this.tireWearRL,
    required this.tireWearRR,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.7),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.orange[600]!,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // Title
          Text(
            'TIRES',
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey[400],
              fontWeight: FontWeight.w500,
              letterSpacing: 1.0,
            ),
          ),
          
          const SizedBox(height: 6),
          
          // Tire layout (top view)
          Row(
            children: [
              // Front left
              Expanded(
                child: _TireIndicator(
                  temp: tireTempFL,
                  wear: tireWearFL,
                  label: 'FL',
                ),
              ),
              const SizedBox(width: 4),
              // Front right
              Expanded(
                child: _TireIndicator(
                  temp: tireTempFR,
                  wear: tireWearFR,
                  label: 'FR',
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 4),
          
          Row(
            children: [
              // Rear left
              Expanded(
                child: _TireIndicator(
                  temp: tireTempRL,
                  wear: tireWearRL,
                  label: 'RL',
                ),
              ),
              const SizedBox(width: 4),
              // Rear right
              Expanded(
                child: _TireIndicator(
                  temp: tireTempRR,
                  wear: tireWearRR,
                  label: 'RR',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TireIndicator extends StatelessWidget {
  final double temp;
  final double wear;
  final String label;

  const _TireIndicator({
    required this.temp,
    required this.wear,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final tempColor = _getTempColor(temp);
    final wearColor = _getWearColor(wear);

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: tempColor,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // Label
          Text(
            label,
            style: TextStyle(
              fontSize: 8,
              color: Colors.grey[400],
              fontWeight: FontWeight.w500,
            ),
          ),
          
          // Temperature
          Text(
            '${temp.toInt()}°',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: tempColor,
              fontFamily: 'monospace',
            ),
          ).animate().scale(
            duration: 150.ms,
            curve: Curves.easeOutBack,
          ),
          
          // Wear indicator
          Container(
            height: 3,
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(1.5),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: wear / 100.0,
              child: Container(
                decoration: BoxDecoration(
                  color: wearColor,
                  borderRadius: BorderRadius.circular(1.5),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getTempColor(double temp) {
    if (temp < 70) return Colors.blue; // Too cold
    if (temp < 80) return Colors.green; // Good
    if (temp < 100) return Colors.yellow; // Warm
    if (temp < 120) return Colors.orange; // Hot
    return Colors.red; // Too hot
  }

  Color _getWearColor(double wear) {
    if (wear < 20) return Colors.green; // New
    if (wear < 50) return Colors.yellow; // Used
    if (wear < 80) return Colors.orange; // Worn
    return Colors.red; // Critical
  }
}
