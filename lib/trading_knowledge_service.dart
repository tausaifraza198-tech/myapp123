class TradingKnowledgeService {
  final Map<String, String> _technicalIndicators = {
    'RSI': 'The Relative Strength Index (RSI) is a momentum indicator that measures the speed and change of price movements. It is used to identify overbought or oversold conditions.',
    'MACD': 'The Moving Average Convergence Divergence (MACD) is a trend-following momentum indicator that shows the relationship between two moving averages of a security’s price.',
    'Bollinger Bands': 'Bollinger Bands are volatility bands placed above and below a moving average. Volatility is based on the standard deviation, which changes as volatility increases and decreases.',
  };

  final Map<String, String> _chartPatterns = {
    'Head and Shoulders': 'A chart formation that appears as a baseline with three peaks, the outside two are close in height and the middle is highest. It predicts a bullish-to-bearish trend reversal.',
    'Double Top': 'A bearish reversal pattern that is formed after there is an extended move up. The “tops” are peaks that are formed when the price hits a certain level that can’t be broken.',
    'Cup and Handle': 'A bullish continuation pattern that marks a consolidation period followed by a breakout. It is considered a bullish signal, with the right-hand side of the pattern typically having low trading volume.',
  };

  Map<String, String> getTechnicalIndicators() {
    return _technicalIndicators;
  }

  Map<String, String> getChartPatterns() {
    return _chartPatterns;
  }
}
