import 'dart:math';
import 'package:flutter_tts/flutter_tts.dart';

class AiKingService {
  bool aiStatus = true;
  bool appOpen = false;
  double prevCandleLength = 0;

  final FlutterTts _flutterTts = FlutterTts();

  void speak(String text) async {
    await _flutterTts.speak(text);
  }

  void toggleMasterSwitchManual(bool status) {
    if (appOpen) {
      aiStatus = status;
      if (aiStatus) {
        startBackgroundTasks();
        speak("AI King is now ON");
      } else {
        stopAllTasks();
        speak("AI King is now OFF");
      }
    }
  }

  void voiceCommandReceived(String command) {
    final cmd = command.toLowerCase();

    if (cmd == "ai king off") {
      aiStatus = false;
      stopAllTasks();
      speak("AI King is now OFF");
    } else if (cmd == "ai king on") {
      if (appOpen) {
        aiStatus = true;
        startBackgroundTasks();
        speak("AI King is now ON");
      } else {
        speak("Open AI King app and turn ON manually first");
      }
    }
  }

  void onAppOpen() {
    appOpen = true;
    speak("Welcome! You can now manually turn AI King ON");
  }

  void onAppClose() {
    appOpen = false;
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
    // Dummy data for now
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
    // Dummy data for now
    return {"BTC-USD": "Positive news about Bitcoin adoption."};
  }

  double predictProfit(String asset, Map<String, dynamic> candleData, String news,
      Map<String, dynamic> historicalPatterns) {
    final trendScore = candleData["length"] *
        (candleData["direction"] == "bullish" ? 1 : -1);
    final newsScore = analyzeNewsSentiment(news);
    final historyScore = matchHistoricalPatterns(candleData, historicalPatterns);

    final expectedProfit = trendScore * 0.5 + newsScore * 0.3 + historyScore * 0.2;
    return expectedProfit;
  }

  double analyzeNewsSentiment(String news) {
    // Dummy sentiment analysis
    if (news.contains("Positive")) {
      return 0.5;
    } else if (news.contains("Negative")) {
      return -0.5;
    } else {
      return 0.0;
    }
  }

  double matchHistoricalPatterns(
      Map<String, dynamic> candleData, Map<String, dynamic> historicalPatterns) {
    // Dummy pattern matching
    return 0.2;
  }

  Map<String, dynamic> aiSuggestion(
      List<String> assetList,
      List<Map<String, dynamic>> candleDataList,
      List<String> newsList,
      Map<String, dynamic> historicalPatterns) {
    String? bestAsset;
    double bestProfit = -double.infinity;

    for (int i = 0; i < assetList.length; i++) {
      final profit = predictProfit(
          assetList[i], candleDataList[i], newsList[i], historicalPatterns);
      if (profit > bestProfit) {
        bestProfit = profit;
        bestAsset = assetList[i];
      }
    }

    return {
      "asset": bestAsset,
      "expected_profit": bestProfit,
      "action": bestProfit > 0 ? "BUY" : "HOLD/SELL"
    };
  }

  void alertUser(Map<String, dynamic> suggestion) {
    speak(
        "AI King suggests ${suggestion['action']} on ${suggestion['asset']} with expected profit ${suggestion['expected_profit'].toStringAsFixed(2)}");
  }

  Map<String, dynamic> loadHistoricalPatterns() {
    // Dummy data
    return {"pattern1": "bullish_engulfing"};
  }

  void startBackgroundTasks() {
    // This would be a real implementation of a background task
  }

  void stopAllTasks() {
    // This would be a real implementation of a background task
  }

  Map<String, dynamic> runAiLoop() {
    final realTimeData = getRealTimeData();
    final latestCandles = realTimeData["latest_candles"];
    final latestNews = realTimeData["news"];
    final historicalPatterns = loadHistoricalPatterns();

    final assetList = latestCandles.keys.toList();
    final candleDataList = latestCandles.values
        .map<Map<String, dynamic>>((c) => analyzeCandle(c))
        .toList();
    final newsList = assetList.map<String>((a) => latestNews[a]).toList();

    final suggestion = aiSuggestion(
        assetList, candleDataList, newsList, historicalPatterns);
    alertUser(suggestion);
    return suggestion;
  }
}
