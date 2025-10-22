import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/appointments_screen.dart';
import 'services/api_service.dart';
import 'services/security_service.dart';

void main() {
  runApp(const AppServiciosBelleza());
}

class AppServiciosBelleza extends StatelessWidget {
  const AppServiciosBelleza({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Servicios de Belleza',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        useMaterial3: true,
      ),
      home: const MainNavigationScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;
  final List<Widget> _screens = [
    const HomeScreen(),
    const AppointmentsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: 'Mis Citas',
          ),
        ],
      ),
    );
  }
}
