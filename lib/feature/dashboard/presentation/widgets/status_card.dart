import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StatusCard extends StatelessWidget {
  final String status;
  final int angle;
  final String idealRange;

  const StatusCard({
    super.key,
    required this.status,
    required this.angle,
    required this.idealRange,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
      decoration: BoxDecoration(
        color: const Color(0xFFF3FBF4), // hijau muda background
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD5F0D8), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon bulat
          Container(
            width: 64,
            height: 64,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFF9EE6A3), // hijau icon_bg
            ),
            child: const Icon(
              Icons.monitor_heart_rounded,
              size: 34,
              color: Color(0xFF26B34A), // hijau gelap
            ),
          ),

          const SizedBox(height: 20),

          Text(
            "STATUS POSTUR",
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF7A8A7C),
            ),
          ),

          const SizedBox(height: 6),

          Text(
            status,
            style: GoogleFonts.inter(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF2BAA46),
            ),
          ),

          const SizedBox(height: 16),

          Text(
            "Sudut Saat Ini",
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            "$angle°",
            style: GoogleFonts.inter(
              fontSize: 34,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            "Target ideal: $idealRange",
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF6C6C6C),
            ),
          ),
        ],
      ),
    );
  }
}
