import 'package:flutter/material.dart';

class DatosPersonalesScreen extends StatelessWidget {
  const DatosPersonalesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.secondary;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ===== Avatar / Foto personal =====
        Container(
          width: 110,
          height: 110,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: accent.withOpacity(0.6), width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.4),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
            image: const DecorationImage(
              image: AssetImage('assets/images/profile.jpg'),
              fit: BoxFit.cover,
            ),


          ),
        ),

        const SizedBox(width: 20),

        // ===== Info textual =====
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Juan Santiago Anzures Romero',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Ingeniería en Desarrollo y Gestión de Software • UTSJR',
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 12),
              const Text(
                'Desarrollador de software con enfoque en aplicaciones móviles, web e IoT. '
                'Cuento con experiencia en Flutter, Kotlin, Node.js y Firebase, así como en el diseño de '
                'interfaces tipo dashboard y en la integración con servicios en la nube. Me gusta construir '
                'soluciones bien estructuradas, documentadas y fáciles de usar, siempre cuidando detalles de '
                'experiencia de usuario y mantenibilidad del código.',
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: const [
                  _InfoChip(
                    icon: Icons.email_outlined,
                    label: 'jsadevaisolutions@gmail.com',
                  ),
                  _InfoChip(
                    icon: Icons.location_on_outlined,
                    label: 'Querétaro, MX',
                  ),
                  _InfoChip(icon: Icons.link, label: 'github.com/utsjrsanti14'),
                  _InfoChip(
                    icon: Icons.work_outline,
                    label: 'Disponible para empleo / proyectos',
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 18),
      label: Text(label),
      backgroundColor: Colors.white.withOpacity(0.05),
      side: BorderSide(color: Colors.white.withOpacity(0.1)),
    );
  }
}
