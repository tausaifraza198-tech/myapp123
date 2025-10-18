import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AiKingService with ChangeNotifier {
  bool _aiStatus = false;
  bool _appOpen = false;
  double _prevCandleLength = 0.0;
  final FlutterTts _flutterTts = FlutterTts();
  Timer? _timer;

  bool get aiStatus => _aiStatus;
  bool get appOpen => _appOpen;

  AiKingService() {
    _initTts();
  }

  void _initTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.5);
    await _flutterTts.setVolume(1.0);
    await _flutterTts.setPitch(1.0);
  }

  void speak(String text) {
    _flutterTts.speak(text);
  }

  void toggleMasterSwitch(bool status) {
    if (_appOpen) {
      _aiStatus = status;
      if (_aiStatus) {
        _startBackgroundTasks();
        speak("AI King is now ON");
      } else {
        _stopAllTasks();
        speak("AI King is now OFF");
      }
      notifyListeners();
    }
  }

  void onAppOpen() {
    _appOpen = true;
    speak("Welcome! You can now manually turn AI King ON");
    notifyListeners();
  }

  void onAppClose() {
    _appOpen = false;
    if (_aiStatus) {
      toggleMasterSwitch(false);
    }
    notifyListeners();
  }

  void _startBackgroundTasks() {
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_aiStatus) {
        final candle = _generateRandomCandle();
        final analysis = _analyzeCandle(candle);
        final suggestion = _aiSuggestion(analysis);
        alertUser(suggestion);
      }
    });
  }

  void _stopAllTasks() {
    _timer?.cancel();
  }

  Map<String, dynamic> _generateRandomCandle() {
    final random = Random();
    final open = 100 + random.nextDouble() * 10;
    final high = open + random.nextDouble() * 5;
    final low = open - random.nextDouble() * 5;
    final close = low + random.nextDouble() * (high - low);
    return {
      "open": open,
      "high": high,
      "low": low,
      "close": close,
      "timestamp": DateTime.now(),
    };
  }

  Map<String, dynamic> _analyzeCandle(Map<String, dynamic> candle) {
    final length = candle["high"] - candle["low"];
    final direction = candle["close"] > candle["open"] ? "bullish" : "bearish";
    final trendStrength = length > _prevCandleLength ? "stronger" : "weaker";

    _prevCandleLength = length;

    return {
      "length": length,
      "direction": direction,
      "trend_strength": trendStrength,
      "time": candle["timestamp"],
    };
  }

  Map<String, dynamic> _aiSuggestion(Map<String, dynamic> analysis) {
    final profit = _predictProfit(analysis);
    return {
      "asset": "BTC-USD",
      "expected_profit": profit,
      "action": profit > 0 ? "BUY" : "HOLD/SELL",
    };
  }

  double _predictProfit(Map<String, dynamic> analysis) {
    final trendScore = analysis["length"] * (analysis["direction"] == "bullish" ? 1 : -1);
    return trendScore * 0.5;
  }

  void alertUser(Map<String, dynamic> suggestion) {
    speak(
        "AI King suggests ${suggestion['action']} on ${suggestion['asset']} with expected profit ${suggestion['expected_profit'].toStringAsFixed(2)}");
  }
}
