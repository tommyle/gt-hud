import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../models/telemetry_data.dart';

class TelemetryService {
  static const String _defaultHost = '127.0.0.1';
  static const int _defaultPort = 20777;
  
  WebSocketChannel? _channel;
  StreamController<TelemetryData>? _telemetryController;
  Timer? _mockDataTimer;
  bool _isConnected = false;
  bool _useMockData = true; // Set to false when real GT7 connection is available
  
  String _host = _defaultHost;
  int _port = _defaultPort;
  
  // Telemetry history for graph
  final List<TelemetryDataPoint> _telemetryHistory = [];
  static const int _maxHistorySize = 200; // Keep last 200 data points

  Stream<TelemetryData> get telemetryStream {
    _telemetryController ??= StreamController<TelemetryData>.broadcast();
    return _telemetryController!.stream;
  }

  bool get isConnected => _isConnected;

  // Get telemetry history for graph
  List<TelemetryDataPoint> get telemetryHistory => List.unmodifiable(_telemetryHistory);

  void setConnectionDetails(String host, int port) {
    _host = host;
    _port = port;
  }

  // Add telemetry data point to history
  void _addToHistory(TelemetryData telemetryData) {
    final dataPoint = TelemetryDataPoint(
      throttle: telemetryData.throttle,
      brake: telemetryData.brake,
      timestamp: DateTime.now(),
    );
    
    _telemetryHistory.add(dataPoint);
    
    // Keep only the last maxHistorySize points
    if (_telemetryHistory.length > _maxHistorySize) {
      _telemetryHistory.removeAt(0);
    }
  }

  Future<void> connect() async {
    if (_useMockData) {
      _startMockData();
      return;
    }

    try {
      final uri = Uri.parse('ws://$_host:$_port');
      _channel = WebSocketChannel.connect(uri);
      
      _channel!.stream.listen(
        (data) {
          try {
            final jsonData = jsonDecode(data);
            final telemetryData = TelemetryData.fromJson(jsonData);
            _telemetryController?.add(telemetryData);
            _addToHistory(telemetryData); // Add to history
          } catch (e) {
            print('Error parsing telemetry data: $e');
          }
        },
        onError: (error) {
          print('WebSocket error: $error');
          _isConnected = false;
          _telemetryController?.addError(error);
        },
        onDone: () {
          print('WebSocket connection closed');
          _isConnected = false;
        },
      );

      _isConnected = true;
      print('Connected to GT7 telemetry at $_host:$_port');
    } catch (e) {
      print('Failed to connect to GT7 telemetry: $e');
      _isConnected = false;
      // Fallback to mock data if connection fails
      _useMockData = true;
      _startMockData();
    }
  }

  void disconnect() {
    _channel?.sink.close();
    _mockDataTimer?.cancel();
    _isConnected = false;
    print('Disconnected from GT7 telemetry');
  }

  void _startMockData() {
    _mockDataTimer?.cancel();
    _mockDataTimer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
      final mockData = _generateMockTelemetryData();
      _telemetryController?.add(mockData);
      _addToHistory(mockData); // Add to history
    });
    _isConnected = true;
    print('Started mock telemetry data');
  }

  TelemetryData _generateMockTelemetryData() {
    // Simulate realistic racing telemetry data
    final now = DateTime.now();
    final time = now.millisecondsSinceEpoch / 1000.0;
    
    // Enhanced throttle and brake simulation with realistic driving patterns
    double throttle, brake;
    
    // Create different driving scenarios based on time
    final scenario = (time % 20).floor(); // 20-second cycle with different scenarios
    
    switch (scenario) {
      case 0: // Heavy acceleration
        throttle = 0.9 + 0.1 * (time % 1);
        brake = 0.0;
        break;
      case 1: // Light acceleration
        throttle = 0.6 + 0.2 * (time % 1);
        brake = 0.0;
        break;
      case 2: // Heavy braking
        throttle = 0.0;
        brake = 0.8 + 0.2 * (time % 1);
        break;
      case 3: // Light braking
        throttle = 0.1;
        brake = 0.4 + 0.2 * (time % 1);
        break;
      case 4: // Trail braking (brake while turning)
        throttle = 0.2 + 0.1 * (time % 1);
        brake = 0.6 + 0.2 * (time % 1);
        break;
      case 5: // Coasting
        throttle = 0.0;
        brake = 0.0;
        break;
      case 6: // Partial throttle
        throttle = 0.4 + 0.3 * (time % 1);
        brake = 0.0;
        break;
      case 7: // Engine braking
        throttle = 0.0;
        brake = 0.2 + 0.1 * (time % 1);
        break;
      case 8: // Aggressive acceleration
        throttle = 1.0;
        brake = 0.0;
        break;
      case 9: // Emergency braking
        throttle = 0.0;
        brake = 1.0;
        break;
      case 10: // Smooth acceleration
        throttle = 0.3 + 0.4 * (time % 1);
        brake = 0.0;
        break;
      case 11: // Progressive braking
        throttle = 0.0;
        brake = 0.2 + 0.5 * (time % 1);
        break;
      case 12: // Power oversteer (high throttle, some brake)
        throttle = 0.8 + 0.2 * (time % 1);
        brake = 0.1 + 0.1 * (time % 1);
        break;
      case 13: // Lift-off oversteer (no throttle, light brake)
        throttle = 0.0;
        brake = 0.3 + 0.2 * (time % 1);
        break;
      case 14: // Balanced driving
        throttle = 0.5 + 0.2 * (time % 1);
        brake = 0.1 + 0.1 * (time % 1);
        break;
      case 15: // Slow speed maneuvering
        throttle = 0.2 + 0.2 * (time % 1);
        brake = 0.3 + 0.2 * (time % 1);
        break;
      case 16: // High speed cruising
        throttle = 0.7 + 0.2 * (time % 1);
        brake = 0.0;
        break;
      case 17: // Corner entry
        throttle = 0.1 + 0.1 * (time % 1);
        brake = 0.7 + 0.2 * (time % 1);
        break;
      case 18: // Corner exit
        throttle = 0.6 + 0.3 * (time % 1);
        brake = 0.0;
        break;
      case 19: // Mixed inputs (simulating complex driving)
        throttle = 0.4 + 0.4 * (time % 0.5);
        brake = 0.2 + 0.3 * ((time + 0.25) % 0.5);
        break;
      default:
        throttle = 0.5;
        brake = 0.2;
    }
    
    // Add some noise and smooth transitions
    throttle = throttle.clamp(0.0, 1.0) + (0.05 * (time % 0.1 - 0.05));
    brake = brake.clamp(0.0, 1.0) + (0.03 * ((time + 0.1) % 0.1 - 0.05));
    
    // Ensure values stay within bounds
    throttle = throttle.clamp(0.0, 1.0);
    brake = brake.clamp(0.0, 1.0);
    
    // Simulate varying speed based on throttle and brake inputs
    final baseSpeed = 120.0 + 80.0 * throttle - 40.0 * brake;
    final speed = baseSpeed + (15.0 * (time % 2 - 1));
    
    // Simulate RPM based on speed and gear
    final gear = (speed / 30).clamp(1, 8).round();
    final rpm = (speed * 50 + 1000 + 2000 * throttle).clamp(800, 8500).round();
    
    // Simulate steering
    final steering = 0.3 * (time % 4 - 2);
    
    // Simulate lap time progression
    final lapTime = 85.0 + (time % 10) * 2.0;
    final bestLapTime = 82.5;
    
    // Simulate fuel consumption
    final fuel = (100.0 - (time * 0.1)).clamp(0.0, 100.0);
    
    // Simulate tire temperatures based on driving style
    final tireTempBase = 80.0 + 20.0 * throttle + 15.0 * brake;
    final tireTempFL = tireTempBase + 5.0 * (time % 3);
    final tireTempFR = tireTempBase + 3.0 * (time % 4);
    final tireTempRL = tireTempBase + 2.0 * (time % 5);
    final tireTempRR = tireTempBase + 4.0 * (time % 6);
    
    // Simulate G-forces based on driving inputs
    final lateralG = 1.5 * (time % 2 - 1);
    final longitudinalG = 2.0 * throttle - 1.5 * brake;
    final gForce = sqrt(lateralG * lateralG + longitudinalG * longitudinalG);
    
    // Simulate engine temperatures based on throttle usage
    final engineTemp = 90.0 + 15.0 * throttle;
    final oilTemp = 100.0 + 20.0 * throttle;
    final waterTemp = 85.0 + 10.0 * throttle;
    
    // Simulate boost (for turbo cars) - more boost with higher throttle
    final boost = throttle > 0.8 ? 1.2 + 0.3 * (time % 2) : 0.0;
    
    // Simulate DRS and KERS based on speed and driving style
    final drsAvailable = speed > 150.0;
    final drsEnabled = drsAvailable && throttle > 0.9;
    final kersEnabled = (time % 10) > 7 && throttle > 0.5;
    final kersLevel = kersEnabled ? (100.0 - (time % 3) * 20.0).clamp(0.0, 100.0) : 0.0;
    
    // Simulate race position and gaps
    final position = 3;
    final totalCars = 20;
    final gapToLeader = 2.5 + (time % 5) * 0.5;
    final gapToAhead = 1.2 + (time % 3) * 0.3;
    final gapToBehind = 0.8 + (time % 4) * 0.2;
    
    return TelemetryData(
      speed: speed,
      rpm: rpm,
      gear: gear,
      throttle: throttle,
      brake: brake,
      steering: steering,
      fuel: fuel,
      lapTime: lapTime,
      bestLapTime: bestLapTime,
      lapNumber: 5,
      trackPosition: (time % 100) / 100,
      engineTemp: engineTemp,
      oilTemp: oilTemp,
      oilPressure: 3.0 + 0.5 * throttle,
      waterTemp: waterTemp,
      boost: boost,
      tireTempFL: tireTempFL,
      tireTempFR: tireTempFR,
      tireTempRL: tireTempRL,
      tireTempRR: tireTempRR,
      tireWearFL: (time * 0.1).clamp(0.0, 100.0),
      tireWearFR: (time * 0.12).clamp(0.0, 100.0),
      tireWearRL: (time * 0.08).clamp(0.0, 100.0),
      tireWearRR: (time * 0.09).clamp(0.0, 100.0),
      suspensionFL: 0.0,
      suspensionFR: 0.0,
      suspensionRL: 0.0,
      suspensionRR: 0.0,
      gForce: gForce,
      lateralG: lateralG,
      longitudinalG: longitudinalG,
      altitude: 100.0 + 50.0 * (time % 4),
      incline: 2.0 * (time % 3 - 1),
      banking: 5.0 * (time % 2 - 0.5),
      trackTemp: 25.0 + 5.0 * (time % 6),
      airTemp: 20.0 + 3.0 * (time % 8),
      humidity: 50.0 + 20.0 * (time % 5),
      windSpeed: 5.0 + 10.0 * (time % 7),
      windDirection: 360.0 * (time % 10) / 10,
      drsEnabled: drsEnabled,
      drsAvailable: drsAvailable,
      kersEnabled: kersEnabled,
      kersLevel: kersLevel,
      tcEnabled: true,
      absEnabled: true,
      escEnabled: true,
      pitLimiter: false,
      pitRequest: false,
      raceStart: false,
      raceFinish: false,
      carName: 'McLaren F1 GTR',
      trackName: 'Spa-Francorchamps',
      weather: 'Clear',
      timeOfDay: 'Day',
      position: position,
      totalCars: totalCars,
      gapToLeader: gapToLeader,
      gapToAhead: gapToAhead,
      gapToBehind: gapToBehind,
      isLeader: position == 1,
      isLast: position == totalCars,
      isPitting: false,
      isOutLap: false,
      isInLap: false,
      isFlyingLap: true,
      isWarmUpLap: false,
      isFormationLap: false,
      isRaceLap: true,
      isQualifyingLap: false,
      isPracticeLap: false,
      isTimeTrialLap: false,
      isDriftLap: false,
      isDragLap: false,
      isRallyLap: false,
      isRallyCrossLap: false,
      isKartLap: false,
      isFormulaLap: false,
      isGT3Lap: false,
      isGT4Lap: false,
      isTouringCarLap: false,
      isPrototypeLap: false,
      isHypercarLap: false,
      isSupercarLap: false,
      isSportsCarLap: false,
      isMuscleCarLap: false,
      isClassicCarLap: false,
      isVintageCarLap: false,
      isConceptCarLap: false,
      isVisionCarLap: false,
      isGr1Lap: false,
      isGr2Lap: false,
      isGr3Lap: true,
      isGr4Lap: false,
      isGrB: false,
      isGrX: false,
      isGrY: false,
      isGrZ: false,
      isGr1: false,
      isGr2: false,
      isGr3: true,
      isGr4: false,
    );
  }

  void dispose() {
    disconnect();
    _telemetryController?.close();
  }
}
