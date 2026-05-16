import 'package:flutter/material.dart';

import '../widgets/section_title.dart';

class FormacionAcademicaScreen extends StatelessWidget {
  const FormacionAcademicaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      EducacionItem(
        institution: 'Colegio de Bachilleres del Estado de Querétaro',
        period: '24-08-2019 — 15-05-2023',
        title:
            'Capacitación en Tecnologías de la Información y la Comunicación',
      ),
      EducacionItem(
        institution: 'Universidad Tecnológica de San Juan del Río',
        period: '24-08-2022 — 20-08-2024',
        title:
            'TSU en Tecnologías de la Información Área Desarrollo de Software Multiplataforma',
      ),
      EducacionItem(
        institution: 'Universidad Tecnológica de San Juan del Río',
        period: '20-08-2024 — Abril 2026 (En curso)',
        title: 'Ingeniería en Desarrollo y Gestión de Software',
      ),
      EducacionItem(
        institution:
            'Instituto de Capacitación para el Trabajo del Estado de Querétaro',
        period: 'Septiembre 2018 — Enero 2019',
        title: 'Capacitación en Mecánica Automotriz (Trunco)',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(
          title: 'Formación académica',
          icon: Icons.school_outlined,
        ),
        const SizedBox(height: 12),
        Column(children: items.map((e) => EducacionCard(item: e)).toList()),
      ],
    );
  }
}

class EducacionItem {
  final String institution;
  final String period;
  final String title;

  EducacionItem({
    required this.institution,
    required this.period,
    required this.title,
  });
}

class EducacionCard extends StatelessWidget {
  final EducacionItem item;

  const EducacionCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.institution,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 4),
            Text(
              item.period,
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
            const SizedBox(height: 6),
            Text(item.title),
          ],
        ),
      ),
    );
  }
}
