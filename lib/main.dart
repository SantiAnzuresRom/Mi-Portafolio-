import 'package:flutter/material.dart';

import 'package:miweb_santi_anzures/screens/cursos_y_certificaciones_screen.dart';
import 'package:miweb_santi_anzures/screens/datos_personales_screen.dart';
import 'package:miweb_santi_anzures/screens/experiencia_laboral_screen.dart';
import 'package:miweb_santi_anzures/screens/formacion_academica_screen.dart';
import 'package:miweb_santi_anzures/screens/habilidades_screen.dart';
import 'package:miweb_santi_anzures/screens/proyectos_destacados_screen.dart';

void main() {
  runApp(const MyPortfolioApp());
}

class MyPortfolioApp extends StatelessWidget {
  const MyPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portafolio - Juan Santiago Anzures Romero',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF020617),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF8A00), // naranja brand
          brightness: Brightness.dark,
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF020617),
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.white.withOpacity(0.08)),
          ),
        ),
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final _screens = const [
    DatosPersonalesScreen(),
    HabilidadesScreen(),
    FormacionAcademicaScreen(),
    ExperienciaLaboralScreen(),
    CursosYCertificacionesScreen(),
    ProyectosDestacadosScreen(),
  ];

  final _titles = const [
    'Datos personales',
    'Habilidades',
    'Formación académica',
    'Experiencia laboral',
    'Cursos y certificaciones',
    'Proyectos destacados',
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_selectedIndex]), centerTitle: true),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: _screens[_selectedIndex],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Datos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bolt_outlined),
            label: 'Skills',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school_outlined),
            label: 'Formación',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.work_outline),
            label: 'Experiencia',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.workspace_premium),
            label: 'Cursos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.apps_outlined),
            label: 'Proyectos',
          ),
        ],
      ),
    );
  }
}
