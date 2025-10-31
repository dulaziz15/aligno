import 'package:aligno/feature/dashboard/data/models/health_data.dart';

abstract class HealthRepository {
  Future<HealthData> getHealthData();
}