import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SpeedometerWidget extends StatelessWidget {
  final double speed;
  final double maxSpeed;

  const SpeedometerWidget({
    super.key,
    required this.speed,
    required this.maxSpeed,
  });

  @override
  Widget build(BuildContext context) {
    final speedPercent = (speed / maxSpeed).clamp(0.0, 1.0);
    final speedColor = _getSpeedColor(speedPercent);

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(
        minHeight: 120,
        maxHeight: 140,
      ),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.7),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: speedColor,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // Speed value
          Text(
            '${speed.toInt()}',
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: speedColor,
              fontFamily: 'monospace',
            ),
          ).animate().scale(
            duration: 200.ms,
            curve: Curves.easeOutBack,
          ),
          
          // Speed unit
          Text(
            'KM/H',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[400],
              fontWeight: FontWeight.w500,
              letterSpacing: 1.2,
            ),
          ),
          
          const SizedBox(height: 8),
          
          // Speed bar
          Container(
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(2),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: speedPercent,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.green,
                      Colors.yellow,
                      Colors.orange,
                      Colors.red,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getSpeedColor(double speedPercent) {
    if (speedPercent < 0.3) return Colors.green;
    if (speedPercent < 0.6) return Colors.yellow;
    if (speedPercent < 0.8) return Colors.orange;
    return Colors.red;
  }
}
