import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About AI King'),
        backgroundColor: const Color(0xFF2c3e50),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF2c3e50),
              Color(0xFF34495e),
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'About AI King',
                style: GoogleFonts.lato(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'AI King is an advanced AI-based platform designed to enhance productivity, automate tasks, and provide smart insights across multiple domains, including trading, mobile app integration, and intelligent problem solving. It integrates futuristic AI features such as code analysis, glitch detection, and optimization tools, allowing users to scan existing applications for errors and improve efficiency. Its capabilities extend to analyzing market trends, predicting potential profits, and suggesting strategic trading decisions by leveraging AI-powered analytics and machine learning algorithms. The platform also emphasizes user customization, enabling individuals to add unique functionalities like satellite tracking, mobile package deployment, and cross-platform responsiveness. AI King’s interface is optimized for both PC and mobile usage, with responsive design and terminal support for direct application building, making it versatile for developers testing APKs via Firebase or other deployment tools. The application incorporates advanced automation features, such as task scheduling, real-time monitoring, and adaptive learning mechanisms that adjust performance based on user behavior. Additional futuristic elements discussed include time-travel conceptual simulations, network-based temporal analysis, and intelligent recommendation engines that can anticipate user needs. Security and integration have been considered as well, ensuring data is synchronized and accessible while maintaining control over cloud-based interactions. The platform allows extensive customization of branding elements, including logo creation and design adaptation to reflect VIP or trading-specific themes, making it visually appealing and unique for different use cases. Users have discussed the potential for AI King to compete with other apps by introducing features that go beyond typical market offerings, including AI-assisted content creation, automated analytics, and interactive interfaces. The platform is designed for experimentation, enabling developers to test various functionalities, simulate market responses, and integrate additional futuristic modules as needed. AI King’s loading mechanisms, performance optimization, and mobile responsiveness have been highlighted, with detailed attention to ensuring smooth user experience even during resource-intensive operations. Overall, AI King represents a comprehensive, futuristic AI platform that consolidates multiple advanced features—from coding assistance, trading analytics, market predictions, and system optimization to interactive mobile and PC deployment—into a single ecosystem, providing users with extensive capabilities, adaptability, and a vision for continuous enhancement through intelligent automation, strategic insights, and creative customization options, making it a powerful tool for developers, traders, and AI enthusiasts seeking a one-stop solution for integrating AI into practical applications while exploring the frontiers of intelligent, predictive, and adaptive technologies.',
                style: GoogleFonts.lato(
                  fontSize: 16,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 30),
              Text(
                'Firebase Platform Support',
                style: GoogleFonts.lato(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              Table(
                border: TableBorder.all(color: Colors.white24),
                children: const [
                  TableRow(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text('Platform',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold)),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text('Supported',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  TableRow(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text('Android',
                            style: TextStyle(color: Colors.white70)),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child:
                            Text('Yes', style: TextStyle(color: Colors.green)),
                      ),
                    ],
                  ),
                  TableRow(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text('iOS',
                            style: TextStyle(color: Colors.white70)),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child:
                            Text('Yes', style: TextStyle(color: Colors.green)),
                      ),
                    ],
                  ),
                  TableRow(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text('Web',
                            style: TextStyle(color: Colors.white70)),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child:
                            Text('Yes', style: TextStyle(color: Colors.green)),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
