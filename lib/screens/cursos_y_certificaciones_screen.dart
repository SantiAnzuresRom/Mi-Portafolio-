import 'package:flutter/material.dart';
import '../widgets/section_title.dart'; // Asegúrate de que la ruta sea correcta

class CursosYCertificacionesScreen extends StatelessWidget {
  const CursosYCertificacionesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final providers = [
      CourseProvider(
        name: 'Microsoft',
        courses: [
          'Introducción a Git',
          'Introducción a GitHub',
          'Introducción a Kubernetes',
          'Introducción a los contenedores de Docker',
        ],
      ),
      CourseProvider(
        name: 'MongoDB',
        courses: [
          'Introduction to MongoDB', 
          'MongoDB Transactions'
        ],
      ),
      CourseProvider(
        name: 'Coursera',
        courses: [
          'Aspectos básicos: Datos, datos, en todas partes — Google',
          'Camino a la Excelencia en Gestión de Proyectos — UC Chile',
          'English for Career Development — University of Pennsylvania',
          'Cloud Data Engineering — Duke University',
          'Inicio y planificación de proyectos — UC Irvine',
          'Introducción a Lean Six Sigma — Tecnológico de Monterrey',
          'The Science of Well-Being — Yale University',
          'Primeros Auxilios Psicológicos (PAP) — U. Autónoma de Barcelona',
        ],
      ),
      CourseProvider(
        name: 'Santander',
        courses: [
          'Excel',
          'Fundamentos de ChatGPT',
          'Gestión de Proyectos y Fundamentos de metodología Agile',
          'Prompting responsable: maximiza la IA en tu negocio',
          'Inteligencia Artificial Generativa',
          'Reglas de la IA: cómo usarla sin correr riesgos legales',
          'Seguridad digital para tu día a día',
        ],
      ),
      CourseProvider(
        name: 'Cisco Networking Academy',
        courses: [
          'Introduction to IoT',
          'IoT Fundamentals: Connecting Things',
          'IoT Fundamentals: Big Data & Analytics',
          'IoT Fundamentals: IoT Security',
          'CCNAv7: Introduction to Networks',
          'Introducción a la Ciencia de Datos',
        ],
      ),
    ];

    return SingleChildScrollView( // Agregado para que puedas hacer scroll si hay muchos cursos
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            title: 'Cursos y certificaciones',
            icon: Icons.workspace_premium,
          ),
          const SizedBox(height: 12),
          Column(
            children: providers
                .map(
                  (p) => Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    elevation: 2, // Un toque de sombra para que resalte
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(14.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            p.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.blueAccent, // Color para resaltar el proveedor
                            ),
                          ),
                          const SizedBox(height: 8),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: p.courses
                                .map(
                                  (c) => Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 3.0,
                                    ),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text('• ', 
                                          style: TextStyle(fontWeight: FontWeight.bold)
                                        ),
                                        Expanded(
                                          child: Text(
                                            c,
                                            style: const TextStyle(fontSize: 14),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class CourseProvider {
  final String name;
  final List<String> courses;

  CourseProvider({required this.name, required this.courses});
}