import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/main.dart';

class ProfitPotentialCard extends StatelessWidget {
  final double profit;

  const ProfitPotentialCard({super.key, required this.profit});

  @override
  Widget build(BuildContext context) {
    final isPositive = profit >= 0;
    final profitColor = isPositive ? Colors.greenAccent : Colors.redAccent;

    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: royalGold.withOpacity(0.5), width: 1),
      ),
      color: elegantBlack.withOpacity(0.5),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.show_chart, color: royalGold, size: 32),
                const SizedBox(width: 12),
                Text(
                  'Profit Potential',
                  style: GoogleFonts.oswald(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: royalGold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Center(
              child: Column(
                children: [
                  Text(
                    '${profit.toStringAsFixed(2)}%',
                    style: GoogleFonts.lato(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: profitColor,
                      shadows: [
                        Shadow(
                          blurRadius: 10.0,
                          color: profitColor.withOpacity(0.7),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isPositive ? 'Potential Gain' : 'Potential Loss',
                    style: GoogleFonts.roboto(
                      fontSize: 18,
                      color: Colors.white.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
