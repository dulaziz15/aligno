import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SummaryCard extends StatelessWidget {
  final int postureScore;
  final String sittingDuration;
  final int warnings;
  final String badPostureDuration;

  const SummaryCard({
    super.key,
    required this.postureScore,
    required this.sittingDuration,
    required this.warnings,
    required this.badPostureDuration,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE8E8E8)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 6,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Bagian Header: "Ringkasan Hari Ini"
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Text(
              "Ringkasan Hari Ini",
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
                height: 1.2,
              ),
            ),
          ),

          // Baris pertama (Skor Postur dan Peringatan)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Kolom Kiri: Skor Postur
              Expanded(
                child: _buildSummaryItem(
                  icon: Icons.trending_up_rounded,
                  label: "Skor Postur",
                  value: "$postureScore%",
                  valueColor: const Color(0xFF2E7D32),
                ),
              ),
              const SizedBox(width: 24),
              // Kolom Kanan: Peringatan
              Expanded(
                child: _buildSummaryItem(
                  icon: Icons.warning_amber_rounded,
                  label: "Peringatan",
                  value: "${warnings}x",
                  valueColor: const Color(0xFFF57C00),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Baris kedua (Duduk Baik dan Duduk Buruk)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Kolom Kiri: Duduk Baik
              Expanded(
                child: _buildSummaryItem(
                  icon: Icons.access_time_rounded,
                  label: "Duduk Baik",
                  value: sittingDuration,
                  valueColor: const Color(0xFF1976D2),
                  iconSmall: true,
                ),
              ),
              const SizedBox(width: 24),
              // Kolom Kanan: Duduk Buruk
              Expanded(
                child: _buildSummaryItem(
                  icon: Icons.error_outline_rounded,
                  label: "Duduk Buruk",
                  value: badPostureDuration,
                  valueColor: const Color(0xFFD32F2F),
                  iconSmall: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Helper Widget untuk membangun setiap item ringkasan
  Widget _buildSummaryItem({
    required IconData icon,
    required String label,
    required String value,
    required Color valueColor,
    bool iconSmall = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Ikon dan Label (Baris atas)
        Row(
          children: [
            Icon(
              icon,
              size: 18,
              color: valueColor.withOpacity(0.9),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
                height: 1.2,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        // Nilai (Baris bawah)
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: iconSmall ? 18 : 26,
            fontWeight: FontWeight.w700,
            color: valueColor,
            height: 1.1,
          ),
        ),
      ],
    );
  }
}