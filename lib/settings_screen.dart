import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/main.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  double _riskTolerance = 0.5;
  double _investmentAmount = 1000.0;
  String _tradingStrategy = 'Day Trading';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [              elegantBlack,              sapphireBlue.withOpacity(0.6),            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Risk Tolerance',
                style: GoogleFonts.oswald(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: royalGold,
                ),
              ),
              Slider(
                value: _riskTolerance,
                onChanged: (value) {
                  setState(() {
                    _riskTolerance = value;
                  });
                },
                activeColor: royalGold,
                inactiveColor: royalGold.withOpacity(0.3),
              ),
              Text(
                '${(_riskTolerance * 100).toStringAsFixed(0)}%',
                style: GoogleFonts.lato(
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.7),
                ),
              ),
              const SizedBox(height: 40),
              Text(
                'Investment Amount',
                style: GoogleFonts.oswald(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: royalGold,
                ),
              ),
              TextFormField(
                initialValue: _investmentAmount.toString(),
                keyboardType: TextInputType.number,
                style: GoogleFonts.lato(
                  fontSize: 18,
                  color: Colors.white,
                ),
                decoration: InputDecoration(
                  prefixIcon: const Icon(
                    Icons.attach_money,
                    color: royalGold,
                  ),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: royalGold.withOpacity(0.5)),
                  ),
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: royalGold),
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    _investmentAmount = double.tryParse(value) ?? 1000.0;
                  });
                },
              ),
              const SizedBox(height: 40),
              Text(
                'Trading Strategy',
                style: GoogleFonts.oswald(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: royalGold,
                ),
              ),
              DropdownButtonFormField<String>(
                initialValue: _tradingStrategy,
                items: ['Scalping', 'Day Trading', 'Swing Trading', 'Position Trading']
                    .map((strategy) => DropdownMenuItem(
                          value: strategy,
                          child: Text(strategy),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _tradingStrategy = value!;
                  });
                },
                decoration: InputDecoration(
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: royalGold.withOpacity(0.5)),
                  ),
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: royalGold),
                  ),
                ),
                style: GoogleFonts.lato(
                  fontSize: 18,
                  color: Colors.white,
                ),
                dropdownColor: elegantBlack,
              ),
              const SizedBox(height: 40),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    // Save settings
                  },
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: royalGold,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 50, vertical: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  child: const Text('Save Settings'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
