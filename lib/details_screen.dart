import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/main.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  final FlutterTts _flutterTts = FlutterTts();

  void _speak(String text) async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.speak(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              elegantBlack,
              sapphireBlue.withOpacity(0.6),
            ],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              title: const Text('About AI King'),
              backgroundColor: Colors.transparent,
              elevation: 0,
              floating: true,
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    _buildSectionCard(
                      context,
                      'About AI King',
                      'AI King is an intelligent, voice-controlled trading assistant designed to analyze real-time financial market data, predict trends, and execute trades automatically or semi-automatically under user supervision. The system works on both mobile and PC, providing a secure and fast experience for users who want to maximize profit through data-driven AI decision-making. It works seamlessly on both mobile and PC, offering lightning-fast performance and a natural, friendly Indian voice that supports both Hindi and English. The system connects to multiple verified market APIs and satellites to receive ultra-fast updates, fetching real-time candle data, global buy/sell signals, order book depth, news, and sentiment data. Using satellite connectivity, AI King ensures that trading data reaches it faster than any standard internet-based platform.\n\nAI King studies every candle’s length, timing, and pattern and compares them with thousands of trading books, expert guides, and historical data from 2015 onward. It uses this vast knowledge to understand whether the market is moving upward or downward and decides when to buy, sell, or wait. The system is capable of continuous learning by reading new trading books and applying the logic of top traders and financial experts, allowing it to evolve and increase its accuracy from 90% up to 100% over time.\n\nThe user interacts with AI King through voice commands such as “AI King, buy BTC now,” or “AI King, stop trading,” and the AI responds in a human-like tone. A secure ON/OFF system is built in—when the user says “AI King off,” the system immediately shuts down, but when the user says “AI King on,” it only activates after manual confirmation within the app, ensuring total safety.\n\nInvestment control is a core feature: the user sets an amount limit, for example ₹10,000, and AI King will never exceed that limit. If the user instructs it to “invest ₹2,000,” the AI will trade exactly that much and no more. Every decision follows a strict workflow: first, it receives satellite and market data, then it studies candle charts, checks relevant news, compares all indicators, and if everything aligns, it executes a buy or sell order instantly. If not, it waits for confirmation to reduce risk.\n\nAI King uses advanced satellite and API combinations to achieve millisecond-level speed and first-response trading accuracy. It runs securely on cloud servers, syncing instantly with the user’s mobile phone or desktop app. All user data, voice commands, and trading activity are fully encrypted, preventing any unauthorized access. AI King not only executes trades but also continuously learns from past results, reading books, monitoring markets, and improving its strategy daily.\n\nAI King intelligently connects with verified trading platforms like Groww, Zerodha, and other market APIs to fetch real-time financial data. In addition to this, AI King continuously studies and analyzes all major trading books and technical indicators to improve its accuracy. Before making any decision, AI King compares live data, candle patterns, and historical market behavior from multiple trusted sources. If the market trend looks stable and profitable, AI King automatically applies the correct strategy—either buy or sell—based on precise calculations. This hybrid approach ensures AI King operates faster, more accurately, and benefits from deep market knowledge, helping the user gain maximum profit with minimum risk. 🚀\n\nIn summary, AI King is a self-learning, satellite-powered, voice-activated trading system that studies candles, reads books, tracks global news, and makes intelligent, fast, and safe buy/sell decisions while always staying within user-defined investment limits. It is designed to think like a professional trader—analyzing every signal deeply, responding instantly, and ensuring the user remains fully in control of every action.',
                    ),
                    const SizedBox(height: 20),
                    _buildSectionCard(
                      context,
                      'Voice Command and Conversational AI',
                      'AI King comes with a powerful Voice Command and Conversational AI system that allows it to speak naturally and respond just like a human.\n\nIt can listen to the user’s voice, understand commands in Hindi or English, and reply in a clear, friendly tone.\n\nWhen the user says “AI King, buy now” or “AI King, turn off”, it instantly executes the action while speaking back confirmations like “Yes, buying now” or “Power off activated”.\n\nThis feature uses advanced speech recognition and text-to-speech technology, giving a fully interactive experience.\n\nThe AI learns your speaking style over time, making every conversation smoother, smarter, and more personal.',
                    ),
                    const SizedBox(height: 20),
                    _buildSectionCard(
                      context,
                      'Dual Intelligence System',
                      'AI King operates on a dual intelligence system that combines advanced market analysis with multilingual voice interaction.\n\nWhile one module continuously observes real-time market data from verified sources like Groww, Zerodha, and satellite networks, the second module communicates naturally with the user in any preferred language.\n\nIt listens, understands, and speaks using adaptive voice technology — responding to questions, confirming trades, and explaining live market conditions.\n\nThis dual system makes AI King not just a trading assistant, but a true companion that learns, interacts, and executes decisions with precision and personality. 🌍💬',
                    ),
                    const SizedBox(height: 20),
                    _buildPlatformSupportCard(context),
                    const SizedBox(height: 40),
                    Center(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.black,
                          backgroundColor: royalGold,
                          padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          textStyle: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        child: const Text('Get Started'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _speak("Hello! This is a test of the text-to-speech functionality.");
        },
        backgroundColor: royalGold,
        child: const Icon(Icons.volume_up, color: Colors.black),
      ),
    );
  }

  Widget _buildSectionCard(BuildContext context, String title, String content) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
        side: BorderSide(color: royalGold.withOpacity(0.5), width: 1),
      ),
      color: elegantBlack.withOpacity(0.5),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.oswald(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: royalGold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              content,
              style: GoogleFonts.lato(
                fontSize: 16,
                color: Colors.white.withOpacity(0.8),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlatformSupportCard(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
        side: BorderSide(color: royalGold.withOpacity(0.5), width: 1),
      ),
      color: elegantBlack.withOpacity(0.5),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Platform Support',
              style: GoogleFonts.oswald(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: royalGold,
              ),
            ),
            const SizedBox(height: 10),
            Table(
              border: TableBorder.all(color: royalGold.withOpacity(0.5)),
              children: const [
                TableRow(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('Platform', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('Supported', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                    ),
                  ],
                ),
                TableRow(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('Android', style: TextStyle(color: Colors.white70)),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('Yes', style: TextStyle(color: Colors.green)),
                    ),
                  ],
                ),
                TableRow(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('iOS', style: TextStyle(color: Colors.white70)),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('Yes', style: TextStyle(color: Colors.green)),
                    ),
                  ],
                ),
                TableRow(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('Web', style: TextStyle(color: Colors.white70)),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('Yes', style: TextStyle(color: Colors.green)),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
