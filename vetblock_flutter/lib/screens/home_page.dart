import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final regions = [
      {
        'id': 'cabeca',
        'label': 'Cabeça',
        'icon': '🐕',
        'description': 'Bloqueios da região cefálica',
        'disabled': true,
        'route': null,
      },
      {
        'id': 'torax',
        'label': 'Tórax',
        'icon': '🫁',
        'description': 'Bloqueios da região torácica',
        'disabled': false,
        'route': '/torax',
      },
      {
        'id': 'abdome',
        'label': 'Abdome',
        'icon': '🩺',
        'description': 'Bloqueios da região abdominal',
        'disabled': true,
        'route': null,
      },
      {
        'id': 'pelve',
        'label': 'Pelve',
        'icon': '🦴',
        'description': 'Bloqueios da região pélvica',
        'disabled': true,
        'route': null,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              color: const Color(0xFF1A1A1A),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  // Logo
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF10B981), Color(0xFF0D9488)],
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.pets,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Title
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'VetBlock',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                      Text(
                        'Anestesia Regional Veterinária',
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  // Info Button
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2A2A2A),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Icon(
                      Icons.info_outline,
                      color: Colors.grey[400],
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(color: Color(0xFF333333), height: 1),

            // Subtitle
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'REGIÕES DO CORPO',
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 2.0,
                  ),
                ),
              ),
            ),

            // Region List
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: regions.length,
                separatorBuilder: (_, __) => const Divider(
                  color: Color(0xFF2A2A2A),
                  height: 1,
                ),
                itemBuilder: (context, index) {
                  final region = regions[index];
                  final disabled = region['disabled'] as bool;
                  final route = region['route'] as String?;

                  return InkWell(
                    onTap: disabled
                        ? null
                        : () {
                            if (route != null) {
                              Navigator.pushNamed(context, route);
                            }
                          },
                    child: Opacity(
                      opacity: disabled ? 0.4 : 1.0,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        child: Row(
                          children: [
                            // Icon container
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: const Color(0xFF1E1E1E),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: Text(
                                  region['icon'] as String,
                                  style: const TextStyle(fontSize: 22),
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            // Label and description
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    region['label'] as String,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    region['description'] as String,
                                    style: TextStyle(
                                      color: Colors.grey[600],
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Chevron
                            Icon(
                              Icons.chevron_right,
                              color: Colors.grey[600],
                              size: 22,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Footer
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Text(
                'VetBlock v1.0 - Guia de Bolso para Bloqueios Regionais',
                style: TextStyle(
                  color: Colors.grey[800],
                  fontSize: 10,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
