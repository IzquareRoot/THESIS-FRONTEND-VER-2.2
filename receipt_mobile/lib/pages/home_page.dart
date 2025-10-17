import 'package:flutter/material.dart';
import 'dashboard_page.dart';
import 'upload_page.dart';
import 'receipts_page.dart';
import '../utils/glass_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var idx = 0;
  final pages = const [DashboardPage(), UploadPage(), ReceiptsPage()];
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: const Color(0xFF16181E),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.fromARGB(255, 134, 134, 255), Color(0xFF16181E)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: PageView(
            controller: _pageController,
            onPageChanged: (page) => setState(() => idx = page),
            children: pages,
          ),
        ),
      ),
      bottomNavigationBar: GlassCard(
        radius: 26,
        padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 22),
        boxShadow: [
          BoxShadow(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.18),
              blurRadius: 40,
              offset: Offset(0, 7)),
        ],
        child: NavigationBar(
          height: 68,
          selectedIndex: idx,
          onDestinationSelected: (i) {
            setState(() => idx = i);
            _pageController.animateToPage(
              i,
              duration: const Duration(milliseconds: 420),
              curve: Curves.easeInOut,
            );
          },
          indicatorColor:
              Theme.of(context).colorScheme.primary.withOpacity(0.19),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.dashboard_customize_outlined),
              selectedIcon: Icon(Icons.dashboard_rounded),
              label: 'Dashboard',
            ),
            NavigationDestination(
              icon: Icon(Icons.camera_alt_outlined),
              selectedIcon: Icon(Icons.camera_alt),
              label: 'Upload',
            ),
            NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined),
              selectedIcon: Icon(Icons.receipt_long),
              label: 'Receipts',
            ),
          ],
        ),
      ),
    );
  }
}
