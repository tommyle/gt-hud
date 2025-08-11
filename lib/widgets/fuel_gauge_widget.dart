import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class FuelGaugeWidget extends StatelessWidget {
  final double fuel;
  final double maxFuel;

  const FuelGaugeWidget({
    super.key,
    required this.fuel,
    required this.maxFuel,
  });

  @override
  Widget build(BuildContext context) {
    final fuelPercent = (fuel / maxFuel).clamp(0.0, 1.0);
    final fuelColor = _getFuelColor(fuelPercent);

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
          color: fuelColor,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // Fuel level
          Text(
            '${fuel.toInt()}%',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: fuelColor,
              fontFamily: 'monospace',
            ),
          ).animate().scale(
            duration: 200.ms,
            curve: Curves.easeOutBack,
          ),
          
          // Fuel label
          Text(
            'FUEL',
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey[400],
              fontWeight: FontWeight.w500,
              letterSpacing: 1.0,
            ),
          ),
          
          const SizedBox(height: 6),
          
          // Fuel gauge
          Container(
            height: 12,
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(6),
            ),
            child: Stack(
              children: [
                // Background zones
                Row(
                  children: [
                    Expanded(
                      flex: 6, // Green zone
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.3),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(6),
                            bottomLeft: Radius.circular(6),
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
                      flex: 1, // Red zone
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.3),
                          borderRadius: const BorderRadius.only(
                            topRight: Radius.circular(6),
                            bottomRight: Radius.circular(6),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                
                // Fuel level indicator
                FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: fuelPercent,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.green,
                          Colors.yellow,
                          Colors.orange,
                          Colors.red,
                        ],
                        stops: const [0.0, 0.6, 0.9, 1.0],
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Low fuel warning
          if (fuelPercent < 0.15)
            Container(
              margin: const EdgeInsets.only(top: 4),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.8),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'LOW FUEL',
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

  Color _getFuelColor(double fuelPercent) {
    if (fuelPercent > 0.6) return Colors.green;
    if (fuelPercent > 0.3) return Colors.yellow;
    if (fuelPercent > 0.15) return Colors.orange;
    return Colors.red;
  }
}
