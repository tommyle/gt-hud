import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class GForceWidget extends StatelessWidget {
  final double lateralG;
  final double longitudinalG;
  final double gForce;

  const GForceWidget({
    super.key,
    required this.lateralG,
    required this.longitudinalG,
    required this.gForce,
  });

  @override
  Widget build(BuildContext context) {
    final maxG = 3.0;
    final lateralGPercent = (lateralG / maxG).clamp(-1.0, 1.0);
    final longitudinalGPercent = (longitudinalG / maxG).clamp(-1.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.7),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.cyan[600]!,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // Title
          Text(
            'G-FORCE',
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey[400],
              fontWeight: FontWeight.w500,
              letterSpacing: 1.0,
            ),
          ),
          
          const SizedBox(height: 6),
          
          // G-force display
          Text(
            '${gForce.toStringAsFixed(1)}G',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: _getGForceColor(gForce),
              fontFamily: 'monospace',
            ),
          ).animate().scale(
            duration: 200.ms,
            curve: Curves.easeOutBack,
          ),
          
          const SizedBox(height: 8),
          
          // G-force indicator (cross shape)
          SizedBox(
            width: 40,
            height: 40,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Center dot
                Container(
                  width: 4,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[400],
                    shape: BoxShape.circle,
                  ),
                ),
                
                // Lateral G (left-right)
                Positioned(
                  left: 2 + (lateralGPercent * 16),
                  top: 18,
                  child: Container(
                    width: 4,
                    height: 4,
                    decoration: BoxDecoration(
                      color: _getGForceColor(lateralG.abs()),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                
                // Longitudinal G (up-down)
                Positioned(
                  left: 18,
                  top: 2 + (longitudinalGPercent * 16),
                  child: Container(
                    width: 4,
                    height: 4,
                    decoration: BoxDecoration(
                      color: _getGForceColor(longitudinalG.abs()),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                
                // Grid lines
                Positioned(
                  left: 0,
                  top: 18,
                  child: Container(
                    width: 40,
                    height: 1,
                    color: Colors.grey[700],
                  ),
                ),
                Positioned(
                  left: 18,
                  top: 0,
                  child: Container(
                    width: 1,
                    height: 40,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 4),
          
          // G-force labels
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'LAT: ${lateralG.toStringAsFixed(1)}',
                style: TextStyle(
                  fontSize: 8,
                  color: Colors.grey[400],
                  fontFamily: 'monospace',
                ),
              ),
              Text(
                'LONG: ${longitudinalG.toStringAsFixed(1)}',
                style: TextStyle(
                  fontSize: 8,
                  color: Colors.grey[400],
                  fontFamily: 'monospace',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getGForceColor(double gForce) {
    if (gForce < 1.0) return Colors.green;
    if (gForce < 2.0) return Colors.yellow;
    if (gForce < 2.5) return Colors.orange;
    return Colors.red;
  }
}
