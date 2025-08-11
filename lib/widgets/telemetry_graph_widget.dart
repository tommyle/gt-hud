import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:math' as math;
import '../models/telemetry_data.dart';

class TelemetryGraphWidget extends StatelessWidget {
  final List<TelemetryDataPoint> dataPoints;
  final int maxDataPoints;
  final double graphHeight;

  const TelemetryGraphWidget({
    super.key,
    required this.dataPoints,
    this.maxDataPoints = 100,
    this.graphHeight = 120,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: graphHeight + 40,
        maxHeight: graphHeight + 40,
      ),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.7),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.blue[600]!,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'TELEMETRY GRAPH',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[400],
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
              Row(
                children: [
                  // Throttle legend
                  Row(
                    children: [
                      Container(
                        width: 12,
                        height: 3,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(1.5),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'THROTTLE',
                        style: TextStyle(
                          fontSize: 8,
                          color: Colors.green,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  // Brake legend
                  Row(
                    children: [
                      Container(
                        width: 12,
                        height: 3,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(1.5),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'BRAKE',
                        style: TextStyle(
                          fontSize: 8,
                          color: Colors.red,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          
          // Graph area
          Expanded(
            child: Container(
              width: double.infinity,
              height: graphHeight,
              decoration: BoxDecoration(
                color: Colors.grey[900]!.withOpacity(0.5),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: Colors.grey[700]!,
                  width: 1,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CustomPaint(
                  painter: TelemetryGraphPainter(
                    dataPoints: dataPoints,
                    maxDataPoints: maxDataPoints,
                  ),
                  size: Size.infinite,
                ),
              ),
            ),
          ),
          
          // Current values
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Current throttle
              if (dataPoints.isNotEmpty)
                Row(
                  children: [
                    Text(
                      'THR: ',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.grey[400],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '${(dataPoints.last.throttle * 100).toInt()}%',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ],
                ),
              
              // Current brake
              if (dataPoints.isNotEmpty)
                Row(
                  children: [
                    Text(
                      'BRK: ',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.grey[400],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '${(dataPoints.last.brake * 100).toInt()}%',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class TelemetryGraphPainter extends CustomPainter {
  final List<TelemetryDataPoint> dataPoints;
  final int maxDataPoints;

  TelemetryGraphPainter({
    required this.dataPoints,
    required this.maxDataPoints,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (dataPoints.isEmpty) return;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final throttlePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..color = Colors.green;

    final brakePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..color = Colors.red;

    // Draw grid lines
    _drawGrid(canvas, size);

    // Draw throttle line
    _drawDataLine(canvas, size, dataPoints, (point) => point.throttle, throttlePaint);
    
    // Draw brake line
    _drawDataLine(canvas, size, dataPoints, (point) => point.brake, brakePaint);
  }

  void _drawGrid(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5
      ..color = Colors.grey[700]!;

    // Horizontal grid lines
    for (int i = 0; i <= 4; i++) {
      final y = (size.height / 4) * i;
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        gridPaint,
      );
    }

    // Vertical grid lines (time markers)
    for (int i = 0; i <= 4; i++) {
      final x = (size.width / 4) * i;
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        gridPaint,
      );
    }
  }

  void _drawDataLine(
    Canvas canvas,
    Size size,
    List<TelemetryDataPoint> points,
    double Function(TelemetryDataPoint) valueExtractor,
    Paint paint,
  ) {
    if (points.length < 2) return;

    final path = Path();
    bool firstPoint = true;

    for (int i = 0; i < points.length; i++) {
      final point = points[i];
      final value = valueExtractor(point);
      
      // Calculate x position (time-based, scrolling from right to left)
      final x = size.width - ((points.length - 1 - i) / (points.length - 1)) * size.width;
      
      // Calculate y position (value-based, inverted for screen coordinates)
      final y = size.height - (value * size.height);

      if (firstPoint) {
        path.moveTo(x, y);
        firstPoint = false;
      } else {
        path.lineTo(x, y);
      }
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
