import 'package:flutter/material.dart';

class ThoraxPage extends StatelessWidget {
  const ThoraxPage({super.key});

  @override
  Widget build(BuildContext context) {
    final blocks = [
      {
        'id': 'plexo-braquial',
        'label': 'Plexo Braquial',
        'description': 'Bloqueio do plexo braquial guiado por ultrassom',
        'available': true,
        'route': '/torax/plexo-braquial',
      },
      {
        'id': 'serratus',
        'label': 'Bloqueio do Plano do Serratil',
        'description': 'Serratus plane block',
        'available': false,
        'route': null,
      },
      {
        'id': 'intercostal',
        'label': 'Bloqueio Intercostal',
        'description': 'Bloqueio dos nervos intercostais',
        'available': false,
        'route': null,
      },
      {
        'id': 'paravertebral',
        'label': 'Bloqueio Paravertebral Torácico',
        'description': 'Bloqueio paravertebral da região torácica',
        'available': false,
        'route': null,
      },
      {
        'id': 'erector',
        'label': 'Bloqueio do Plano do Eretor da Espinha',
        'description': 'Erector spinae plane block (ESP)',
        'available': false,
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
                  // Back button
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: const Color(0xFF2A2A2A),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.home_outlined,
                        color: Color(0xFFD1D5DB),
                        size: 20,
                      ),
                    ),
                  ),
                  // Centered title
                  const Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('🫁', style: TextStyle(fontSize: 22)),
                        SizedBox(width: 8),
                        Text(
                          'Tórax',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Spacer to keep title centered
                  const SizedBox(width: 36),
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
                  'BLOQUEIOS DISPONÍVEIS',
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 2.0,
                  ),
                ),
              ),
            ),

            // Block List
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: blocks.length,
                separatorBuilder: (_, __) => const Divider(
                  color: Color(0xFF2A2A2A),
                  height: 1,
                ),
                itemBuilder: (context, index) {
                  final block = blocks[index];
                  final available = block['available'] as bool;
                  final route = block['route'] as String?;

                  return InkWell(
                    onTap: available
                        ? () {
                            if (route != null) {
                              Navigator.pushNamed(context, route);
                            }
                          }
                        : null,
                    child: Opacity(
                      opacity: available ? 1.0 : 0.4,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    block['label'] as String,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    block['description'] as String,
                                    style: TextStyle(
                                      color: Colors.grey[600],
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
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
          ],
        ),
      ),
    );
  }
}
