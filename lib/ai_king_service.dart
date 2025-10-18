import 'dart:math';
import 'package:firebase_ai/firebase_ai.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AiKingService {
  bool aiStatus = false;
  bool appOpen = false;
  final FlutterTts _flutterTts = FlutterTts();
  double prevCandleLength = 0.0;

  void speak(String text) async {
    await _flutterTts.speak(text);
  }

  void toggleMasterSwitchManual(bool status) {
    if (appOpen) {
      aiStatus = status;
      if (aiStatus) {
        startBackgroundTasks();
        speak("AI King Trading Bot is now Active");
      } else {
        stopAllTasks();
        speak("AI King Trading Bot is now Inactive");
      }
    } else if (status) {
      speak("Please open the app to activate the AI King Trading Bot.");
    }
  }

  void voiceCommandReceived(String command) {
    final cmd = command.toLowerCase();

    if (cmd.contains("bot off") || cmd.contains("stop bot")) {
      toggleMasterSwitchManual(false);
    } else if (cmd.contains("bot on") || cmd.contains("start bot")) {
      toggleMasterSwitchManual(true);
    }
  }

  void onAppOpen() {
    appOpen = true;
  }

  void onAppClose() {
    appOpen = false;
    toggleMasterSwitchManual(false);
  }

  Map<String, dynamic> analyzeCandle(Map<String, dynamic> candle) {
    final length = candle["high"] - candle["low"];
    final direction = candle["close"] > candle["open"] ? "bullish" : "bearish";
    final trendStrength = length > prevCandleLength ? "stronger" : "weaker";

    prevCandleLength = length;
    return {
      "length": length,
      "direction": direction,
      "trend_strength": trendStrength,
      "time": candle["timestamp"]
    };
  }

  Map<String, dynamic> getRealTimeData() {
    return {
      "latest_candles": fetchWebsocketCandles(),
      "news": fetchRealTimeNews(),
    };
  }

  Map<String, dynamic> fetchWebsocketCandles() {
    return {
      "BTC-USD": {
        "open": Random().nextDouble() * 1000 + 60000,
        "high": Random().nextDouble() * 1000 + 61000,
        "low": Random().nextDouble() * 500 + 59500,
        "close": Random().nextDouble() * 1000 + 60500,
        "timestamp": DateTime.now().toIso8601String(),
      }
    };
  }

  Map<String, dynamic> fetchRealTimeNews() {
    return {"BTC-USD": "Positive news about Bitcoin adoption."};
  }

  Future<Map<String, dynamic>> aiSuggestion(
      List<String> assetList,
      List<Map<String, dynamic>> candleDataList,
      List<String> newsList,
      Map<String, dynamic> historicalPatterns) async {
    final model = FirebaseVertexAI.instance.generativeModel(model: 'gemini-1.5-flash');

    String? bestAsset;
    double bestProfit = -double.infinity;
    String action = "HOLD";

    for (int i = 0; i < assetList.length; i++) {
      final prompt = 'Based on the following data, should I BUY, SELL, or HOLD ${assetList[i]}?\n'
          'Candle Data: ${candleDataList[i]}\n'
          'News: ${newsList[i]}\n'
          'Historical Patterns: ${historicalPatterns.toString()}\n';

      final response = await model.generateContent([Content.text(prompt)]);
      final profit = predictProfit(
          assetList[i], candleDataList[i], newsList[i], historicalPatterns);

      if (response.text != null) {
        if (response.text!.contains("BUY")) {
          action = "BUY";
        } else if (response.text!.contains("SELL")) {
          action = "SELL";
        } else {
          action = "HOLD";
        }
      }

      if (profit > bestProfit) {
        bestProfit = profit;
        bestAsset = assetList[i];
      }
    }

    return {
      "asset": bestAsset,
      "expected_profit": bestProfit,
      "action": action
    };
  }

  double predictProfit(String asset, Map<String, dynamic> candleData, String news,
      Map<String, dynamic> historicalPatterns) {
    speak("Studying market data and applying trading knowledge.");
    final trendScore =
        candleData["length"] * (candleData["direction"] == "bullish" ? 1 : -1);
    final newsScore = analyzeNewsSentiment(news);
    final historyScore = matchHistoricalPatterns(candleData, historicalPatterns);
    final technicalScore = analyzeTechnicalIndicators();

    return trendScore * 0.4 +
        newsScore * 0.2 +
        historyScore * 0.2 +
        technicalScore * 0.2;
  }

  double analyzeNewsSentiment(String news) {
    if (news.contains("Positive")) return 0.5;
    if (news.contains("Negative")) return -0.5;
    return 0.0;
  }

  double matchHistoricalPatterns(
      Map<String, dynamic> candleData, Map<String, dynamic> historicalPatterns) {
    return 0.2;
  }

  double analyzeTechnicalIndicators() {
    // Dummy analysis of technical indicators
    return 0.3;
  }

  void executePaperTrade(String action, String asset) {
    speak("Executing paper trade: $action $asset");
  }

  Map<String, dynamic> loadHistoricalPatterns() {
    return {"pattern1": "bullish_engulfing"};
  }

  void startBackgroundTasks() {}

  void stopAllTasks() {}

  Future<Map<String, dynamic>?> runAiLoop() async {
    if (!aiStatus) return null;

    final realTimeData = getRealTimeData();
    final latestCandles = realTimeData["latest_candles"];
    final latestNews = realTimeData["news"];
    final historicalPatterns = loadHistoricalPatterns();

    final assetList = latestCandles.keys.toList();
    final candleDataList = latestCandles.values
        .map<Map<String, dynamic>>((c) => analyzeCandle(c))
        .toList();
    final newsList = assetList.map<String>((a) => latestNews[a]).toList();

    final suggestion = await aiSuggestion(
        assetList, candleDataList, newsList, historicalPatterns);

    if (suggestion['action'] == 'BUY' || suggestion['action'] == 'SELL') {
      alertUser(suggestion);
      executePaperTrade(suggestion['action'], suggestion['asset']);
    }

    return suggestion;
  }

  void alertUser(Map<String, dynamic> suggestion) {
    speak(
        "AI King suggests ${suggestion['action']} on ${suggestion['asset']}");
  }
}
