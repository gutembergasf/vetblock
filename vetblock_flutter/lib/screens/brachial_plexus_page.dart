import 'package:flutter/material.dart';

enum TabId { video, sono1, sono2, anatomy }

class BrachialPlexusPage extends StatefulWidget {
  const BrachialPlexusPage({super.key});

  @override
  State<BrachialPlexusPage> createState() => _BrachialPlexusPageState();
}

class _BrachialPlexusPageState extends State<BrachialPlexusPage> {
  TabId _activeTab = TabId.video;
  bool _showLabels = true;

  // Image URLs from the original design
  static const String _procedureImage =
      'https://images.unsplash.com/photo-1602897837037-40503e19a24f?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=1080&q=80';
  static const String _sonoImage1 =
      'https://images.unsplash.com/photo-1691935152546-3a9e05f4010b?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=1080&q=80';
  static const String _anatomyImage =
      'https://images.unsplash.com/photo-1725399078960-7bb17a7d1653?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&w=1080&q=80';

  final List<Map<String, dynamic>> _sonoLegend1 = [
    {'color': const Color(0xFFFACC15), 'label': 'Plexo braquial'},
    {'color': const Color(0xFFEF4444), 'label': 'Artéria axilar'},
    {'color': const Color(0xFF3B82F6), 'label': 'Veia axilar'},
    {'color': const Color(0xFF22C55E), 'label': 'Músculo escaleno'},
  ];

  final List<Map<String, dynamic>> _sonoLegend2 = [
    {'color': const Color(0xFFFACC15), 'label': 'Raízes nervosas C6-C8, T1'},
    {'color': const Color(0xFFEF4444), 'label': 'Artéria axilar'},
    {'color': const Color(0xFFA855F7), 'label': 'Primeira costela'},
    {'color': const Color(0xFF22C55E), 'label': 'Músculo escaleno'},
  ];

  final List<Map<String, dynamic>> _anatomyLegend = [
    {'key': 'PB', 'label': 'Plexo braquial'},
    {'key': 'AA', 'label': 'Artéria axilar'},
    {'key': 'VA', 'label': 'Veia axilar'},
    {'key': 'ME', 'label': 'Músculo escaleno'},
    {'key': 'PC', 'label': 'Primeira costela'},
    {'key': 'E', 'label': 'Escápula'},
  ];

  String get _activeTabLabel {
    switch (_activeTab) {
      case TabId.video:
        return 'Vídeo';
      case TabId.sono1:
        return 'Sonoanatomia 1';
      case TabId.sono2:
        return 'Sonoanatomia 2';
      case TabId.anatomy:
        return 'Anatomia';
    }
  }

  Widget _buildVideoContent() {
    return Expanded(
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background image
          Image.network(
            _procedureImage,
            fit: BoxFit.cover,
            color: Colors.black.withValues(alpha:0.2),
            colorBlendMode: BlendMode.darken,
            errorBuilder: (_, __, ___) => Container(color: Colors.black),
          ),
          // Play button overlay
          Center(
            child: Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha:0.2),
                borderRadius: BorderRadius.circular(32),
                border: Border.all(
                  color: Colors.white.withValues(alpha:0.3),
                  width: 1.5,
                ),
              ),
              child: const Icon(Icons.play_arrow, color: Colors.white, size: 36),
            ),
          ),
          // Bottom info
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Color(0xCC000000)],
                ),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Vídeo: Técnica do bloqueio do plexo braquial em cães',
                    style: TextStyle(color: Colors.white, fontSize: 13),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Abordagem axilar guiada por ultrassom',
                    style: TextStyle(color: Colors.grey[400], fontSize: 11),
                  ),
                  const SizedBox(height: 10),
                  // Progress bar
                  Row(
                    children: [
                      Text('0:00',
                          style: TextStyle(
                              color: Colors.grey[400], fontSize: 10)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Container(
                          height: 4,
                          decoration: BoxDecoration(
                            color: const Color(0xFF333333),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text('2:35',
                          style: TextStyle(
                              color: Colors.grey[400], fontSize: 10)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSonoContent({
    required String imageUrl,
    required String leftLabel,
    required String rightLabel,
    required List<Map<String, dynamic>> legend,
    required String legendTitle,
    bool useColorFilter = false,
  }) {
    return Expanded(
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background image
          ColorFiltered(
            colorFilter: useColorFilter
                ? const ColorFilter.matrix([
                    0.85, 0, 0, 0, 10,
                    0, 0.85, 0, 0, 5,
                    0, 0, 0.95, 0, 0,
                    0, 0, 0, 1, 0,
                  ])
                : const ColorFilter.mode(
                    Colors.transparent, BlendMode.multiply),
            child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(color: Colors.black),
            ),
          ),
          // Med/Lat or Cranial/Caudal labels
          Positioned(
            top: 12,
            left: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha:0.5),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                leftLabel,
                style: const TextStyle(color: Colors.white, fontSize: 13),
              ),
            ),
          ),
          Positioned(
            top: 12,
            right: 150,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha:0.5),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                rightLabel,
                style: const TextStyle(color: Colors.white, fontSize: 13),
              ),
            ),
          ),
          // Legend panel
          Positioned(
            top: 40,
            right: 0,
            child: Container(
              width: 140,
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A1A).withValues(alpha:0.9),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(8),
                  bottomLeft: Radius.circular(8),
                ),
              ),
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  GestureDetector(
                    onTap: () => setState(() => _showLabels = !_showLabels),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF333333),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        _showLabels ? 'Mostrar Tudo' : 'Ocultar',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                  if (_showLabels) ...[
                    const SizedBox(height: 8),
                    Text(
                      legendTitle,
                      style: TextStyle(
                        color: Colors.grey[300],
                        fontSize: 11,
                      ),
                    ),
                    Divider(color: Colors.grey[600], height: 8),
                    ...legend.map((item) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 12,
                                height: 12,
                                margin: const EdgeInsets.only(top: 2),
                                decoration: BoxDecoration(
                                  color: item['color'] as Color,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  item['label'] as String,
                                  style: TextStyle(
                                    color: Colors.grey[200],
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnatomyContent() {
    return Expanded(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            _anatomyImage,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(color: Colors.black),
          ),
          // Labels
          Positioned(
            top: 12,
            left: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha:0.5),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text('Med.',
                  style: TextStyle(color: Colors.white, fontSize: 13)),
            ),
          ),
          Positioned(
            top: 12,
            right: 150,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha:0.5),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text('Lat.',
                  style: TextStyle(color: Colors.white, fontSize: 13)),
            ),
          ),
          // Anatomy legend panel
          Positioned(
            top: 40,
            right: 0,
            child: Container(
              width: 140,
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A1A).withValues(alpha:0.9),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(8),
                  bottomLeft: Radius.circular(8),
                ),
              ),
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  GestureDetector(
                    onTap: () => setState(() => _showLabels = !_showLabels),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF333333),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        _showLabels ? 'Mostrar Labels' : 'Ocultar Labels',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                  if (_showLabels)
                    ..._anatomyLegend.map((item) => Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${item['key']} :',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  item['label'] as String,
                                  style: TextStyle(
                                    color: Colors.grey[300],
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSideTab(TabId tabId, IconData icon, String tooltip) {
    final isActive = _activeTab == tabId;
    return GestureDetector(
      onTap: () => setState(() {
        _activeTab = tabId;
        _showLabels = true;
      }),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 44,
        height: 44,
        margin: const EdgeInsets.only(bottom: 4),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF333333) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: isActive
              ? Border.all(
                  color: const Color(0xFF10B981).withValues(alpha:0.3),
                  width: 1,
                )
              : null,
        ),
        child: Icon(
          icon,
          color: isActive ? Colors.white : Colors.grey[600],
          size: 22,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              color: const Color(0xFF1A1A1A),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: const Color(0xFF2A2A2A),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.list,
                        color: Color(0xFFD1D5DB),
                        size: 18,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'Plexo Braquial - $_activeTabLabel',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2A2A2A),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      Icons.star_border,
                      color: Colors.grey[400],
                      size: 18,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(color: Color(0xFF333333), height: 1),

            // Main content with side nav
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Side navigation
                  Container(
                    width: 56,
                    color: const Color(0xFF1A1A1A),
                    child: Column(
                      children: [
                        const SizedBox(height: 8),
                        _buildSideTab(TabId.video, Icons.videocam_outlined, 'Vídeo'),
                        _buildSideTab(TabId.sono1, Icons.monitor_heart_outlined, 'Sonoanatomia 1'),
                        _buildSideTab(TabId.sono2, Icons.crop_free_outlined, 'Sonoanatomia 2'),
                        _buildSideTab(TabId.anatomy, Icons.accessibility_new_outlined, 'Anatomia'),
                      ],
                    ),
                  ),
                  // Vertical divider
                  Container(width: 1, color: const Color(0xFF2A2A2A)),
                  // Content area
                  Expanded(
                    child: Column(
                      children: [
                        if (_activeTab == TabId.video) _buildVideoContent(),
                        if (_activeTab == TabId.sono1)
                          _buildSonoContent(
                            imageUrl: _sonoImage1,
                            leftLabel: 'Med.',
                            rightLabel: 'Lat.',
                            legend: _sonoLegend1,
                            legendTitle: 'Block view',
                          ),
                        if (_activeTab == TabId.sono2)
                          _buildSonoContent(
                            imageUrl: _sonoImage1,
                            leftLabel: 'Cranial',
                            rightLabel: 'Caudal',
                            legend: _sonoLegend2,
                            legendTitle: 'Needle path',
                            useColorFilter: true,
                          ),
                        if (_activeTab == TabId.anatomy) _buildAnatomyContent(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
