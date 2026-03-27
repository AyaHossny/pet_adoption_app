import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'slide_model.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _activePage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The background color around the animal
      backgroundColor: Colors.grey[400],
      body: Column(
        children: [
          // Upper Section: Animal Image
          SafeArea(
            bottom: false,
            child: Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.only(top: 0),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  child: Image.asset(
                    travelSlides[_activePage].image,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),

          // Lower Section: Content Container
          Expanded(
            flex: 3,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(50)),
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 60),

                      // PageView for Titles and Descriptions
                      Expanded(
                        child: PageView.builder(
                          controller: _pageController,
                          itemCount: travelSlides.length,
                          onPageChanged: (index) => setState(() => _activePage = index),
                          itemBuilder: (context, index) {
                            return SingleChildScrollView(
                              child: Column(
                                children: [
                                  // Title with Shadow added as requested
                                  Text(
                                    travelSlides[index].title,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 26,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF5D4037),
                                      shadows: [
                                        Shadow(
                                          color: Colors.black26,
                                          offset: Offset(1.5, 1.5),
                                          blurRadius: 3.0,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 15),
                                  // Description without Shadow
                                  Text(
                                    travelSlides[index].description,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey,
                                      height: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),

                      // Dots indicator
                      SmoothPageIndicator(
                        controller: _pageController,
                        count: travelSlides.length,
                        effect: const ExpandingDotsEffect(
                          activeDotColor: Color(0xFF5D4037),
                          dotHeight: 8,
                          dotWidth: 8,
                          spacing: 10,
                        ),
                      ),

                      const SizedBox(height: 30),

                      // Get Started Button
                      SafeArea(
                        top: false,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF5D4037),
                            minimumSize: const Size(double.infinity, 60),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: const Text(
                            "Get Started",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),

                // Floating Icon with Shadow
                Positioned(
                  top: -45,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                      child: const CircleAvatar(
                        radius: 35,
                        backgroundColor: Color(0xFF5D4037),
                        child: Icon(
                          Icons.pets,
                          color: Colors.white,
                          size: 35,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}