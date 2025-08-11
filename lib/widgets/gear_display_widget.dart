import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class GearDisplayWidget extends StatelessWidget {
  final int gear;
  final double throttle;
  final double brake;

  const GearDisplayWidget({
    super.key,
    required this.gear,
    required this.throttle,
    required this.brake,
  });

  @override
  Widget build(BuildContext context) {
    final gearText = gear == 0 ? 'R' : gear == -1 ? 'N' : gear.toString();
    final gearColor = _getGearColor(gear);

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(
        minHeight: 80,
        maxHeight: 100,
      ),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.7),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: gearColor,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // Gear display
          Text(
            gearText,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: gearColor,
              fontFamily: 'monospace',
            ),
          ).animate().scale(
            duration: 200.ms,
            curve: Curves.easeOutBack,
          ),
          
          const SizedBox(height: 8),
          
          // Throttle and brake bars
          Row(
            children: [
              // Throttle bar
              Expanded(
                child: Column(
                  children: [
                    Text(
                      'THR',
                      style: TextStyle(
                        fontSize: 8,
                        color: Colors.grey[400],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Container(
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.grey[800],
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.bottomCenter,
                        heightFactor: throttle,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                                Colors.green,
                                Colors.green.withOpacity(0.7),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(width: 4),
              
              // Brake bar
              Expanded(
                child: Column(
                  children: [
                    Text(
                      'BRK',
                      style: TextStyle(
                        fontSize: 8,
                        color: Colors.grey[400],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Container(
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.grey[800],
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.bottomCenter,
                        heightFactor: brake,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                                Colors.red,
                                Colors.red.withOpacity(0.7),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getGearColor(int gear) {
    if (gear == 0) return Colors.red; // Reverse
    if (gear == -1) return Colors.yellow; // Neutral
    if (gear >= 1 && gear <= 3) return Colors.green; // Low gears
    if (gear >= 4 && gear <= 6) return Colors.blue; // Mid gears
    return Colors.purple; // High gears
  }
}
