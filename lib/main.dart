import 'package:flutter/material.dart';
import 'models/vendor_model.dart';
import 'screens/about_screen.dart';
import 'screens/home_screen.dart';
import 'screens/services_screen.dart';

void main() {
  runApp(const FarhetnaApp());
}

class FarhetnaApp extends StatelessWidget {
  const FarhetnaApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color darkBg = Color(0xFF121212);
    const Color goldAccent = Color(0xFFD4AF37);

    return MaterialApp(
      title: 'FARHETNA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: darkBg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: goldAccent,
          brightness: Brightness.dark,
          primary: goldAccent,
          secondary: const Color(0xFFD6836C),
          surface: darkBg,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF161616),
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
      ),
      home: const FarhetnaMainShell(),
    );
  }
}

class FarhetnaMainShell extends StatefulWidget {
  const FarhetnaMainShell({super.key});

  @override
  State<FarhetnaMainShell> createState() => _FarhetnaMainShellState();
}

class _FarhetnaMainShellState extends State<FarhetnaMainShell> {
  int _currentIndex = 0;
  ServiceCategory _servicesCategory = ServiceCategory.hauteCouture;

  void _openServicesCategory(ServiceCategory category) {
    setState(() {
      _servicesCategory = category;
      _currentIndex = 1;
    });
  }

  void _openAboutTab() {
    setState(() {
      _currentIndex = 2;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
        onSelectCategory: _openServicesCategory,
        onGoToAbout: _openAboutTab,
      ),
      ServicesScreen(
        initialCategory: _servicesCategory,
      ),
      const AboutScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'FARHETNA',
          style: TextStyle(
            letterSpacing: 5.0,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: const Color.fromRGBO(212, 175, 55, 0.25),
          ),
        ),
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        backgroundColor: const Color(0xFF181818),
        indicatorColor: const Color.fromRGBO(212, 175, 55, 0.22),
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: Color(0xFFD4AF37)),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.diamond_outlined),
            selectedIcon: Icon(Icons.diamond, color: Color(0xFFD4AF37)),
            label: 'Services',
          ),
          NavigationDestination(
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info, color: Color(0xFFD4AF37)),
            label: 'About',
          ),
        ],
      ),
    );
  }
}