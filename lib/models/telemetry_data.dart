import 'dart:math' as math;

class TelemetryDataPoint {
  final double throttle;
  final double brake;
  final DateTime timestamp;

  TelemetryDataPoint({
    required this.throttle,
    required this.brake,
    required this.timestamp,
  });
}

class TelemetryData {
  final double speed; // km/h
  final int rpm;
  final int gear;
  final double throttle;
  final double brake;
  final double steering;
  final double fuel;
  final double lapTime;
  final double bestLapTime;
  final int lapNumber;
  final double trackPosition; // 0.0 to 1.0
  final double engineTemp;
  final double oilTemp;
  final double oilPressure;
  final double waterTemp;
  final double boost;
  final double tireTempFL;
  final double tireTempFR;
  final double tireTempRL;
  final double tireTempRR;
  final double tireWearFL;
  final double tireWearFR;
  final double tireWearRL;
  final double tireWearRR;
  final double suspensionFL;
  final double suspensionFR;
  final double suspensionRL;
  final double suspensionRR;
  final double gForce;
  final double lateralG;
  final double longitudinalG;
  final double altitude;
  final double incline;
  final double banking;
  final double trackTemp;
  final double airTemp;
  final double humidity;
  final double windSpeed;
  final double windDirection;
  final bool drsEnabled;
  final bool drsAvailable;
  final bool kersEnabled;
  final double kersLevel;
  final bool tcEnabled;
  final bool absEnabled;
  final bool escEnabled;
  final bool pitLimiter;
  final bool pitRequest;
  final bool raceStart;
  final bool raceFinish;
  final String carName;
  final String trackName;
  final String weather;
  final String timeOfDay;
  final int position;
  final int totalCars;
  final double gapToLeader;
  final double gapToAhead;
  final double gapToBehind;
  final bool isLeader;
  final bool isLast;
  final bool isPitting;
  final bool isOutLap;
  final bool isInLap;
  final bool isFlyingLap;
  final bool isWarmUpLap;
  final bool isFormationLap;
  final bool isRaceLap;
  final bool isQualifyingLap;
  final bool isPracticeLap;
  final bool isTimeTrialLap;
  final bool isDriftLap;
  final bool isDragLap;
  final bool isRallyLap;
  final bool isRallyCrossLap;
  final bool isKartLap;
  final bool isFormulaLap;
  final bool isGT3Lap;
  final bool isGT4Lap;
  final bool isTouringCarLap;
  final bool isPrototypeLap;
  final bool isHypercarLap;
  final bool isSupercarLap;
  final bool isSportsCarLap;
  final bool isMuscleCarLap;
  final bool isClassicCarLap;
  final bool isVintageCarLap;
  final bool isConceptCarLap;
  final bool isVisionCarLap;
  final bool isGr1Lap;
  final bool isGr2Lap;
  final bool isGr3Lap;
  final bool isGr4Lap;
  final bool isGrB;
  final bool isGrX;
  final bool isGrY;
  final bool isGrZ;
  final bool isGr1;
  final bool isGr2;
  final bool isGr3;
  final bool isGr4;

  TelemetryData({
    this.speed = 0.0,
    this.rpm = 0,
    this.gear = 1,
    this.throttle = 0.0,
    this.brake = 0.0,
    this.steering = 0.0,
    this.fuel = 100.0,
    this.lapTime = 0.0,
    this.bestLapTime = 0.0,
    this.lapNumber = 1,
    this.trackPosition = 0.0,
    this.engineTemp = 90.0,
    this.oilTemp = 100.0,
    this.oilPressure = 3.0,
    this.waterTemp = 85.0,
    this.boost = 0.0,
    this.tireTempFL = 80.0,
    this.tireTempFR = 80.0,
    this.tireTempRL = 80.0,
    this.tireTempRR = 80.0,
    this.tireWearFL = 0.0,
    this.tireWearFR = 0.0,
    this.tireWearRL = 0.0,
    this.tireWearRR = 0.0,
    this.suspensionFL = 0.0,
    this.suspensionFR = 0.0,
    this.suspensionRL = 0.0,
    this.suspensionRR = 0.0,
    this.gForce = 0.0,
    this.lateralG = 0.0,
    this.longitudinalG = 0.0,
    this.altitude = 0.0,
    this.incline = 0.0,
    this.banking = 0.0,
    this.trackTemp = 25.0,
    this.airTemp = 20.0,
    this.humidity = 50.0,
    this.windSpeed = 0.0,
    this.windDirection = 0.0,
    this.drsEnabled = false,
    this.drsAvailable = false,
    this.kersEnabled = false,
    this.kersLevel = 0.0,
    this.tcEnabled = true,
    this.absEnabled = true,
    this.escEnabled = true,
    this.pitLimiter = false,
    this.pitRequest = false,
    this.raceStart = false,
    this.raceFinish = false,
    this.carName = 'Unknown Car',
    this.trackName = 'Unknown Track',
    this.weather = 'Clear',
    this.timeOfDay = 'Day',
    this.position = 1,
    this.totalCars = 1,
    this.gapToLeader = 0.0,
    this.gapToAhead = 0.0,
    this.gapToBehind = 0.0,
    this.isLeader = true,
    this.isLast = false,
    this.isPitting = false,
    this.isOutLap = false,
    this.isInLap = false,
    this.isFlyingLap = false,
    this.isWarmUpLap = false,
    this.isFormationLap = false,
    this.isRaceLap = false,
    this.isQualifyingLap = false,
    this.isPracticeLap = false,
    this.isTimeTrialLap = false,
    this.isDriftLap = false,
    this.isDragLap = false,
    this.isRallyLap = false,
    this.isRallyCrossLap = false,
    this.isKartLap = false,
    this.isFormulaLap = false,
    this.isGT3Lap = false,
    this.isGT4Lap = false,
    this.isTouringCarLap = false,
    this.isPrototypeLap = false,
    this.isHypercarLap = false,
    this.isSupercarLap = false,
    this.isSportsCarLap = false,
    this.isMuscleCarLap = false,
    this.isClassicCarLap = false,
    this.isVintageCarLap = false,
    this.isConceptCarLap = false,
    this.isVisionCarLap = false,
    this.isGr1Lap = false,
    this.isGr2Lap = false,
    this.isGr3Lap = false,
    this.isGr4Lap = false,
    this.isGrB = false,
    this.isGrX = false,
    this.isGrY = false,
    this.isGrZ = false,
    this.isGr1 = false,
    this.isGr2 = false,
    this.isGr3 = false,
    this.isGr4 = false,
  });

  factory TelemetryData.fromJson(Map<String, dynamic> json) {
    return TelemetryData(
      speed: json['speed']?.toDouble() ?? 0.0,
      rpm: json['rpm']?.toInt() ?? 0,
      gear: json['gear']?.toInt() ?? 1,
      throttle: json['throttle']?.toDouble() ?? 0.0,
      brake: json['brake']?.toDouble() ?? 0.0,
      steering: json['steering']?.toDouble() ?? 0.0,
      fuel: json['fuel']?.toDouble() ?? 100.0,
      lapTime: json['lapTime']?.toDouble() ?? 0.0,
      bestLapTime: json['bestLapTime']?.toDouble() ?? 0.0,
      lapNumber: json['lapNumber']?.toInt() ?? 1,
      trackPosition: json['trackPosition']?.toDouble() ?? 0.0,
      engineTemp: json['engineTemp']?.toDouble() ?? 90.0,
      oilTemp: json['oilTemp']?.toDouble() ?? 100.0,
      oilPressure: json['oilPressure']?.toDouble() ?? 3.0,
      waterTemp: json['waterTemp']?.toDouble() ?? 85.0,
      boost: json['boost']?.toDouble() ?? 0.0,
      tireTempFL: json['tireTempFL']?.toDouble() ?? 80.0,
      tireTempFR: json['tireTempFR']?.toDouble() ?? 80.0,
      tireTempRL: json['tireTempRL']?.toDouble() ?? 80.0,
      tireTempRR: json['tireTempRR']?.toDouble() ?? 80.0,
      tireWearFL: json['tireWearFL']?.toDouble() ?? 0.0,
      tireWearFR: json['tireWearFR']?.toDouble() ?? 0.0,
      tireWearRL: json['tireWearRL']?.toDouble() ?? 0.0,
      tireWearRR: json['tireWearRR']?.toDouble() ?? 0.0,
      suspensionFL: json['suspensionFL']?.toDouble() ?? 0.0,
      suspensionFR: json['suspensionFR']?.toDouble() ?? 0.0,
      suspensionRL: json['suspensionRL']?.toDouble() ?? 0.0,
      suspensionRR: json['suspensionRR']?.toDouble() ?? 0.0,
      gForce: json['gForce']?.toDouble() ?? 0.0,
      lateralG: json['lateralG']?.toDouble() ?? 0.0,
      longitudinalG: json['longitudinalG']?.toDouble() ?? 0.0,
      altitude: json['altitude']?.toDouble() ?? 0.0,
      incline: json['incline']?.toDouble() ?? 0.0,
      banking: json['banking']?.toDouble() ?? 0.0,
      trackTemp: json['trackTemp']?.toDouble() ?? 25.0,
      airTemp: json['airTemp']?.toDouble() ?? 20.0,
      humidity: json['humidity']?.toDouble() ?? 50.0,
      windSpeed: json['windSpeed']?.toDouble() ?? 0.0,
      windDirection: json['windDirection']?.toDouble() ?? 0.0,
      drsEnabled: json['drsEnabled'] ?? false,
      drsAvailable: json['drsAvailable'] ?? false,
      kersEnabled: json['kersEnabled'] ?? false,
      kersLevel: json['kersLevel']?.toDouble() ?? 0.0,
      tcEnabled: json['tcEnabled'] ?? true,
      absEnabled: json['absEnabled'] ?? true,
      escEnabled: json['escEnabled'] ?? true,
      pitLimiter: json['pitLimiter'] ?? false,
      pitRequest: json['pitRequest'] ?? false,
      raceStart: json['raceStart'] ?? false,
      raceFinish: json['raceFinish'] ?? false,
      carName: json['carName'] ?? 'Unknown Car',
      trackName: json['trackName'] ?? 'Unknown Track',
      weather: json['weather'] ?? 'Clear',
      timeOfDay: json['timeOfDay'] ?? 'Day',
      position: json['position']?.toInt() ?? 1,
      totalCars: json['totalCars']?.toInt() ?? 1,
      gapToLeader: json['gapToLeader']?.toDouble() ?? 0.0,
      gapToAhead: json['gapToAhead']?.toDouble() ?? 0.0,
      gapToBehind: json['gapToBehind']?.toDouble() ?? 0.0,
      isLeader: json['isLeader'] ?? true,
      isLast: json['isLast'] ?? false,
      isPitting: json['isPitting'] ?? false,
      isOutLap: json['isOutLap'] ?? false,
      isInLap: json['isInLap'] ?? false,
      isFlyingLap: json['isFlyingLap'] ?? false,
      isWarmUpLap: json['isWarmUpLap'] ?? false,
      isFormationLap: json['isFormationLap'] ?? false,
      isRaceLap: json['isRaceLap'] ?? false,
      isQualifyingLap: json['isQualifyingLap'] ?? false,
      isPracticeLap: json['isPracticeLap'] ?? false,
      isTimeTrialLap: json['isTimeTrialLap'] ?? false,
      isDriftLap: json['isDriftLap'] ?? false,
      isDragLap: json['isDragLap'] ?? false,
      isRallyLap: json['isRallyLap'] ?? false,
      isRallyCrossLap: json['isRallyCrossLap'] ?? false,
      isKartLap: json['isKartLap'] ?? false,
      isFormulaLap: json['isFormulaLap'] ?? false,
      isGT3Lap: json['isGT3Lap'] ?? false,
      isGT4Lap: json['isGT4Lap'] ?? false,
      isTouringCarLap: json['isTouringCarLap'] ?? false,
      isPrototypeLap: json['isPrototypeLap'] ?? false,
      isHypercarLap: json['isHypercarLap'] ?? false,
      isSupercarLap: json['isSupercarLap'] ?? false,
      isSportsCarLap: json['sportsCarLap'] ?? false,
      isMuscleCarLap: json['muscleCarLap'] ?? false,
      isClassicCarLap: json['classicCarLap'] ?? false,
      isVintageCarLap: json['vintageCarLap'] ?? false,
      isConceptCarLap: json['conceptCarLap'] ?? false,
      isVisionCarLap: json['visionCarLap'] ?? false,
      isGr1Lap: json['gr1Lap'] ?? false,
      isGr2Lap: json['gr2Lap'] ?? false,
      isGr3Lap: json['gr3Lap'] ?? false,
      isGr4Lap: json['gr4Lap'] ?? false,
      isGrB: json['grB'] ?? false,
      isGrX: json['grX'] ?? false,
      isGrY: json['grY'] ?? false,
      isGrZ: json['grZ'] ?? false,
      isGr1: json['gr1'] ?? false,
      isGr2: json['gr2'] ?? false,
      isGr3: json['gr3'] ?? false,
      isGr4: json['gr4'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'speed': speed,
      'rpm': rpm,
      'gear': gear,
      'throttle': throttle,
      'brake': brake,
      'steering': steering,
      'fuel': fuel,
      'lapTime': lapTime,
      'bestLapTime': bestLapTime,
      'lapNumber': lapNumber,
      'trackPosition': trackPosition,
      'engineTemp': engineTemp,
      'oilTemp': oilTemp,
      'oilPressure': oilPressure,
      'waterTemp': waterTemp,
      'boost': boost,
      'tireTempFL': tireTempFL,
      'tireTempFR': tireTempFR,
      'tireTempRL': tireTempRL,
      'tireTempRR': tireTempRR,
      'tireWearFL': tireWearFL,
      'tireWearFR': tireWearFR,
      'tireWearRL': tireWearRL,
      'tireWearRR': tireWearRR,
      'suspensionFL': suspensionFL,
      'suspensionFR': suspensionFR,
      'suspensionRL': suspensionRL,
      'suspensionRR': suspensionRR,
      'gForce': gForce,
      'lateralG': lateralG,
      'longitudinalG': longitudinalG,
      'altitude': altitude,
      'incline': incline,
      'banking': banking,
      'trackTemp': trackTemp,
      'airTemp': airTemp,
      'humidity': humidity,
      'windSpeed': windSpeed,
      'windDirection': windDirection,
      'drsEnabled': drsEnabled,
      'drsAvailable': drsAvailable,
      'kersEnabled': kersEnabled,
      'kersLevel': kersLevel,
      'tcEnabled': tcEnabled,
      'absEnabled': absEnabled,
      'escEnabled': escEnabled,
      'pitLimiter': pitLimiter,
      'pitRequest': pitRequest,
      'raceStart': raceStart,
      'raceFinish': raceFinish,
      'carName': carName,
      'trackName': trackName,
      'weather': weather,
      'timeOfDay': timeOfDay,
      'position': position,
      'totalCars': totalCars,
      'gapToLeader': gapToLeader,
      'gapToAhead': gapToAhead,
      'gapToBehind': gapToBehind,
      'isLeader': isLeader,
      'isLast': isLast,
      'isPitting': isPitting,
      'isOutLap': isOutLap,
      'isInLap': isInLap,
      'isFlyingLap': isFlyingLap,
      'isWarmUpLap': isWarmUpLap,
      'isFormationLap': isFormationLap,
      'isRaceLap': isRaceLap,
      'isQualifyingLap': isQualifyingLap,
      'isPracticeLap': isPracticeLap,
      'isTimeTrialLap': isTimeTrialLap,
      'isDriftLap': isDriftLap,
      'isDragLap': isDragLap,
      'isRallyLap': isRallyLap,
      'isRallyCrossLap': isRallyCrossLap,
      'isKartLap': isKartLap,
      'isFormulaLap': isFormulaLap,
      'isGT3Lap': isGT3Lap,
      'isGT4Lap': isGT4Lap,
      'isTouringCarLap': isTouringCarLap,
      'isPrototypeLap': isPrototypeLap,
      'isHypercarLap': isHypercarLap,
      'isSupercarLap': isSupercarLap,
      'sportsCarLap': isSportsCarLap,
      'muscleCarLap': isMuscleCarLap,
      'classicCarLap': isClassicCarLap,
      'vintageCarLap': isVintageCarLap,
      'conceptCarLap': isConceptCarLap,
      'visionCarLap': isVisionCarLap,
      'gr1Lap': isGr1Lap,
      'gr2Lap': isGr2Lap,
      'gr3Lap': isGr3Lap,
      'gr4Lap': isGr4Lap,
      'grB': isGrB,
      'grX': isGrX,
      'grY': isGrY,
      'grZ': isGrZ,
      'gr1': isGr1,
      'gr2': isGr2,
      'gr3': isGr3,
      'gr4': isGr4,
    };
  }

  TelemetryData copyWith({
    double? speed,
    int? rpm,
    int? gear,
    double? throttle,
    double? brake,
    double? steering,
    double? fuel,
    double? lapTime,
    double? bestLapTime,
    int? lapNumber,
    double? trackPosition,
    double? engineTemp,
    double? oilTemp,
    double? oilPressure,
    double? waterTemp,
    double? boost,
    double? tireTempFL,
    double? tireTempFR,
    double? tireTempRL,
    double? tireTempRR,
    double? tireWearFL,
    double? tireWearFR,
    double? tireWearRL,
    double? tireWearRR,
    double? suspensionFL,
    double? suspensionFR,
    double? suspensionRL,
    double? suspensionRR,
    double? gForce,
    double? lateralG,
    double? longitudinalG,
    double? altitude,
    double? incline,
    double? banking,
    double? trackTemp,
    double? airTemp,
    double? humidity,
    double? windSpeed,
    double? windDirection,
    bool? drsEnabled,
    bool? drsAvailable,
    bool? kersEnabled,
    double? kersLevel,
    bool? tcEnabled,
    bool? absEnabled,
    bool? escEnabled,
    bool? pitLimiter,
    bool? pitRequest,
    bool? raceStart,
    bool? raceFinish,
    String? carName,
    String? trackName,
    String? weather,
    String? timeOfDay,
    int? position,
    int? totalCars,
    double? gapToLeader,
    double? gapToAhead,
    double? gapToBehind,
    bool? isLeader,
    bool? isLast,
    bool? isPitting,
    bool? isOutLap,
    bool? isInLap,
    bool? isFlyingLap,
    bool? isWarmUpLap,
    bool? isFormationLap,
    bool? isRaceLap,
    bool? isQualifyingLap,
    bool? isPracticeLap,
    bool? isTimeTrialLap,
    bool? isDriftLap,
    bool? isDragLap,
    bool? isRallyLap,
    bool? isRallyCrossLap,
    bool? isKartLap,
    bool? isFormulaLap,
    bool? isGT3Lap,
    bool? isGT4Lap,
    bool? isTouringCarLap,
    bool? isPrototypeLap,
    bool? isHypercarLap,
    bool? isSupercarLap,
    bool? isSportsCarLap,
    bool? isMuscleCarLap,
    bool? isClassicCarLap,
    bool? isVintageCarLap,
    bool? isConceptCarLap,
    bool? isVisionCarLap,
    bool? isGr1Lap,
    bool? isGr2Lap,
    bool? isGr3Lap,
    bool? isGr4Lap,
    bool? isGrB,
    bool? isGrX,
    bool? isGrY,
    bool? isGrZ,
    bool? isGr1,
    bool? isGr2,
    bool? isGr3,
    bool? isGr4,
  }) {
    return TelemetryData(
      speed: speed ?? this.speed,
      rpm: rpm ?? this.rpm,
      gear: gear ?? this.gear,
      throttle: throttle ?? this.throttle,
      brake: brake ?? this.brake,
      steering: steering ?? this.steering,
      fuel: fuel ?? this.fuel,
      lapTime: lapTime ?? this.lapTime,
      bestLapTime: bestLapTime ?? this.bestLapTime,
      lapNumber: lapNumber ?? this.lapNumber,
      trackPosition: trackPosition ?? this.trackPosition,
      engineTemp: engineTemp ?? this.engineTemp,
      oilTemp: oilTemp ?? this.oilTemp,
      oilPressure: oilPressure ?? this.oilPressure,
      waterTemp: waterTemp ?? this.waterTemp,
      boost: boost ?? this.boost,
      tireTempFL: tireTempFL ?? this.tireTempFL,
      tireTempFR: tireTempFR ?? this.tireTempFR,
      tireTempRL: tireTempRL ?? this.tireTempRL,
      tireTempRR: tireTempRR ?? this.tireTempRR,
      tireWearFL: tireWearFL ?? this.tireWearFL,
      tireWearFR: tireWearFR ?? this.tireWearFR,
      tireWearRL: tireWearRL ?? this.tireWearRL,
      tireWearRR: tireWearRR ?? this.tireWearRR,
      suspensionFL: suspensionFL ?? this.suspensionFL,
      suspensionFR: suspensionFR ?? this.suspensionFR,
      suspensionRL: suspensionRL ?? this.suspensionRL,
      suspensionRR: suspensionRR ?? this.suspensionRR,
      gForce: gForce ?? this.gForce,
      lateralG: lateralG ?? this.lateralG,
      longitudinalG: longitudinalG ?? this.longitudinalG,
      altitude: altitude ?? this.altitude,
      incline: incline ?? this.incline,
      banking: banking ?? this.banking,
      trackTemp: trackTemp ?? this.trackTemp,
      airTemp: airTemp ?? this.airTemp,
      humidity: humidity ?? this.humidity,
      windSpeed: windSpeed ?? this.windSpeed,
      windDirection: windDirection ?? this.windDirection,
      drsEnabled: drsEnabled ?? this.drsEnabled,
      drsAvailable: drsAvailable ?? this.drsAvailable,
      kersEnabled: kersEnabled ?? this.kersEnabled,
      kersLevel: kersLevel ?? this.kersLevel,
      tcEnabled: tcEnabled ?? this.tcEnabled,
      absEnabled: absEnabled ?? this.absEnabled,
      escEnabled: escEnabled ?? this.escEnabled,
      pitLimiter: pitLimiter ?? this.pitLimiter,
      pitRequest: pitRequest ?? this.pitRequest,
      raceStart: raceStart ?? this.raceStart,
      raceFinish: raceFinish ?? this.raceFinish,
      carName: carName ?? this.carName,
      trackName: trackName ?? this.trackName,
      weather: weather ?? this.weather,
      timeOfDay: timeOfDay ?? this.timeOfDay,
      position: position ?? this.position,
      totalCars: totalCars ?? this.totalCars,
      gapToLeader: gapToLeader ?? this.gapToLeader,
      gapToAhead: gapToAhead ?? this.gapToAhead,
      gapToBehind: gapToBehind ?? this.gapToBehind,
      isLeader: isLeader ?? this.isLeader,
      isLast: isLast ?? this.isLast,
      isPitting: isPitting ?? this.isPitting,
      isOutLap: isOutLap ?? this.isOutLap,
      isInLap: isInLap ?? this.isInLap,
      isFlyingLap: isFlyingLap ?? this.isFlyingLap,
      isWarmUpLap: isWarmUpLap ?? this.isWarmUpLap,
      isFormationLap: isFormationLap ?? this.isFormationLap,
      isRaceLap: isRaceLap ?? this.isRaceLap,
      isQualifyingLap: isQualifyingLap ?? this.isQualifyingLap,
      isPracticeLap: isPracticeLap ?? this.isPracticeLap,
      isTimeTrialLap: isTimeTrialLap ?? this.isTimeTrialLap,
      isDriftLap: isDriftLap ?? this.isDriftLap,
      isDragLap: isDragLap ?? this.isDragLap,
      isRallyLap: isRallyLap ?? this.isRallyLap,
      isRallyCrossLap: isRallyCrossLap ?? this.isRallyCrossLap,
      isKartLap: isKartLap ?? this.isKartLap,
      isFormulaLap: isFormulaLap ?? this.isFormulaLap,
      isGT3Lap: isGT3Lap ?? this.isGT3Lap,
      isGT4Lap: isGT4Lap ?? this.isGT4Lap,
      isTouringCarLap: isTouringCarLap ?? this.isTouringCarLap,
      isPrototypeLap: isPrototypeLap ?? this.isPrototypeLap,
      isHypercarLap: isHypercarLap ?? this.isHypercarLap,
      isSupercarLap: isSupercarLap ?? this.isSupercarLap,
      isSportsCarLap: isSportsCarLap ?? this.isSportsCarLap,
      isMuscleCarLap: isMuscleCarLap ?? this.isMuscleCarLap,
      isClassicCarLap: isClassicCarLap ?? this.isClassicCarLap,
      isVintageCarLap: isVintageCarLap ?? this.isVintageCarLap,
      isConceptCarLap: isConceptCarLap ?? this.isConceptCarLap,
      isVisionCarLap: isVisionCarLap ?? this.isVisionCarLap,
      isGr1Lap: isGr1Lap ?? this.isGr1Lap,
      isGr2Lap: isGr2Lap ?? this.isGr2Lap,
      isGr3Lap: isGr3Lap ?? this.isGr3Lap,
      isGr4Lap: isGr4Lap ?? this.isGr4Lap,
      isGrB: isGrB ?? this.isGrB,
      isGrX: isGrX ?? this.isGrX,
      isGrY: isGrY ?? this.isGrY,
      isGrZ: isGrZ ?? this.isGrZ,
      isGr1: isGr1 ?? this.isGr1,
      isGr2: isGr2 ?? this.isGr2,
      isGr3: isGr3 ?? this.isGr3,
      isGr4: isGr4 ?? this.isGr4,
    );
  }
}
