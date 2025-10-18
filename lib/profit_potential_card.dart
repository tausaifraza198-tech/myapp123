
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfitPotentialCard extends StatelessWidget {
  const ProfitPotentialCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.amber.shade600, width: 1),
      ),
      color: Colors.grey[900],
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.monetization_on, color: Colors.amber.shade600, size: 32),
                const SizedBox(width: 12),
                Text(
                  'Profit Potential',
                  style: GoogleFonts.oswald(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'AI King is a paper-trading simulator that reads signals and provides voice alerts. It is designed to help you practice your trading strategies without risking real money.',
              style: GoogleFonts.roboto(
                fontSize: 16,
                color: Colors.white70,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'IMPORTANT: This does NOT place real trades. Replace place_order_api() with exchange code only after thorough testing and with manual confirmation + secure key storage.',
              style: GoogleFonts.roboto(
                fontSize: 14,
                color: Colors.amber.shade600,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
