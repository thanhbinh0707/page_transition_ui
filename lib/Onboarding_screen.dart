import 'package:concentric_transition/page_view.dart';
import 'package:flutter/material.dart';

@immutable
class OnboardPage {
  final String img, title, note;
  final Color bg;
  const OnboardPage(this.img, this.title, this.note, this.bg);
}

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final pages = [
    const OnboardPage(
      'assets/logo001.png',
      'Chào mừng 👋',
      'Vuốt sang phải để khám phá ứng dụng.',
      Colors.white,
    ),
    const OnboardPage(
      'assets/logo002.png',
      'Nhanh & Mượt',
      'Tối ưu hiệu năng, UI hiện đại.',
      Colors.greenAccent,
    ),
    const OnboardPage(
      'assets/logo003.png',
      'Sẵn sàng bắt đầu',
      'Đăng nhập để đồng bộ dữ liệu và trải nghiệm đầy đủ.',
      Colors.teal,
    ),
  ];

  final idx = ValueNotifier(0);

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final imgSize = w * 0.68;

    return Scaffold(
      // Không dùng SafeArea → nền tràn lên tai thỏ
      extendBody: true,
      body: Stack(
        children: [
          ConcentricPageView(
            radius: 32,
            verticalPosition: 0.85,
            colors: pages.map((p) => p.bg).toList(),
            itemCount: pages.length,
            itemBuilder: (i) {
              final p = pages[i];
              return Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: imgSize,
                        height: imgSize,
                        child: Image.asset(
                          p.img,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => const Icon(
                            Icons.image_not_supported_outlined,
                            size: 72,
                            color: Colors.redAccent,
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      Text(
                        p.title,
                        textAlign: TextAlign.center,
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        p.note,
                        textAlign: TextAlign.center,
                        style: Theme.of(context)
                            .textTheme
                            .bodyLarge
                            ?.copyWith(height: 1.35),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 30),
          // Indicator + nút
          Positioned(
            left: 26,
            right: 26,
            bottom: 50,
            child: ValueListenableBuilder<int>(
              valueListenable: idx,
              builder: (_, i, __) {
                final last = i == pages.length - 1;
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: List.generate(pages.length, (j) {
                        final active = j == i;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          height: 10,
                          width: active ? 22 : 10,
                          decoration: BoxDecoration(
                            color: active ? Colors.black87 : Colors.black26,
                            borderRadius: BorderRadius.circular(999),
                          ),
                        );
                      }),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        // Navigator.pushReplacementNamed(context, '/login');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content: Text(last
                                  ? 'Đi tới màn hình chính…'
                                  : 'Vuốt để tiếp tục →')),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        shape: const StadiumBorder(),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 12),
                        backgroundColor: Colors.black87,
                        foregroundColor: Colors.white,
                        elevation: 0,
                      ),
                      child: Text(last ? 'Bắt đầu' : 'Skip'),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
