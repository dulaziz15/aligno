import 'package:aligno/feature/dashboard/data/models/health_data.dart';
import 'package:aligno/feature/dashboard/presentation/widgets/trend_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_constants.dart';
import '../widgets/status_card.dart';
import '../widgets/summary_card.dart';
import '../widgets/tips_card.dart';
import '../../provider/health_provider.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final HealthProvider _healthProvider = HealthProvider();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    await _healthProvider.loadHealthData();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final healthData = _healthProvider.healthData;

    if (healthData == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          AppConstants.appName,
          style: GoogleFonts.inter(
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          children: [
            const StatusCard(
              status: 'BAIK',
              angle: 92,
              idealRange: '90-100°',
            ),
            const SizedBox(height: 18),

            /// ✅ Summary Card baru
            SummaryCard(
              postureScore: healthData.scanProgress,
              sittingDuration: healthData.sittingProgress,
              warnings: healthData.warnings,
              badPostureDuration: healthData.badPostureDuration,
            ),
            const SizedBox(height: 18),

            /// ✅ Trend chart baru
            TrendCard(data: healthData.trendData),
            const SizedBox(height: 18),

            /// ✅ Tips Card
            TipsCard(tip: healthData.dailyTip),
          ],
        ),
      ),
    );
  }
}
