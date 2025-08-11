import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'dart:ui';
import '../models/telemetry_data.dart';
import 'speedometer_widget.dart';
import 'rpm_gauge_widget.dart';
import 'gear_display_widget.dart';
import 'lap_time_widget.dart';
import 'position_widget.dart';
import 'tire_temp_widget.dart';
import 'fuel_gauge_widget.dart';
import 'drs_kers_widget.dart';
import 'g_force_widget.dart';
import 'telemetry_graph_widget.dart';

class SteeringWheelDashboard extends StatelessWidget {
  final TelemetryData telemetryData;
  final bool isConnected;
  final List<TelemetryDataPoint> telemetryHistory;

  const SteeringWheelDashboard({
    super.key,
    required this.telemetryData,
    required this.isConnected,
    required this.telemetryHistory,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.black.withOpacity(0.9),
            Colors.grey[900]!.withOpacity(0.8),
            Colors.black.withOpacity(0.9),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.red[600]!,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.red[600]!.withOpacity(0.3),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Top section - Lap info and position
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                LapTimeWidget(
                  lapTime: telemetryData.lapTime,
                  bestLapTime: telemetryData.bestLapTime,
                  lapNumber: telemetryData.lapNumber,
                ),
                PositionWidget(
                  position: telemetryData.position,
                  totalCars: telemetryData.totalCars,
                  gapToLeader: telemetryData.gapToLeader,
                  gapToAhead: telemetryData.gapToAhead,
                  gapToBehind: telemetryData.gapToBehind,
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Center section - Main gauges
            Row(
              children: [
                // Left side - RPM gauge
                Expanded(
                  flex: 1,
                  child: RPMGaugeWidget(
                    rpm: telemetryData.rpm,
                    maxRpm: 8500,
                  ),
                ),
                const SizedBox(width: 16),
                
                // Center - Speedometer and gear
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      SpeedometerWidget(
                        speed: telemetryData.speed,
                        maxSpeed: 350,
                      ),
                      const SizedBox(height: 8),
                      GearDisplayWidget(
                        gear: telemetryData.gear,
                        throttle: telemetryData.throttle,
                        brake: telemetryData.brake,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                
                // Right side - Fuel and DRS/KERS
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      FuelGaugeWidget(
                        fuel: telemetryData.fuel,
                        maxFuel: 100.0,
                      ),
                      const SizedBox(height: 8),
                      DRSKERSWidget(
                        drsEnabled: telemetryData.drsEnabled,
                        drsAvailable: telemetryData.drsAvailable,
                        kersEnabled: telemetryData.kersEnabled,
                        kersLevel: telemetryData.kersLevel,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Bottom section - Tire temps and G-force
            Row(
              children: [
                // Tire temperatures
                Expanded(
                  flex: 1,
                  child: TireTempWidget(
                    tireTempFL: telemetryData.tireTempFL,
                    tireTempFR: telemetryData.tireTempFR,
                    tireTempRL: telemetryData.tireTempRL,
                    tireTempRR: telemetryData.tireTempRR,
                    tireWearFL: telemetryData.tireWearFL,
                    tireWearFR: telemetryData.tireWearFR,
                    tireWearRL: telemetryData.tireWearRL,
                    tireWearRR: telemetryData.tireWearRR,
                  ),
                ),
                const SizedBox(width: 16),
                
                // G-force indicator
                Expanded(
                  flex: 1,
                  child: GForceWidget(
                    lateralG: telemetryData.lateralG,
                    longitudinalG: telemetryData.longitudinalG,
                    gForce: telemetryData.gForce,
                  ),
                ),
              ],
            ),
            
            // Connection status indicator
            if (!isConnected)
              Container(
                margin: const EdgeInsets.only(top: 8),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.wifi_off,
                      color: Colors.white,
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'MOCK DATA',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn().slideY(begin: 0.5),
              
            // Telemetry Graph
            const SizedBox(height: 16),
            TelemetryGraphWidget(
              dataPoints: telemetryHistory,
              maxDataPoints: 100,
              graphHeight: 120,
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 500.ms).scale(begin: const Offset(0.8, 0.8));
  }
}
