import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/main.dart';
import 'package:myapp/news_service.dart';

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final NewsService _newsService = NewsService();
  List<dynamic> _newsArticles = [];

  @override
  void initState() {
    super.initState();
    _fetchNews();
  }

  Future<void> _fetchNews() async {
    try {
      final articles = await _newsService.getTopHeadlines();
      setState(() {
        _newsArticles = articles;
      });
    } catch (e) {
      // Handle error
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News Feed'),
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
        child: ListView.builder(
          itemCount: _newsArticles.length,
          itemBuilder: (context, index) {
            final article = _newsArticles[index];

            return Card(
              elevation: 8,
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15.0),
                side: BorderSide(color: royalGold.withOpacity(0.5), width: 1),
              ),
              color: elegantBlack.withOpacity(0.5),
              child: ListTile(
                contentPadding: const EdgeInsets.all(20),
                title: Text(
                  article['title'] ?? '',
                  style: GoogleFonts.oswald(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: royalGold,
                  ),
                ),
                subtitle: Text(
                  '${article['source']?['name'] ?? ''} - ${article['publishedAt'] ?? ''}',
                  style: GoogleFonts.lato(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.7),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
