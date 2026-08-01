import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../theme/app_theme.dart';

class HeroCarousel extends StatefulWidget {
  final List<Map<String, String>> carouselData;
  final Function(int) onPageChanged;

  const HeroCarousel({
    super.key,
    required this.carouselData,
    required this.onPageChanged,
  });

  @override
  State<HeroCarousel> createState() => _HeroCarouselState();
}

class _HeroCarouselState extends State<HeroCarousel> {
  int _currentCarouselIndex = 0;
  final CarouselSliderController _carouselController = CarouselSliderController();
  double _scrollOffset = 0.0;

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification is ScrollUpdateNotification) {
          setState(() {
            _scrollOffset = notification.metrics.pixels;
          });
        }
        return false;
      },
      child: Stack(
        children: [
          CarouselSlider(
            carouselController: _carouselController,
            options: CarouselOptions(
              height: 650.0,
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 10),
              viewportFraction: 1.0,
              enlargeCenterPage: false,
              onPageChanged: (index, reason) {
                setState(() {
                  _currentCarouselIndex = index;
                });
                widget.onPageChanged(index);
              },
            ),
            items: widget.carouselData.map((data) {
              return Builder(
                builder: (BuildContext context) {
                  return Stack(
                    children: [
                      // Parallax Image Layer
                      Positioned.fill(
                        top: -_scrollOffset * 0.5,
                        bottom: _scrollOffset * 0.5,
                        child: Image.asset(
                          data['image']!,
                          fit: BoxFit.cover,
                        ),
                      ),
                      // Overlay Content Layer
                      Container(
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withAlpha(51),
                              Colors.black.withAlpha(204),
                            ],
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildOfficialBadge(),
                              const SizedBox(height: 40),
                              _buildTitle(data),
                              const SizedBox(height: 24),
                              _buildDescription(data['desc']!),
                              const SizedBox(height: 40),
                              _buildActionButton(),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              );
            }).toList(),
          ),
          _buildIndicators(),
        ],
      ),
    );
  }

  Widget _buildOfficialBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(25),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withAlpha(51)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.verified_user, color: AppTheme.accentGold, size: 16),
          const SizedBox(width: 8),
          Text(
            'PLATEFORME OFFICIELLE | MEPT-RDC',
            style: TextStyle(
              color: Colors.white.withAlpha(230),
              fontSize: 10,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitle(Map<String, String> data) {
    return Column(
      children: [
        Text(
          data['t1']!.toUpperCase(),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 48,
            fontWeight: FontWeight.w900,
            letterSpacing: -1,
            height: 1.0,
          ),
        ),
        Text(
          data['t2']!.toUpperCase(),
          style: const TextStyle(
            color: AppTheme.accentGold,
            fontSize: 54,
            fontWeight: FontWeight.w900,
            letterSpacing: -1,
            height: 1.0,
          ),
        ),
        Text(
          data['t3']!.toUpperCase(),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 42,
            fontWeight: FontWeight.w900,
            letterSpacing: -1,
            height: 1.0,
          ),
        ),
      ],
    );
  }

  Widget _buildDescription(String desc) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(25),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withAlpha(25)),
      ),
      child: Text(
        desc,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.white.withAlpha(204),
          fontSize: 15,
          height: 1.5,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  Widget _buildActionButton() {
    return ElevatedButton(
      onPressed: () {
        HapticFeedback.heavyImpact();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: AppTheme.accentGold,
        foregroundColor: AppTheme.primaryBlue,
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        elevation: 10,
        shadowColor: AppTheme.accentGold.withAlpha(77),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'DÉPOSER UNE DÉNONCIATION',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 14,
              letterSpacing: 0.5,
            ),
          ),
          SizedBox(width: 12),
          Icon(Icons.arrow_forward, size: 20),
        ],
      ),
    );
  }

  Widget _buildIndicators() {
    return Positioned(
      bottom: 40,
      left: 0,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: widget.carouselData.asMap().entries.map((entry) {
          return GestureDetector(
            onTap: () {
              HapticFeedback.selectionClick();
              _carouselController.animateToPage(entry.key);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: _currentCarouselIndex == entry.key ? 30.0 : 8.0,
              height: 8.0,
              margin: const EdgeInsets.symmetric(horizontal: 4.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: Colors.white.withAlpha(
                  _currentCarouselIndex == entry.key ? 230 : 102,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
