import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

import '../storage/app_provider.dart';
import '../storage/book_provider.dart';
import '../utility/converter.dart';
import '../utility/static_data.dart';
import 'main_screen.dart';

class SplashScreen extends StatefulWidget {
  static const routeName = '/splash-screen';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _boot());
  }

  Future<void> _boot() async {
    final bookProvider = Provider.of<BookProvider>(context, listen: false);
    final appProvider = Provider.of<AppProvider>(context, listen: false);

    await bookProvider.loadBooks();
    appProvider.ready = true;

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      PageTransition(
        type: PageTransitionType.fade,
        duration: const Duration(milliseconds: 420),
        child: const MainScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: hexToColor(colorCanvas),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Library',
              style: GoogleFonts.literata(
                fontSize: 40,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.8,
                color: hexToColor(colorInk),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Your books, quietly arranged',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: 100,
              height: 2,
              child: LinearProgressIndicator(
              backgroundColor: Colors.grey[300],
                  color: Colors.blue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
