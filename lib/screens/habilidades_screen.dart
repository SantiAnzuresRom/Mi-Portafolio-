import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../widgets/section_title.dart';

class SkillsScreen extends StatelessWidget {
  const SkillsScreen({super.key});

  // --- DICCIONARIO DE SVGS ---
  // He incluido los colores oficiales de cada marca para que resalten
  static const Map<String, String> _svgIcons = {
    'JavaScript': '''<svg viewBox="0 0 24 24" fill="#F7DF1E" xmlns="http://www.w3.org/2000/svg"><path d="M1.5 1.5h21v21h-21v-21zm19.5 18.5V11h-3v2.5c0 .8-.5 1.5-1.5 1.5s-1.5-.7-1.5-1.5V11h-3v2.5c0 2.5 2 4.5 4.5 4.5s4.5-2 4.5-4.5V11zM6 11v5c0 1.5 1.2 2.5 2.5 2.5S11 17.5 11 16v-5H8v5c0 .3-.2.5-.5.5s-.5-.2-.5-.5v-5H4z"/></svg>''',
    'TypeScript': '''<svg viewBox="0 0 24 24" fill="#3178C6" xmlns="http://www.w3.org/2000/svg"><path d="M1.5 1.5h21v21h-21v-21zm17.5 13.5h-2.5V11h-3v7.5H16V15h3v-1.5zM11 11H5v2.5h1.75V18.5H9.5V13.5H11V11z"/></svg>''',
    'Dart': '''<svg viewBox="0 0 24 24" fill="#0175C2" xmlns="http://www.w3.org/2000/svg"><path d="M12.1 2L2 12.1l2.5 2.5L12.1 22l7.4-7.4 2.5-2.5L12.1 22l-7.4-7.4-2.5-2.5L12.1 2zm0 4.2l5.3 5.3-5.3 5.3-5.3-5.3 5.3-5.3z"/></svg>''',
    'Flutter': '''<svg viewBox="0 0 24 24" fill="#02569B" xmlns="http://www.w3.org/2000/svg"><path d="M14.3 2.3L5 11.6l2.3 2.3 9.3-9.3-2.3-2.3zm0 9.3l-4.7 4.7 4.7 4.7 7-7-7-7z"/></svg>''',
    'Firebase': '''<svg viewBox="0 0 24 24" fill="#FFCA28" xmlns="http://www.w3.org/2000/svg"><path d="M3.9 18.4L5.5 3.1l3.2 6.1 7.4-7.4 1.5 1.5L20.1 18.4l-8.1 4.1-8.1-4.1z"/></svg>''',
    'Python': '''<svg viewBox="0 0 24 24" fill="#3776AB" xmlns="http://www.w3.org/2000/svg"><path d="M12 2C6.5 2 6 2.5 6 5.5v2h6v1H5.5C2.5 8.5 2 9 2 14.5s.5 6 6 6h2v-3c0-2 1-3 3-3s3 1 3 3v3h2c5.5 0 6-.5 6-6s-.5-6-6-6h-2v-1h6V5.5C22 2.5 21.5 2 16 2h-4z"/></svg>''',
    'Next.js': '''<svg viewBox="0 0 24 24" fill="#FFFFFF" xmlns="http://www.w3.org/2000/svg"><path d="M12 2C6.47 2 2 6.47 2 12s4.47 10 10 10 10-4.47 10-10S17.53 2 12 2zm4.5 15.5L11 10.5V17H9V7h2l5.5 8V7h2v10.5h-2z"/></svg>''',
  };

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            title: 'Tecnologías y Frameworks',
            icon: Icons.code,
          ),
          const SizedBox(height: 15),
          // Grid de Hard Skills
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            children: _svgIcons.entries.map((entry) {
              return SkillCard(name: entry.key, svgCode: entry.value);
            }).toList(),
          ),

          const SizedBox(height: 30),
          
          const SectionTitle(
            title: 'Habilidades Blandas',
            icon: Icons.psychology,
          ),
          const SizedBox(height: 15),
          // Chips para Soft Skills
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              SoftSkillChip(label: 'Resolución de problemas'),
              SoftSkillChip(label: 'Trabajo en equipo'),
              SoftSkillChip(label: 'Gestión del tiempo'),
              SoftSkillChip(label: 'Comunicación efectiva'),
              SoftSkillChip(label: 'Adaptabilidad'),
              SoftSkillChip(label: 'Liderazgo'),
            ],
          ),
        ],
      ),
    );
  }
}

// --- WIDGET PARA CADA TECNOLOGÍA ---
class SkillCard extends StatelessWidget {
  final String name;
  final String svgCode;

  const SkillCard({super.key, required this.name, required this.svgCode});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.string(
            svgCode,
            height: 32,
            width: 32,
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// --- WIDGET PARA SOFT SKILLS ---
class SoftSkillChip extends StatelessWidget {
  final String label;
  const SoftSkillChip({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label, style: const TextStyle(fontSize: 12)),
      backgroundColor: Colors.blueGrey.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: Colors.blueAccent, width: 0.5),
      ),
    );
  }
}