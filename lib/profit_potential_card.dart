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
                Icon(Icons.memory, color: Colors.amber.shade600, size: 32),
                const SizedBox(width: 12),
                Text(
                  'How AI King Works',
                  style: GoogleFonts.oswald(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _buildStep('1', 'Candle Analysis',
                'Analyzes candlestick patterns to determine market direction and strength.'),
            const SizedBox(height: 16),
            _buildStep('2', 'Real-Time Data Fetch',
                'Connects to a real-time data feed to get the latest market information.'),
            const SizedBox(height: 16),
            _buildStep('3', 'Profit Prediction',
                'Predicts potential profit based on trend, news, and historical data.'),
            const SizedBox(height: 16),
            _buildStep('4', 'AI Suggestion',
                'Provides a clear BUY, SELL, or HOLD recommendation.'),
            const SizedBox(height: 16),
            _buildStep('5', 'Voice & Manual Execution',
                'Alerts you with a voice command and awaits your manual confirmation to execute the trade.'),
          ],
        ),
      ),
    );
  }

  Widget _buildStep(String step, String title, String description) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$step.',
          style: GoogleFonts.oswald(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.amber.shade600,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.roboto(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: GoogleFonts.roboto(
                  fontSize: 14,
                  color: Colors.white70,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
