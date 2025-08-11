import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class DRSKERSWidget extends StatelessWidget {
  final bool drsEnabled;
  final bool drsAvailable;
  final bool kersEnabled;
  final double kersLevel;

  const DRSKERSWidget({
    super.key,
    required this.drsEnabled,
    required this.drsAvailable,
    required this.kersEnabled,
    required this.kersLevel,
  });

  @override
  Widget build(BuildContext context) {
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
          color: Colors.purple[600]!,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // DRS indicator
          Row(
            children: [
              Text(
                'DRS',
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey[400],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 4),
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: drsEnabled 
                      ? Colors.green 
                      : drsAvailable 
                          ? Colors.yellow 
                          : Colors.grey[600],
                  shape: BoxShape.circle,
                ),
              ).animate().scale(
                duration: 200.ms,
                curve: Curves.easeOutBack,
              ),
            ],
          ),
          
          const SizedBox(height: 6),
          
          // KERS indicator
          Row(
            children: [
              Text(
                'KERS',
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey[400],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 4),
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: kersEnabled ? Colors.blue : Colors.grey[600],
                  shape: BoxShape.circle,
                ),
              ).animate().scale(
                duration: 200.ms,
                curve: Curves.easeOutBack,
              ),
            ],
          ),
          
          const SizedBox(height: 4),
          
          // KERS level bar
          if (kersEnabled)
            Container(
              height: 6,
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(3),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: kersLevel / 100.0,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.blue,
                        Colors.cyan,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ),
          
          // DRS enabled indicator
          if (drsEnabled)
            Container(
              margin: const EdgeInsets.only(top: 2),
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.8),
                borderRadius: BorderRadius.circular(2),
              ),
              child: Text(
                'OPEN',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 6,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ).animate().fadeIn().scale(),
        ],
      ),
    );
  }
}
