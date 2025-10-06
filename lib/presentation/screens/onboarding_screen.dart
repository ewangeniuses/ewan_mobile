import 'package:ewan_mobile_app/presentation/widgets/ballsWidget.dart';
import 'package:ewan_mobile_app/presentation/widgets/onBoardingPageWidget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'login_screen.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final storage = const FlutterSecureStorage();
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> _pages = [
    {
      "image": "assets/images/6.png",
      "title": "العبقرية هنا",
      "description": "قصة نجاح تبدأ برؤية و تتحقق على ارض الواقع. نرتقي بالعلم ونصنع انسان عبقري",
      "buttonText": "ثم مــاذا؟",
    },
    {
      "image": "assets/images/7.png",
      "title": "إيوان ترحب بكم",
      "description": "رسالتنا هي ان نبني جيل متعلم قادر على مواجهة تحديات المستقبل",
      "buttonText": "التالي...",
    },
    {
      "image": "assets/images/8.png",
      "title": "ابدأ رحلتك التعليميه",
      "description": "انضم الى مجتمعنا التعليمي وابدأ رحلتك نحو مستقبل مشرق",
      "buttonText": "لنبدأ",
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page?.round() ?? 0;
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
      body: SafeArea(
        child: Stack(
          children: [

            BallsWidget(
              size: 40,
              color: Color(0xFF5170ff),
              alignment: Alignment(1.1, -0.8),
              opacity: 0.9,
            ),

            BallsWidget(
              size: 100,
              color: Color(0xFF5170ff),
              alignment: Alignment(-1.3, 1),
              opacity: 0.9,
            ),

            Container(
              alignment: const Alignment(0, -0.9),
              child: Image.asset(
                "assets/images/1.png",
                fit: BoxFit.cover,
                height: MediaQuery.of(context).size.height * 0.1,
                width: MediaQuery.of(context).size.width * 0.3,
              ),
            ),
            PageView(
              controller: _pageController,
              children: _pages
                  .map((page) => OnBoardingPageWidget(
                        image: page["image"],
                        title: page["title"],
                        description: page["description"],
                        showButton: false,
                        buttonText: page["buttonText"],
                      ))
                  .toList(),
            ),
            Container(
              alignment: const Alignment(0, 0.8),
              child: SmoothPageIndicator(
                controller: _pageController,
                count: _pages.length,
                effect: const WormEffect(
                  dotHeight: 20,
                  dotWidth: 20,
                  activeDotColor: Color(0xFF5170ff),
                  spacing: 7,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              onPressed: () async {
                await storage.write(key: 'onboarding_done', value: 'true');
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) =>  LoginScreen()),
                );
              },
              child: const Text(
                "Skip",
                style: TextStyle(fontSize: 18, color: Colors.black54),
              ),
            ),
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor:
                    MaterialStateProperty.all(const Color(0xFF5170ff)),
                shape: MaterialStateProperty.all(RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40))),
                minimumSize: MaterialStateProperty.all(const Size(100, 50)),
              ),
              onPressed: () {
                if (_currentPage == _pages.length - 1) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) =>  LoginScreen()),
                  );
                } else {
                  _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeIn);
                }
              },
              child: Text(
                _pages[_currentPage]["buttonText"], // 🔹 Dynamic button text
                style: const TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
