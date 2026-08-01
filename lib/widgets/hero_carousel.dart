import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../theme/app_theme.dart';

class HeroCarousel extends StatefulWidget {
  final List<Map<String, String>> carouselData;
  final Function(int) onPageChanged;
  final VoidCallback? onPrimaryAction;

  const HeroCarousel({
    super.key,
    required this.carouselData,
    required this.onPageChanged,
    this.onPrimaryAction,
  });

  @override
  State<HeroCarousel> createState() => _HeroCarouselState();
}

class _HeroCarouselState extends State<HeroCarousel> {
  int _currentCarouselIndex = 0;
  final CarouselSliderController _carouselController = CarouselSliderController();
  double _scrollOffset = 0.0;
  bool _autoPlayEnabled = true;

  void _toggleAutoplay() {
    setState(() {
      _autoPlayEnabled = !_autoPlayEnabled;
    });
    if (_autoPlayEnabled) {
      _carouselController.startAutoPlay();
    } else {
      _carouselController.stopAutoPlay();
    }
  }

  void _pauseAutoplayOnInteraction() {
    if (!_autoPlayEnabled) return;
    setState(() {
      _autoPlayEnabled = false;
    });
    _carouselController.stopAutoPlay();
  }

  double _heroHeightFor(double width, double height) {
    final double rawHeight;
    if (width >= 1200) {
      rawHeight = height * 0.78;
    } else if (width >= 700) {
      rawHeight = height * 0.72;
    } else {
      rawHeight = width * 1.15;
    }
    return rawHeight.clamp(520.0, 840.0).toDouble();
  }

  double _titleSize(double width, double mobile, double tablet, double desktop) {
    if (width >= 1200) return desktop;
    if (width >= 700) return tablet;
    return mobile;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final media = MediaQuery.of(context);
        final width = constraints.maxWidth;
        final screenHeight = media.size.height;
        final textScale = media.textScaler.scale(1.0).clamp(1.0, 1.3);
        final heroHeight = _heroHeightFor(width, screenHeight);

        return NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification is ScrollUpdateNotification) {
              setState(() {
                _scrollOffset = notification.metrics.pixels.clamp(0.0, 260.0).toDouble();
              });
            }
            return false;
          },
          child: Stack(
            children: [
              CarouselSlider(
                carouselController: _carouselController,
                options: CarouselOptions(
                  height: heroHeight,
                  autoPlay: _autoPlayEnabled,
                  autoPlayInterval: const Duration(seconds: 10),
                  viewportFraction: 1.0,
                  enlargeCenterPage: false,
                  onScrolled: (_) {
                    // Keep current behavior smooth while allowing autoplay pause control.
                  },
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
                      final horizontalPadding = width >= 1200
                          ? 56.0
                          : width >= 700
                              ? 36.0
                              : 20.0;
                        final topPadding = width >= 700 ? 26.0 : 20.0;
                        final bottomPadding = width >= 700 ? 70.0 : 54.0;
                        final gapLarge = width >= 700 ? 24.0 : 18.0;
                        final gapMedium = width >= 700 ? 18.0 : 14.0;

                        return GestureDetector(
                          onTapDown: (_) => _pauseAutoplayOnInteraction(),
                          onHorizontalDragStart: (_) => _pauseAutoplayOnInteraction(),
                          child: Stack(
                            children: [
                              Positioned.fill(
                                // Keep extra bleed area to avoid visible gaps during parallax movement.
                                top: -(_scrollOffset * 0.16) - 24,
                                bottom: -(_scrollOffset * 0.08) - 24,
                                child: Transform.scale(
                                  scale: 1.06,
                                  alignment: Alignment.topCenter,
                                  child: Image.asset(
                                    data['image']!,
                                    fit: BoxFit.cover,
                                    alignment: Alignment.topCenter,
                                    excludeFromSemantics: true,
                                  ),
                                ),
                              ),
                              Container(
                                width: width,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.black.withAlpha(102),
                                      Colors.black.withAlpha(140),
                                      Colors.black.withAlpha(217),
                                    ],
                                    stops: const [0.0, 0.45, 1.0],
                                  ),
                              ),
                                child: Padding(
                                  padding: EdgeInsets.fromLTRB(
                                    horizontalPadding,
                                    topPadding,
                                    horizontalPadding,
                                    bottomPadding,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      _buildOfficialBadge(width),
                                      SizedBox(height: gapLarge),
                                      _buildTitle(data, width),
                                      SizedBox(height: gapMedium),
                                      _buildDescription(data['desc']!, width),
                                      SizedBox(height: gapLarge / textScale),
                                      _buildActionButtons(context, width),
                                    ],
                                  ),
                              ),
                            ),
                            ],
                          ),
                      );
                    },
                  );
                }).toList(),
              ),
                _buildIndicators(width),
                _buildAutoplayControl(width),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOfficialBadge(double width) {
    final badgeFontSize = width >= 700 ? 11.5 : 10.0;
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: width - 24),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(36),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.white.withAlpha(76)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.verified_user, color: AppTheme.accentGold, size: 16),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                'PLATEFORME OFFICIELLE | MEPT-RDC',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white.withAlpha(230),
                  fontSize: badgeFontSize,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle(Map<String, String> data, double width) {
    final size1 = _titleSize(width, 34, 46, 54);
    final size2 = _titleSize(width, 38, 52, 60);
    final size3 = _titleSize(width, 30, 40, 48);

    return Column(
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            data['t1']!.toUpperCase(),
            maxLines: 1,
            style: TextStyle(
              color: Colors.white,
              fontSize: size1,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.8,
              height: 1.0,
            ),
          ),
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            data['t2']!.toUpperCase(),
            maxLines: 1,
            style: TextStyle(
              color: AppTheme.accentGold,
              fontSize: size2,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.8,
              height: 1.0,
            ),
          ),
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            data['t3']!.toUpperCase(),
            maxLines: 1,
            style: TextStyle(
              color: Colors.white,
              fontSize: size3,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.8,
              height: 1.0,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDescription(String desc, double width) {
    final descriptionFont = width >= 700 ? 16.0 : 14.5;

    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: width >= 1200 ? 860 : 760),
      child: Container(
        padding: EdgeInsets.all(width >= 700 ? 22 : 18),
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(28),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withAlpha(43)),
        ),
        child: Text(
          desc,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white.withAlpha(232),
            fontSize: descriptionFont,
            height: 1.55,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, double width) {
    final double minWidth = width >= 700 ? 280 : 210;
    final double horizontalPadding = width >= 700 ? 30 : 20;

    final primaryButton = Semantics(
      button: true,
      label: 'Déposer une dénonciation',
      child: Tooltip(
        message: 'Démarrer le dépôt de dénonciation',
        child: ElevatedButton(
          onPressed: () {
            _pauseAutoplayOnInteraction();
            HapticFeedback.heavyImpact();
            widget.onPrimaryAction?.call();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.accentGold,
            foregroundColor: AppTheme.primaryBlue,
            minimumSize: Size(minWidth, 54),
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 10,
            shadowColor: AppTheme.accentGold.withAlpha(77),
          ).copyWith(
            overlayColor: WidgetStatePropertyAll(
              AppTheme.primaryBlue.withAlpha(20),
            ),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  'DÉPOSER UNE DÉNONCIATION',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                    letterSpacing: 0.5,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: 12),
              Icon(Icons.arrow_forward, size: 20),
            ],
          ),
        ),
      ),
    );

    return primaryButton;
  }

  Widget _buildIndicators(double width) {
    return Positioned(
      bottom: width >= 700 ? 32 : 24,
      left: 0,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: widget.carouselData.asMap().entries.map((entry) {
          return Semantics(
            button: true,
            label: 'Aller à la diapositive ${entry.key + 1}',
            child: GestureDetector(
              onTap: () {
                _pauseAutoplayOnInteraction();
                HapticFeedback.selectionClick();
                _carouselController.animateToPage(entry.key);
              },
              behavior: HitTestBehavior.opaque,
              child: SizedBox(
                width: 44,
                height: 44,
                child: Center(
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
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildAutoplayControl(double width) {
    return Positioned(
      top: width >= 700 ? 24 : 18,
      right: width >= 700 ? 24 : 16,
      child: Semantics(
        button: true,
        label: _autoPlayEnabled
            ? 'Mettre le défilement automatique en pause'
            : 'Reprendre le défilement automatique',
        child: Tooltip(
          message: _autoPlayEnabled ? 'Pause du carrousel' : 'Relancer le carrousel',
          child: Material(
            color: Colors.black.withAlpha(82),
            borderRadius: BorderRadius.circular(28),
            child: InkWell(
              onTap: () {
                HapticFeedback.selectionClick();
                _toggleAutoplay();
              },
              borderRadius: BorderRadius.circular(28),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _autoPlayEnabled ? Icons.pause_circle_filled : Icons.play_circle_fill,
                      color: Colors.white,
                      size: 18,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _autoPlayEnabled ? 'Pause' : 'Lecture',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
