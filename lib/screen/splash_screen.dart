import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

import '../storage/app_provider.dart';
import '../storage/book_provider.dart';
import '../utility/converter.dart';
import '../utility/static_data.dart';
import '../widget/app/empty_state_widget.dart';
import 'main_screen.dart';

class SplashScreen extends StatefulWidget {
  static const routeName = '/splash-screen';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _booting = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _boot());
  }

  Future<void> _boot() async {
    setState(() => _booting = true);

    final bookProvider = Provider.of<BookProvider>(context, listen: false);
    final appProvider = Provider.of<AppProvider>(context, listen: false);

    await bookProvider.loadBooks();
    appProvider.ready = true;

    if (!mounted) return;

    if (bookProvider.hasBooks) {
      Navigator.pushReplacement(
        context,
        PageTransition(
          type: PageTransitionType.fade,
          duration: const Duration(milliseconds: 420),
          child: const MainScreen(),
        ),
      );
      return;
    }

    // No data / load failed — stay here so the user can see it and retry.
    setState(() => _booting = false);
  }

  @override
  Widget build(BuildContext context) {
    final bookProvider = Provider.of<BookProvider>(context);

    return Scaffold(
      backgroundColor: hexToColor(colorCanvas),
      body: Center(
        child: _booting
            ? Column(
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
                    width: 120,
                    child: LinearProgressIndicator(
                      minHeight: 2,
                      backgroundColor: hexToColor(colorShelf),
                      color: hexToColor(colorAccent),
                    ),
                  ),
                ],
              )
            : EmptyStateWidget(
                title: 'Nothing to show',
                message: bookProvider.loadError.isNotEmpty
                    ? bookProvider.loadError
                    : 'Books did not load.',
                icon: Icons.cloud_off_outlined,
                onRetry: _boot,
              ),
      ),
    );
  }
}
