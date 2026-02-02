import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'screens/feed_screen.dart';

void main() async {
  // Load environment variables from .env file
  await dotenv.load(fileName: '.env');

  runApp(const ChaiMockApp());
}

class ChaiMockApp extends StatelessWidget {
  const ChaiMockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: FeedScreen());
  }
}
