import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late PageController _pageController;
  int _currentPage = 1000;
  double _currentPageValue = 1000.0;

  final List<Map<String, dynamic>> pages = [
    {
      'type': 'side', // Widget bên trái
      'icon': Icons.menu_book,
      'title1': '📖 Cách chơi đơn giản',
      'title2': '',
      'items': [
        {'icon': Icons.meeting_room, 'label': 'Vào phòng\nTạo hoặc tham gia'},
        {'icon': Icons.brush, 'label': 'Vẽ & Đoán\nLuân phiên trò tài'},
        {'icon': Icons.emoji_events, 'label': 'Chiến thắng\nGhi điểm cao nhất'},
      ],
    },
    {
      'type': 'main', // Widget chính
      'title': 'Drawify',
      'description':
          'Vẽ, đoán và cười thả ga!\nKết nối bạn bè qua những nét vẽ nguệch ngoạc ngay hôm nay.',
      'icon': Icons.palette,
    },
    {
      'type': 'side',
      'icon': Icons.bolt,
      'title1': '⚡ Tại sao nên chơi?',
      'title2': '',
      'items': [
        {'icon': Icons.brush, 'label': 'Vẽ sáng tạo\nThỏa sức hội họa'},
        {'icon': Icons.chat_bubble, 'label': 'Đoán từ nhanh\nThử thách tốc độ'},
        {'icon': Icons.emoji_events, 'label': 'Leo Rank\nTranh tài cao thấp'},
      ],
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      viewportFraction: 0.85,
      initialPage: _currentPage,
    );
    _pageController.addListener(() {
      setState(() {
        _currentPageValue = _pageController.page ?? 1000.0;
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              return _buildPageItem(index);
            },
          ),
          Positioned(
            left: 20,
            top: MediaQuery.of(context).size.height * 0.5,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: IconButton(
                onPressed: () {
                  _pageController.previousPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                icon: const Icon(Icons.arrow_back_ios_new, size: 18),
                color: Colors.blue,
              ),
            ),
          ),
          Positioned(
            right: 20,
            top: MediaQuery.of(context).size.height * 0.5,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: IconButton(
                onPressed: () {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                icon: const Icon(Icons.arrow_forward_ios, size: 18),
                color: Colors.blue,
              ),
            ),
          ),
          Positioned(
            bottom: 80,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (index) {
                int currentIndex = _currentPage % 3;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: currentIndex == index ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: currentIndex == index
                        ? Colors.blue
                        : Colors.blue.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(4),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageItem(int index) {
    int pageIndex = index % 3;

    // Tính toán scale và opacity dựa trên vị trí
    double scale = 1.0;
    double opacity = 1.0;

    if (_currentPageValue >= index - 1 && _currentPageValue <= index + 1) {
      double diff = (_currentPageValue - index).abs();
      scale = 1.0 - (diff * 0.15); // Scale từ 1.0 xuống 0.85
      opacity = 1.0 - (diff * 0.5); // Opacity từ 1.0 xuống 0.5
    } else {
      // Card xa hơn sẽ nhỏ hơn và mờ hơn
      scale = 0.85;
      opacity = 0.5;
    }

    return Transform.scale(
      scale: scale,
      child: Opacity(
        opacity: opacity,
        child: pages[pageIndex]['type'] == 'main'
            ? _buildOnboardingPage(
                title: pages[pageIndex]['title'] as String,
                description: pages[pageIndex]['description'] as String,
                icon: pages[pageIndex]['icon'] as IconData,
              )
            : _buildOnboardingPageSide(
                title1: pages[pageIndex]['title1'] as String,
                title2: pages[pageIndex]['title2'] as String,
                items: pages[pageIndex]['items'] as List<Map<String, dynamic>>,
              ),
      ),
    );
  }

  Widget _buildOnboardingPage({
    required String title,
    required String description,
    required IconData icon,
  }) {
    return Center(
      child: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(32),
          constraints: const BoxConstraints(maxWidth: 400),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.blue.shade100,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 56, color: Colors.blue),
              ),
              const SizedBox(height: 24),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                description,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey.shade700,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 32),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 12,
                runSpacing: 12,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      context.push('/login');
                    },
                    icon: const Icon(Icons.play_arrow, size: 20),
                    label: const Text('Chơi Ngay'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.groups, size: 20),
                    label: const Text('Xem Phòng'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      foregroundColor: Colors.black87,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOnboardingPageSide({
    required String title1,
    required String title2,
    required List<Map<String, dynamic>> items,
  }) {
    return Center(
      child: SingleChildScrollView(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(24),
          constraints: const BoxConstraints(maxWidth: 420),
          decoration: BoxDecoration(
            color: const Color(0xFFEFF6FF),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title1,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              if (title2.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  title2,
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  textAlign: TextAlign.center,
                ),
              ],
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: items.map((item) {
                  return Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: Colors.blue.shade50,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              item['icon'] as IconData,
                              color: Colors.blue,
                              size: 28,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            item['label'] as String,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
