import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/ai_king_service.dart';
import 'package:myapp/details_screen.dart';
import 'package:myapp/live_chart.dart';
import 'package:myapp/main.dart';
import 'package:myapp/news_feed_screen.dart';
import 'package:myapp/profit_potential_card.dart';
import 'package:myapp/settings_screen.dart';
import 'package:myapp/trading_history_screen.dart';
import 'package:provider/provider.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  final SpeechToText _speechToText = SpeechToText();
  final AiKingService _aiKingService = AiKingService();
  String _signal = "HOLD";
  Color _signalColor = royalGold;
  double _profit = 0.0;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _initSpeech();
    _aiKingService.onAppOpen();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );

    _animationController.forward();
    _scaleController.forward();
  }

  @override
  void dispose() {
    _aiKingService.onAppClose();
    _animationController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  void _initSpeech() async {
    await _speechToText.initialize();
    setState(() {});
  }

  void _startListening() async {
    await _speechToText.listen(onResult: _onSpeechResult);
    setState(() {});
  }

  void _stopListening() async {
    await _speechToText.stop();
    setState(() {});
  }

  void _onSpeechResult(SpeechRecognitionResult result) {
    final command = result.recognizedWords.toLowerCase();
    if (command.contains('next') || command.contains('signal')) {
      _generateSignal();
    } else if (command.contains('details') || command.contains('show')) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const DetailsScreen()),
      );
    } else {
      _aiKingService.voiceCommandReceived(command);
    }
  }

  void _generateSignal() async {
    final suggestion = await _aiKingService.runAiLoop();
    if (suggestion != null) {
      setState(() {
        _signal = suggestion['action'];
        _profit = suggestion['expected_profit'];
        if (_signal == "BUY") {
          _signalColor = Colors.green;
        } else if (_signal == "SELL") {
          _signalColor = Colors.red;
        } else {
          _signalColor = royalGold;
        }
      });
    }
  }

  void _toggleBot(bool value) {
    setState(() {
      _aiKingService.toggleMasterSwitchManual(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: themeProvider.themeMode == ThemeMode.dark
                ? [elegantBlack, sapphireBlue.withOpacity(0.6)]
                : [Colors.white, royalGold.withOpacity(0.2)],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              actions: [
                IconButton(
                  icon: Icon(
                    themeProvider.themeMode == ThemeMode.dark
                        ? Icons.light_mode
                        : Icons.dark_mode,
                    color: royalGold,
                  ),
                  onPressed: () {
                    themeProvider.toggleTheme();
                  },
                ),
                IconButton(
                  icon: Icon(
                    _speechToText.isListening ? Icons.mic_off : Icons.mic,
                    color: royalGold,
                  ),
                  onPressed: _speechToText.isListening
                      ? _stopListening
                      : _startListening,
                ),
              ],
            ),
            SliverToBoxAdapter(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 20.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Trading Bot',
                                style: GoogleFonts.lato(
                                  fontSize: 18,
                                  color: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.color,
                                ),
                              ),
                              Switch(
                                value: _aiKingService.aiStatus,
                                onChanged: _toggleBot,
                                activeTrackColor: royalGold.withAlpha(128),
                                activeThumbColor: royalGold,
                              ),
                            ],
                          ),
                          Text(
                            _aiKingService.aiStatus ? 'Active' : 'Inactive',
                            style: GoogleFonts.lato(
                              fontSize: 16,
                              color: _aiKingService.aiStatus
                                  ? Colors.green
                                  : Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 20),
                          ScaleTransition(
                            scale: _scaleAnimation,
                            child: Text(
                              'AI King',
                              style: GoogleFonts.oswald(
                                fontSize: 60,
                                fontWeight: FontWeight.bold,
                                color: royalGold,
                                shadows: [
                                  Shadow(
                                    blurRadius: 20.0,
                                    color: royalGold.withOpacity(0.7),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Your AI Trading Assistant',
                            style: GoogleFonts.lato(
                              fontSize: 20,
                              color: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.color
                                  ?.withOpacity(0.7),
                            ),
                          ),
                          const SizedBox(height: 40),
                          Container(
                            height: 200,
                            width: double.infinity,
                            margin:
                                const EdgeInsets.symmetric(horizontal: 20),
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .colorScheme
                                  .surface
                                  .withAlpha(50),
                              borderRadius: BorderRadius.circular(10),
                              border:
                                  Border.all(color: royalGold.withAlpha(128)),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: const LiveChart(),
                            ),
                          ),
                          const SizedBox(height: 40),
                          if (_aiKingService.aiStatus)
                            Text(
                              _signal,
                              style: GoogleFonts.lato(
                                fontSize: 60,
                                fontWeight: FontWeight.bold,
                                color: _signalColor,
                                shadows: [
                                  Shadow(
                                    blurRadius: 10.0,
                                    color: _signalColor.withAlpha(178),
                                  ),
                                ],
                              ),
                            ),
                          const SizedBox(height: 40),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ElevatedButton(
                                onPressed: _generateSignal,
                                style: ElevatedButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  backgroundColor: royalGold,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 50, vertical: 20),
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(10.0),
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                child: const Text('Next Signal'),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            const DetailsScreen()),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  foregroundColor: royalGold,
                                  backgroundColor: Colors.transparent,
                                  side: const BorderSide(color: royalGold),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 50, vertical: 20),
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(10.0),
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                child: const Text('Details'),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            const TradingHistoryScreen()),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  foregroundColor: royalGold,
                                  backgroundColor: Colors.transparent,
                                  side: const BorderSide(color: royalGold),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 50, vertical: 20),
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(10.0),
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                child: const Text('History'),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            const SettingsScreen()),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  foregroundColor: royalGold,
                                  backgroundColor: Colors.transparent,
                                  side: const BorderSide(color: royalGold),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 50, vertical: 20),
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(10.0),
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                child: const Text('Settings'),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            const NewsFeedScreen()),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  foregroundColor: royalGold,
                                  backgroundColor: Colors.transparent,
                                  side: const BorderSide(color: royalGold),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 50, vertical: 20),
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(10.0),
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                child: const Text('News'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 40),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 20.0),
                            child: ProfitPotentialCard(profit: _profit),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
