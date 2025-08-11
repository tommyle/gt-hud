import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class RPMGaugeWidget extends StatelessWidget {
  final int rpm;
  final int maxRpm;

  const RPMGaugeWidget({
    super.key,
    required this.rpm,
    required this.maxRpm,
  });

  @override
  Widget build(BuildContext context) {
    final rpmPercent = (rpm / maxRpm).clamp(0.0, 1.0);
    final rpmColor = _getRPMColor(rpmPercent);

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(
        minHeight: 100,
        maxHeight: 120,
      ),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.7),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: rpmColor,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // RPM value
          Text(
            '${rpm.toString().padLeft(4, '0')}',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: rpmColor,
              fontFamily: 'monospace',
            ),
          ).animate().scale(
            duration: 150.ms,
            curve: Curves.easeOutBack,
          ),
          
          // RPM label
          Text(
            'RPM',
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey[400],
              fontWeight: FontWeight.w500,
              letterSpacing: 0.8,
            ),
          ),
          
          const SizedBox(height: 6),
          
          // RPM bar with zones
          Container(
            height: 8,
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(4),
            ),
            child: Stack(
              children: [
                // Background zones
                Row(
                  children: [
                    Expanded(
                      flex: 4, // Green zone
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.3),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(4),
                            bottomLeft: Radius.circular(4),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 3, // Yellow zone
                      child: Container(
                        color: Colors.yellow.withOpacity(0.3),
                      ),
                    ),
                    Expanded(
                      flex: 2, // Orange zone
                      child: Container(
                        color: Colors.orange.withOpacity(0.3),
                      ),
                    ),
                    Expanded(
                      flex: 1, // Red zone
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.3),
                          borderRadius: const BorderRadius.only(
                            topRight: Radius.circular(4),
                            bottomRight: Radius.circular(4),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                
                // RPM indicator
                FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: rpmPercent,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.green,
                          Colors.yellow,
                          Colors.orange,
                          Colors.red,
                        ],
                        stops: const [0.0, 0.4, 0.7, 1.0],
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Shift light indicator
          if (rpmPercent > 0.9)
            Container(
              margin: const EdgeInsets.only(top: 4),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.8),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'SHIFT!',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ).animate().fadeIn().scale(),
        ],
      ),
    );
  }

  Color _getRPMColor(double rpmPercent) {
    if (rpmPercent < 0.4) return Colors.green;
    if (rpmPercent < 0.7) return Colors.yellow;
    if (rpmPercent < 0.9) return Colors.orange;
    return Colors.red;
  }
}
