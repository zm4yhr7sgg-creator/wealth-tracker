import 'package:flutter/material.dart';

void main() {
  runApp(const WealthTrackerApp());
}

class WealthTrackerApp extends StatelessWidget {
  const WealthTrackerApp({super.key});

  static const Color backgroundBlue = Color(0xFF3F9CFF);
  static const Color cardBlue = Color(0xFF1976D2);
  static const Color accentYellow = Color(0xFFFFD54F);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Wealth Tracker',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: backgroundBlue,
        colorScheme: ColorScheme.fromSeed(
          seedColor: backgroundBlue,
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: cardBlue,
          foregroundColor: accentYellow,
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color backgroundBlue = Color(0xFF3F9CFF);
  static const Color cardBlue = Color(0xFF1976D2);
  static const Color accentYellow = Color(0xFFFFD54F);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundBlue,
      appBar: AppBar(
        title: const Text(
          'Wealth Tracker',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const InfoCard(
                  title: 'Wealth Score',
                  value: '85',
                ),
                const SizedBox(height: 18),

                const InfoCard(
                  title: 'Net Worth',
                  value: '\$25,000',
                ),
                const SizedBox(height: 18),

                const InfoCard(
                  title: 'Financial Freedom Progress',
                  value: '15%',
                ),
                const SizedBox(height: 18),

                const Text(
                  'Next Goal',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: accentYellow,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),

                const Text(
                  '\$27,000',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: accentYellow,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),

                Center(
                  child: SizedBox(
                    width: 180,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: const LinearProgressIndicator(
                        value: 0.93,
                        minHeight: 12,
                        backgroundColor: Color(0xFFBBDEFB),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          accentYellow,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 28),

                const InfoCard(
                  title: 'Projected Millionaire Age',
                  value: '45',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  final String title;
  final String value;

  const InfoCard({
    super.key,
    required this.title,
    required this.value,
  });

  static const Color cardBlue = Color(0xFF1976D2);
  static const Color accentYellow = Color(0xFFFFD54F);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 310,
      child: Card(
        color: cardBlue,
        elevation: 6,
        shadowColor: Colors.black38,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 18,
          ),
          child: Column(
            children: [
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: accentYellow,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                value,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: accentYellow,
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}