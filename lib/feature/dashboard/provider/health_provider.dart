import 'package:flutter/material.dart';
import '../data/models/health_data.dart';

class HealthProvider with ChangeNotifier {
  HealthData? _healthData;
  
  HealthData? get healthData => _healthData;
  
  Future<void> loadHealthData() async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    
    _healthData = HealthData(
      status: 'BAIK',
      postureScore: 92,
      currentTime: 'Saat ini',
      date: '06 YOY',
      temperature: 92,     // ✅ added (in minutes)
      scanProgress: 85,
      sittingDuration: 3,
      targetSittingDuration: 20,

      warnings: 3,                  // ✅ added
      badPostureDuration: '8X',       // ✅ added (in minutes)

      trendData: [40, 60, 75, 85, 90, 92, 95],
      dailyTip: 'Sadun 1 jain duduk. Vakilang kendit dan fakulten pengayag yang aikana 3 metri untuk mengkai kesinikan pengyang Anda.',
    );
    
    notifyListeners();
  }
}
