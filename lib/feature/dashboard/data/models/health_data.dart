class HealthData {
  final String status;
  final int postureScore;
  final String currentTime;
  final String date;
  final int temperature;
  final int scanProgress;
  final int sittingDuration;
  final int targetSittingDuration;
  final int warnings;               // ✅ TAMBAHKAN
  final String badPostureDuration;     // ✅ TAMBAHKAN
  final List<int> trendData;
  final String dailyTip;

  const HealthData({
    required this.status,
    required this.postureScore,
    required this.currentTime,
    required this.date,
    required this.temperature,
    required this.scanProgress,
    required this.sittingDuration,
    required this.targetSittingDuration,
    required this.warnings,              // ✅
    required this.badPostureDuration,     // ✅
    required this.trendData,
    required this.dailyTip,
  });

  double get progressPercentage => scanProgress / 100.0;
  String get sittingProgress => '$sittingDuration/$targetSittingDuration';
}
