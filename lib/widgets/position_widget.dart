import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class PositionWidget extends StatelessWidget {
  final int position;
  final int totalCars;
  final double gapToLeader;
  final double gapToAhead;
  final double gapToBehind;

  const PositionWidget({
    super.key,
    required this.position,
    required this.totalCars,
    required this.gapToLeader,
    required this.gapToAhead,
    required this.gapToBehind,
  });

  @override
  Widget build(BuildContext context) {
    final isLeader = position == 1;
    final positionColor = _getPositionColor(position);

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.7),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: positionColor,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Position display
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'P',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[400],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 2),
              Text(
                position.toString(),
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: positionColor,
                  fontFamily: 'monospace',
                ),
              ).animate().scale(
                duration: 200.ms,
                curve: Curves.easeOutBack,
              ),
              Text(
                '/$totalCars',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[400],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 4),
          
          // Gap to leader
          if (!isLeader)
            Text(
              'LEADER: +${_formatGap(gapToLeader)}',
              style: TextStyle(
                fontSize: 10,
                color: Colors.red[300],
                fontFamily: 'monospace',
              ),
            ),
          
          // Gap to car ahead
          if (!isLeader && gapToAhead > 0)
            Text(
              'AHEAD: +${_formatGap(gapToAhead)}',
              style: TextStyle(
                fontSize: 8,
                color: Colors.orange[300],
                fontFamily: 'monospace',
              ),
            ),
          
          // Gap to car behind
          if (gapToBehind > 0)
            Text(
              'BEHIND: -${_formatGap(gapToBehind)}',
              style: TextStyle(
                fontSize: 8,
                color: Colors.green[300],
                fontFamily: 'monospace',
              ),
            ),
          
          // Leader indicator
          if (isLeader)
            Container(
              margin: const EdgeInsets.only(top: 2),
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
              decoration: BoxDecoration(
                color: Colors.yellow.withOpacity(0.8),
                borderRadius: BorderRadius.circular(2),
              ),
              child: Text(
                'LEADER',
                style: TextStyle(
                  color: Colors.black,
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

  String _formatGap(double gapInSeconds) {
    if (gapInSeconds <= 0) return '0.000';
    
    final minutes = (gapInSeconds / 60).floor();
    final seconds = (gapInSeconds % 60);
    
    if (minutes > 0) {
      return '${minutes}:${seconds.toStringAsFixed(3).padLeft(6, '0')}';
    } else {
      return seconds.toStringAsFixed(3);
    }
  }

  Color _getPositionColor(int position) {
    if (position == 1) return Colors.yellow; // Gold for leader
    if (position == 2) return Colors.grey[400]!; // Silver for 2nd
    if (position == 3) return Colors.orange[700]!; // Bronze for 3rd
    if (position <= 10) return Colors.green; // Green for top 10
    if (position <= totalCars / 2) return Colors.blue; // Blue for midfield
    return Colors.red; // Red for back of field
  }
}
