import 'package:flutter/material.dart';

import '../widgets/section_title.dart';

class ExperienciaLaboralScreen extends StatelessWidget {
  const ExperienciaLaboralScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final experiencias = [
      ExperienciaItem(
        puesto: 'Mesero',
        empresa: 'Taquería (trabajo informal)',
        periodo: 'Febrero 2020 — Marzo 2023',
        descripcion:
            'Atención directa al cliente, toma de pedidos, servicio en mesa y apoyo en cobro. '
            'Responsable también de apoyo general en limpieza y organización del área de trabajo, '
            'desarrollando habilidades de trato con las personas y trabajo bajo presión.',
      ),
      ExperienciaItem(
        puesto: 'Vendedor / Atención al cliente / Ayudante general',
        empresa: 'Gorditas El Sombrerudo',
        periodo: 'Octubre 2020 — Junio 2024',
        descripcion:
            'Atención al cliente en punto de venta, manejo de efectivo, apoyo en preparación de productos '
            'y limpieza del área. La experiencia fortaleció habilidades de servicio, responsabilidad, '
            'trabajo en equipo y adaptación a horarios rotativos.',
      ),
      ExperienciaItem(
        puesto: 'Colaborador',
        empresa: 'SM Soluciones',
        periodo: 'Agosto 2024 — Enero 2025',
        descripcion:
            'Apoyo en actividades operativas y administrativas dentro de la empresa, incluyendo atención '
            'a clientes, organización de información y soporte en tareas asignadas por el equipo. '
            'Esta experiencia permitió entender mejor la dinámica de trabajo en un entorno de servicios.',
      ),
      ExperienciaItem(
        puesto:
            'Estadía profesional – Diseño y análisis de formularios para identificación de estrés, ansiedad y depresión',
        empresa: 'Universidad Tecnológica de San Juan del Río (UTSJR)',
        periodo: 'Estadía profesional TSU',
        descripcion:
            'Proyecto enfocado en el DISEÑO Y ANÁLISIS DE FORMULARIOS PARA IDENTIFICACIÓN DEL NIVEL DE ESTRÉS, '
            'ANSIEDAD Y DEPRESIÓN EN ESTUDIANTES UNIVERSITARIOS. Incluye la definición de variables, estructura de los '
            'formularios, aplicación de escalas tipo Likert y análisis de las respuestas para detectar niveles de riesgo. '
            'Este trabajo se orienta a apoyar la toma de decisiones en programas de acompañamiento psicológico y bienestar estudiantil.',
      ),
      ExperienciaItem(
        puesto: 'Full-Stack Developer – AI Certification Simulator',
        empresa: 'Xlearnig OnLine',
        periodo: 'Mayo 2026 — Presente',
        descripcion:
            'Desarrollo integral de un simulador bilingüe para certificaciones de idiomas. '
            'Implementé una arquitectura reactiva con Next.js y TypeScript, integrando '
            'modelos de IA Generativa (GPT) para la evaluación automatizada de habilidades '
            'de Speaking y Writing. Utilicé Firebase Firestore para la sincronización '
            'de datos en tiempo real y Framer Motion para una interfaz de usuario '
            'profesional y fluida.',
      ),
      ExperienciaItem(
  puesto: 'Full-Stack Developer – GeoToolTrack',
  empresa: 'Portafolio',
  periodo: 'Septiembre - Noviembre', // Ej. Enero 2026 — Abril 2026
  descripcion:
      'Diseño y desarrollo de una plataforma web optimizada para el rastreo y gestión '
      'de activos en tiempo real. Implementé el frontend dinámico utilizando dart y '
      'integrando mapas interactivos mediante Leaflet / Google Maps API '
      'para la visualización de rutas dinámicas. En el backend, desarrollé microservicios '
      'en Python para el procesamiento eficiente de coordenadas geopolíticas y optimicé '
      'el almacenamiento de datos geoespaciales garantizando una latencia mínima.',
),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(
          title: 'Experiencia laboral',
          icon: Icons.work_outline,
        ),
        const SizedBox(height: 12),
        Column(
          children: experiencias.map((e) => ExperienciaCard(item: e)).toList(),
        ),
      ],
    );
  }
}

class ExperienciaItem {
  final String puesto;
  final String empresa;
  final String periodo;
  final String descripcion;

  ExperienciaItem({
    required this.puesto,
    required this.empresa,
    required this.periodo,
    required this.descripcion,
  });
}

class ExperienciaCard extends StatelessWidget {
  final ExperienciaItem item;

  const ExperienciaCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.secondary;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.puesto,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 2),
            Text(item.empresa, style: TextStyle(color: accent, fontSize: 13)),
            const SizedBox(height: 4),
            Text(
              item.periodo,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 8),
            Text(item.descripcion),
          ],
        ),
      ),
    );
  }
}
