import 'package:flutter/material.dart';

import '../widgets/section_title.dart';

class ProyectosDestacadosScreen extends StatelessWidget {
  const ProyectosDestacadosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = [
      ProjectItem(
        title: 'Aplicación de control de gasto de luz',
        tech: 'Kotlin · Android',
        description:
            'Aplicación móvil que permite registrar lecturas del medidor de luz, calcular el consumo estimado '
            'en kWh y proyectar el costo aproximado del recibo. El enfoque del proyecto fue crear una interfaz '
            'simple y clara para que cualquier usuario pudiera entender su consumo de energía y tomar mejores decisiones.',
      ),
      ProjectItem(
        title: 'Aplicación de gestión de noticias',
        tech: 'JavaScript · HTML',
        description:
            'Aplicación web tipo panel de noticias donde es posible crear, editar, eliminar y listar publicaciones. '
            'Se utiliza manipulación dinámica del DOM con JavaScript para actualizar el contenido sin recargar la página, '
            'simulando el funcionamiento básico de un gestor de contenidos (CMS) ligero.',
      ),
      ProjectItem(
        title: 'Sistema de ventas',
        tech: 'Java (NetBeans) · SQL',
        description:
            'Sistema de escritorio para la administración de ventas, clientes y productos. Incluye registro de '
            'operaciones, consultas filtradas y almacenamiento de la información en una base de datos SQL. El proyecto '
            'sirvió para reforzar conceptos de bases de datos relacionales, CRUD completo y diseño de interfaces en NetBeans.',
      ),
      ProjectItem(
        title: 'Aplicación de películas',
        tech: 'Flutter · REST API',
        description:
            'App móvil desarrollada en Flutter que consume una API pública de películas para mostrar títulos, pósters, '
            'sinopsis y calificaciones. Implementa navegación entre pantallas, manejo de estados y renderizado de listas '
            'dinámicas, brindando una experiencia fluida de exploración de contenido.',
      ),
      ProjectItem(
        title:
            'Proyecto integrador: dispensador de comida y agua para mascotas',
        tech: 'Flutter · ESP32 · Raspberry Pi',
        description:
            'Solución IoT que combina hardware y software para controlar un dispensador de comida y agua para mascotas. '
            'La aplicación en Flutter se comunica con una placa ESP32 y una Raspberry Pi para activar el dispensado, '
            'definir horarios y monitorear el estado del dispositivo, integrando conceptos de automatización y control remoto.',
      ),
      ProjectItem(
        title: 'App de traducción y generación de PDFs para smartwatch',
        tech: 'Dart · Flutter (Wear OS)',
        description:
            'Aplicación desarrollada para smartwatch que permite introducir o seleccionar texto desde la muñeca, traducirlo '
            'y generar un archivo PDF con los resultados. El proyecto se enfocó en adaptar interfaces a pantallas pequeñas, '
            'gestionar archivos y optimizar la experiencia en dispositivos wearables.',
      ),
      ProjectItem(
        title: 'Aplicación de control de gastos',
        tech: 'Node.js',
        description:
            'Aplicación web enfocada en el control de finanzas personales, donde el usuario puede registrar ingresos y gastos, '
            'organizar categorías y visualizar resúmenes básicos. Este proyecto permitió practicar la creación de una API y el '
            'manejo de lógica de negocio en el lado del servidor con Node.js.',
      ),
      ProjectItem(
        title: 'GeoToolTrack',
        tech: 'Flutter Web · Firebase Auth · Firestore',
        description:
            'Plataforma web tipo dashboard para la gestión de herramientas de trabajo, clientes, proveedores, empleados, '
            'solicitudes y préstamos. Integra autenticación con roles (administrador y empleado) usando Firebase Authentication '
            'y almacenamiento de datos en Cloud Firestore, con una interfaz pensada para uso en entorno operativo.',
      ),
      ProjectItem(
        title: 'Test vocacional',
        tech: 'Dart · Flutter',
        description:
            'Aplicación de test vocacional desarrollada en Flutter que presenta un conjunto de preguntas organizadas por áreas '
            'de interés (por ejemplo: tecnología, salud, negocios, arte). Al finalizar, la app calcula los puntajes por categoría '
            'y muestra al usuario las áreas donde tiene mayor afinidad, junto con sugerencias de carreras o campos profesionales. '
            'El proyecto se centra en el manejo de estados, lógica de puntuación y presentación de resultados de manera clara e intuitiva.',
      ),
      ProjectItem(
        title: 'Propuesta de CRM para restaurante Fogón Mexicano',
        tech: 'Dart · Flutter · Firebase',
        description:
            'Diseño y desarrollo de la propuesta de un sistema CRM para el restaurante Fogón Mexicano, enfocado en la gestión '
            'de clientes, reservas y seguimiento de visitas. El sistema contempla registro de clientes, historial de consumo, '
            'segmentación básica, control de reservaciones y panel para administración. El proyecto se orienta a mejorar la relación '
            'con los clientes y centralizar la información comercial del restaurante.',
      ),
      ProjectItem(
        title:
            'Diseño y análisis de formularios para identificación de estrés, ansiedad y depresión',
        tech: 'Diseño de instrumentos · Análisis de datos',
        description:
            'Proyecto enfocado en el DISEÑO Y ANÁLISIS DE FORMULARIOS PARA IDENTIFICACIÓN DEL NIVEL DE ESTRÉS, ANSIEDAD Y DEPRESIÓN '
            'EN ESTUDIANTES UNIVERSITARIOS. Incluye la definición de variables, estructura de los formularios, aplicación de escalas '
            'tipo Likert y análisis de las respuestas para detectar niveles de riesgo. Este trabajo se orienta a apoyar la toma de '
            'decisiones en programas de acompañamiento psicológico y bienestar estudiantil.',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(
          title: 'Proyectos destacados',
          icon: Icons.apps_outlined,
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth > 700;
            if (isWide) {
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: projects
                    .map(
                      (p) => SizedBox(
                        width: (constraints.maxWidth - 12) / 2,
                        child: ProjectCard(item: p),
                      ),
                    )
                    .toList(),
              );
            }
            return Column(
              children: projects.map((p) => ProjectCard(item: p)).toList(),
            );
          },
        ),
      ],
    );
  }
}

class ProjectItem {
  final String title;
  final String tech;
  final String description;

  ProjectItem({
    required this.title,
    required this.tech,
    required this.description,
  });
}

class ProjectCard extends StatelessWidget {
  final ProjectItem item;

  const ProjectCard({super.key, required this.item});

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
              item.title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 4),
            Text(item.tech, style: TextStyle(color: accent, fontSize: 13)),
            const SizedBox(height: 8),
            Text(item.description),
          ],
        ),
      ),
    );
  }
}
