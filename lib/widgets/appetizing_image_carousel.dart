// lib/widgets/appetizing_image_carousel.dart
import 'dart:async';

import 'package:flutter/material.dart';

class AppetizingImageCarousel extends StatefulWidget {
  const AppetizingImageCarousel({Key? key}) : super(key: key);

  @override
  State<AppetizingImageCarousel> createState() => _AppetizingImageCarouselState();
}

class _AppetizingImageCarouselState extends State<AppetizingImageCarousel> {
  late PageController _pageController;
  Timer? _timer;
  int _currentPage = 0;
  final List<String> _imagePaths = [
    "assets/images/carousel/appetizing_dish_1.jpg",
    "assets/images/carousel/appetizing_dish_2.jpg",
    "assets/images/carousel/appetizing_dish_3.jpg",
    "assets/images/carousel/appetizing_dish_4.jpg",
    "assets/images/carousel/appetizing_dish_5.jpg",
  ];

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (!mounted || timer != _timer) return;

      int nextPage = (_currentPage + 1) % _imagePaths.length;
      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOutCubic, 
      );
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentPage);
    _startTimer();

    _pageController.addListener(() {
      int page = _pageController.page?.round() ?? 0;
      if (page != _currentPage) {
        setState(() {
          _currentPage = page;
        });
        _stopTimer();
      }
    });
  }

  @override
  void dispose() {
    _stopTimer();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onPanDown: (_) {
             _stopTimer();
          },
          onTapDown: (_) {
             _stopTimer();
          },
          onPanEnd: (_) {
             if (mounted) {
                 _startTimer();
             }
          },
          onTapUp: (_) {
             if (mounted) {
                 _startTimer();
             }
          },
          onPanCancel: () {
             if (mounted) {
                 _startTimer();
             }
          },
          child: Container(
            height: 200,
            child: PageView.builder(
              controller: _pageController,
              itemCount: _imagePaths.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      _imagePaths[index],
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[300],
                          child: const Center(
                            child: Icon(Icons.broken_image, color: Colors.grey),
                          ),
                        );
                      },
                      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {

                          if (wasSynchronouslyLoaded) {
                            return child;
                          }

                          return frame == null
                              ? Container(
                                  color: Colors.grey[200], 
                                  child: const Center(child: CircularProgressIndicator()),
                                )
                              : child; 
                        },
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: _imagePaths.asMap().entries.map((entry) {
            int index = entry.key;
            return Container(
              width: 8.0,
              height: 8.0,
              margin: const EdgeInsets.symmetric(horizontal: 4.0),
              decoration: BoxDecoration(
                color: _currentPage == index ? Colors.blue : Colors.grey,
                shape: BoxShape.circle,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}