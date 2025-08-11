import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class LapTimeWidget extends StatelessWidget {
  final double lapTime;
  final double bestLapTime;
  final int lapNumber;

  const LapTimeWidget({
    super.key,
    required this.lapTime,
    required this.bestLapTime,
    required this.lapNumber,
  });

  @override
  Widget build(BuildContext context) {
    final isBestLap = lapTime > 0 && lapTime < bestLapTime;
    final timeColor = _getTimeColor(lapTime, bestLapTime);

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.7),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: timeColor,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Lap number
          Row(
            children: [
              Text(
                'LAP ',
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey[400],
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                lapNumber.toString(),
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 4),
          
          // Current lap time
          Text(
            _formatTime(lapTime),
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: timeColor,
              fontFamily: 'monospace',
            ),
          ).animate().scale(
            duration: 200.ms,
            curve: Curves.easeOutBack,
          ),
          
          // Best lap time
          Text(
            'BEST: ${_formatTime(bestLapTime)}',
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey[400],
              fontFamily: 'monospace',
            ),
          ),
          
          // Best lap indicator
          if (isBestLap)
            Container(
              margin: const EdgeInsets.only(top: 2),
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.8),
                borderRadius: BorderRadius.circular(2),
              ),
              child: Text(
                'PURPLE',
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

  String _formatTime(double timeInSeconds) {
    if (timeInSeconds <= 0) return '--:--.---';
    
    final minutes = (timeInSeconds / 60).floor();
    final seconds = (timeInSeconds % 60).floor();
    final milliseconds = ((timeInSeconds % 1) * 1000).floor();
    
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}.${milliseconds.toString().padLeft(3, '0')}';
  }

  Color _getTimeColor(double lapTime, double bestLapTime) {
    if (lapTime <= 0) return Colors.grey;
    if (lapTime < bestLapTime) return Colors.purple; // Purple for best lap
    if (lapTime < bestLapTime + 1.0) return Colors.green; // Green for good lap
    if (lapTime < bestLapTime + 3.0) return Colors.yellow; // Yellow for okay lap
    return Colors.red; // Red for slow lap
  }
}
