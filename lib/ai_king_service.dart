import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:firebase_ai/firebase_ai.dart';
import 'package:myapp/financial_data_service.dart';

class AiKingService {
  final _random = Random();
  bool _aiRunning = false;
  bool _masterSwitch = false;
  final _financialDataService = FinancialDataService();
  String _tradingStrategy = 'Day Trading'; // Default strategy

  final _model = FirebaseVertexAI.instance.generativeModel(
    model: 'gemini-1.5-flash',
    generationConfig: GenerationConfig(temperature: 0.9),
    safetySettings: [
      SafetySetting(HarmCategory.unspecified, HarmBlockThreshold.none),
    ],
  );

  // Singleton pattern to ensure only one instance of the service is created
  static final AiKingService _instance = AiKingService._internal();

  factory AiKingService() {
    return _instance;
  }

  AiKingService._internal();

  // Method to be called when the app is opened
  void onAppOpen() {
    if (!_masterSwitch) return;
    _startAiLoop();
  }

  // Method to be called when the app is closed
  void onAppClose() {
    _stopAiLoop();
  }

  // Manually toggle the master switch
  void toggleMasterSwitchManual(bool value) {
    _masterSwitch = value;
    if (_masterSwitch) {
      _startAiLoop();
    } else {
      _stopAiLoop();
    }
  }

  // Start the AI loop
  void _startAiLoop() {
    if (_aiRunning) return;
    _aiRunning = true;
    // Implement your AI loop logic here
    // For example, you can use a Timer to run the loop periodically
    Timer.periodic(const Duration(seconds: 10), (timer) {
      if (!_masterSwitch) {
        timer.cancel();
        _aiRunning = false;
        return;
      }
      runAiLoop();
    });
  }

  // Stop the AI loop
  void _stopAiLoop() {
    _aiRunning = false;
    // Implement your AI loop stop logic here
  }

  // Getter for the AI status
  bool get aiStatus => _masterSwitch;

  // Setter for the trading strategy
  void setTradingStrategy(String strategy) {
    _tradingStrategy = strategy;
  }

  Future<Map<String, dynamic>?> runAiLoop() async {
    if (!_masterSwitch) return null;

    final realTimePrice = await _financialDataService.getRealTimePrice('BTC-USD');

    final prompt = [      Content.text('You are "AI King", a master day trading AI.

Your analysis is purely based on the data provided, and you do not have access to any other information.

You have been provided with the following real-time data:

*   **Real-time price:** $realTimePrice
*   **Trading Strategy:** $_tradingStrategy

Based on this data and the selected trading strategy, your task is to make a single, decisive recommendation: BUY, SELL, or HOLD.

Your response should be a JSON object with two keys:

*   `action`: Your recommendation (BUY, SELL, or HOLD).
*   `expected_profit`: An estimated percentage of profit or loss for this trade. Positive for profit, negative for loss.

**Example Response:**

```json
{
  "action": "BUY",
  "expected_profit": 2.5
}
```'),
    ];

    try {
      final response = await _model.generateContent(prompt);

      if (response.text != null) {
        final jsonResponse = json.decode(response.text!);
        return {
          'action': jsonResponse['action'],
          'expected_profit': jsonResponse['expected_profit'],
        };
      } else {
        return {
          'action': 'HOLD',
          'expected_profit': 0.0,
        };
      }
    } catch (e) {
      return {
        'action': 'Error',
        'expected_profit': 0.0,
      };
    }
  }

  void voiceCommandReceived(String command) {
    // Implement your voice command logic here
  }
}
