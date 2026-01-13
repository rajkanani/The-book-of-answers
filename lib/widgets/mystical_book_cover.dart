import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_localizations.dart';

/// A mystical, ancient-style book cover widget with leather texture,
/// ornate golden engravings, celestial symbols, and responsive design
class MysticalBookCover extends StatefulWidget {
  final bool isOpen;
  final VoidCallback? onTap;
  final String? customMessage;

  const MysticalBookCover({
    super.key,
    this.isOpen = false,
    this.onTap,
    this.customMessage,
  });

  @override
  State<MysticalBookCover> createState() => _MysticalBookCoverState();
}

class _MysticalBookCoverState extends State<MysticalBookCover>
    with TickerProviderStateMixin {
  late AnimationController _glowController;
  late AnimationController _shimmerController;
  late AnimationController _openController;
  late Animation<double> _glowAnimation;
  late Animation<double> _shimmerAnimation;
  late Animation<double> _openAnimation;

  @override
  void initState() {
    super.initState();

    // Glow animation - subtle pulsing effect
    _glowController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _glowAnimation = Tween<double>(
      begin: 0.3,
      end: 0.6,
    ).animate(CurvedAnimation(
      parent: _glowController,
      curve: Curves.easeInOut,
    ));

    // Shimmer animation - cosmic particle effect
    _shimmerController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat();

    _shimmerAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _shimmerController,
      curve: Curves.linear,
    ));

    // Page opening animation
    _openController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _openAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _openController,
      curve: Curves.easeInOut,
    ));

    if (widget.isOpen) {
      _openController.forward();
    }
  }

  @override
  void didUpdateWidget(MysticalBookCover oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isOpen != oldWidget.isOpen) {
      if (widget.isOpen) {
        _openController.forward();
      } else {
        _openController.reverse();
      }
    }
  }

  @override
  void dispose() {
    _glowController.dispose();
    _shimmerController.dispose();
    _openController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    const defaultMessage = 'Close your eyes\nand ask the Cosmos\nor Divine Entity\nto answer\nyour question\nthrough this app.';
    final message = widget.customMessage ?? 
        (localizations?.bookCoverMessage ?? defaultMessage);
    
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return LayoutBuilder(
      builder: (context, constraints) {
        // Use full screen dimensions
        final maxWidth = constraints.maxWidth;
        final maxHeight = constraints.maxHeight;
        
        // Full screen book cover
        final bookWidth = maxWidth;
        final bookHeight = maxHeight;

        return AnimatedBuilder(
          animation: Listenable.merge([
            _openAnimation,
            _glowAnimation,
            _shimmerAnimation,
          ]),
          builder: (context, child) {
            return Transform.scale(
              scale: 1.0 + (_openAnimation.value * 0.05),
              child: GestureDetector(
                onTap: widget.onTap,
                child: Container(
                  width: bookWidth,
                  height: bookHeight,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.5),
                        blurRadius: 25,
                        offset: const Offset(0, 12),
                        spreadRadius: 3,
                      ),
                      BoxShadow(
                        color: const Color(0xFFD4AF37).withValues(alpha:
                          _glowAnimation.value * (isDark ? 0.4 : 0.15),
                        ),
                        blurRadius: 35,
                        spreadRadius: 8,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Stack(
                      children: [
                        // Cosmic background layer
                        _CosmicBackground(
                          isDark: isDark,
                          width: bookWidth,
                          height: bookHeight,
                          shimmerProgress: _shimmerAnimation.value,
                          glowProgress: _glowAnimation.value,
                        ),
                        
                        // Base leather/parchment texture (semi-transparent over cosmic)
                        _LeatherTexture(
                          isDark: isDark,
                          width: bookWidth,
                          height: bookHeight,
                        ),
                        
                        // Ornate outer border with patterns
                        _OrnateOuterBorder(
                          width: bookWidth,
                          height: bookHeight,
                        ),
                        
                        // Corner embellishments with gems
                        _CornerEmbellishments(
                          width: bookWidth,
                          height: bookHeight,
                        ),
                        
                        // Spine clasps and lock
                        _SpineElements(
                          width: bookWidth,
                          height: bookHeight,
                        ),
                        
                        // Central ornate golden frame
                        _OrnateCentralFrame(
                          width: bookWidth,
                          height: bookHeight,
                        ),
                        
                        // Enhanced celestial symbols with cosmic effects
                        _OrnateCelestialSymbols(
                          width: bookWidth,
                          height: bookHeight,
                          shimmerProgress: _shimmerAnimation.value,
                        ),
                        
                        // Cosmic energy particles overlay
                        _CosmicParticles(
                          width: bookWidth,
                          height: bookHeight,
                          shimmerProgress: _shimmerAnimation.value,
                          glowProgress: _glowAnimation.value,
                        ),
                        
                        // Title text in center
                        _BookCoverTitle(
                          width: bookWidth,
                          height: bookHeight,
                          isDark: isDark,
                        ),
                        
                        // Text content in golden frame
                        _BookCoverText(
                          message: message,
                          width: bookWidth,
                          height: bookHeight,
                          isDark: isDark,
                        ),
                        
                        // Worn edges effect
                        _WornEdges(
                          width: bookWidth,
                          height: bookHeight,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

/// Cosmic background with stars, nebulas, and galaxies
class _CosmicBackground extends StatelessWidget {
  final bool isDark;
  final double width;
  final double height;
  final double shimmerProgress;
  final double glowProgress;

  const _CosmicBackground({
    required this.isDark,
    required this.width,
    required this.height,
    required this.shimmerProgress,
    required this.glowProgress,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: _CosmicBackgroundPainter(
        isDark: isDark,
        shimmerProgress: shimmerProgress,
        glowProgress: glowProgress,
      ),
    );
  }
}

class _CosmicBackgroundPainter extends CustomPainter {
  final bool isDark;
  final double shimmerProgress;
  final double glowProgress;
  
  // Cache star positions and sizes
  static final List<_StarData> _cachedStars = _generateStarData(50, 42);
  static final List<_GlowStarData> _cachedGlowStars = _generateGlowStarData(10, 42);
  
  // Cache gradients
  static final _darkGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: const [
      Color(0xFF0A0E27),
      Color(0xFF1A1B3A),
      Color(0xFF2D1B3A),
      Color(0xFF1A0E27),
    ],
    stops: const [0.0, 0.3, 0.7, 1.0],
  );
  
  static final _lightGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: const [
      Color(0xFF2A3F5F),
      Color(0xFF3D4F7A),
      Color(0xFF4A5F8A),
      Color(0xFF2A3F5F),
    ],
    stops: const [0.0, 0.3, 0.7, 1.0],
  );
  
  // Reusable paint objects
  final _starPaint = Paint()..style = PaintingStyle.fill;
  final _glowPaint = Paint()..style = PaintingStyle.fill;
  final _swirlPaint = Paint()
    ..color = const Color(0xFFD4AF37).withValues(alpha: 0.3)
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2;

  _CosmicBackgroundPainter({
    required this.isDark,
    required this.shimmerProgress,
    required this.glowProgress,
  });
  
  static List<_StarData> _generateStarData(int count, int seed) {
    final random = math.Random(seed);
    final stars = <_StarData>[];
    for (int i = 0; i < count; i++) {
      stars.add(_StarData(
        x: random.nextDouble(),
        y: random.nextDouble(),
        size: 1 + random.nextDouble() * 2,
        phase: i * 0.1,
      ));
    }
    return stars;
  }
  
  static List<_GlowStarData> _generateGlowStarData(int count, int seed) {
    final random = math.Random(seed);
    final stars = <_GlowStarData>[];
    for (int i = 0; i < count; i++) {
      stars.add(_GlowStarData(
        x: random.nextDouble(),
        y: random.nextDouble(),
        size: 3 + random.nextDouble() * 4,
        phase: i * 0.5,
      ));
    }
    return stars;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    
    // Use cached gradient
    final cosmicGradient = isDark ? _darkGradient : _lightGradient;
    canvas.drawRect(rect, Paint()..shader = cosmicGradient.createShader(rect));
    
    // Draw nebula clouds
    _drawNebula(canvas, size, Offset(size.width * 0.2, size.height * 0.3), 0.3);
    _drawNebula(canvas, size, Offset(size.width * 0.7, size.height * 0.7), 0.25);
    _drawNebula(canvas, size, Offset(size.width * 0.5, size.height * 0.1), 0.2);
    
    // Draw stars using cached positions
    final twoPi = 2 * math.pi;
    final shimmerPhase = shimmerProgress * twoPi;
    for (final star in _cachedStars) {
      final twinkle = 0.5 + (math.sin(shimmerPhase + star.phase) * 0.5);
      _starPaint.color = Colors.white.withValues(alpha: twinkle * 0.8);
      canvas.drawCircle(
        Offset(star.x * size.width, star.y * size.height),
        star.size,
        _starPaint,
      );
    }
    
    // Draw larger glowing stars using cached positions
    for (final star in _cachedGlowStars) {
      final twinkle = 0.6 + (math.sin(shimmerPhase + star.phase) * 0.4);
      final glowSize = star.size;
      
      // Outer glow
      _glowPaint.color = const Color(0xFFD4AF37).withValues(alpha: twinkle * 0.3);
      canvas.drawCircle(
        Offset(star.x * size.width, star.y * size.height),
        glowSize * 2,
        _glowPaint,
      );
      
      // Star center
      _glowPaint.color = const Color(0xFFFFD700).withValues(alpha: twinkle);
      canvas.drawCircle(
        Offset(star.x * size.width, star.y * size.height),
        glowSize,
        _glowPaint,
      );
    }
    
    // Draw cosmic energy swirls
    _drawCosmicSwirl(canvas, Offset(size.width * 0.3, size.height * 0.5), size.width * 0.15);
    _drawCosmicSwirl(canvas, Offset(size.width * 0.8, size.height * 0.3), size.width * 0.12);
  }
  
  void _drawNebula(Canvas canvas, Size size, Offset center, double intensity) {
    final nebulaPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF6B46C1).withValues(alpha: intensity * 0.4), // Purple
          const Color(0xFF9333EA).withValues(alpha: intensity * 0.3), // Bright purple
          const Color(0xFF3B82F6).withValues(alpha: intensity * 0.2), // Blue
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(
        center: center,
        radius: size.width * 0.3,
      ))
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(center, size.width * 0.3, nebulaPaint);
  }
  
  void _drawCosmicSwirl(Canvas canvas, Offset center, double maxRadius) {
    final path = Path();
    path.moveTo(center.dx, center.dy);
    
    // Optimize: fewer iterations for swirl
    for (double angle = 0; angle < math.pi * 6; angle += 0.2) {
      final radius = (angle / (math.pi * 6)) * maxRadius;
      final x = center.dx + radius * math.cos(angle);
      final y = center.dy + radius * math.sin(angle);
      path.lineTo(x, y);
    }
    
    canvas.drawPath(path, _swirlPaint);
  }

  @override
  bool shouldRepaint(_CosmicBackgroundPainter oldDelegate) =>
      oldDelegate.isDark != isDark ||
      oldDelegate.shimmerProgress != shimmerProgress ||
      oldDelegate.glowProgress != glowProgress;
}

// Helper classes for cached star data
class _StarData {
  final double x;
  final double y;
  final double size;
  final double phase;
  
  _StarData({
    required this.x,
    required this.y,
    required this.size,
    required this.phase,
  });
}

class _GlowStarData {
  final double x;
  final double y;
  final double size;
  final double phase;
  
  _GlowStarData({
    required this.x,
    required this.y,
    required this.size,
    required this.phase,
  });
}

class _ParticleData {
  final double baseX;
  final double baseY;
  final double size;
  final double phase;
  final double opacityPhase;
  
  _ParticleData({
    required this.baseX,
    required this.baseY,
    required this.size,
    required this.phase,
    required this.opacityPhase,
  });
}

/// Leather/parchment texture background
class _LeatherTexture extends StatelessWidget {
  final bool isDark;
  final double width;
  final double height;

  const _LeatherTexture({
    required this.isDark,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: _LeatherTexturePainter(isDark: isDark),
    );
  }
}

class _LeatherTexturePainter extends CustomPainter {
  final bool isDark;

  _LeatherTexturePainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    
    // Base color - aged leather/parchment (darker, richer brown)
    final baseColor = isDark 
        ? const Color(0xFF2A1A0E) // Very dark brown leather
        : const Color(0xFF6B4E3D); // Rich brown leather
    
    // Create gradient for depth
    final gradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        baseColor,
        baseColor.withValues(alpha: 0.85),
        baseColor.withValues(alpha: 0.95),
        baseColor,
      ],
      stops: const [0.0, 0.3, 0.7, 1.0],
    );
    
    // Draw leather with semi-transparency to show cosmic background
    final leatherPaint = Paint()..shader = gradient.createShader(rect);
    canvas.drawRect(rect, leatherPaint);
    
    // Add semi-transparent overlay to blend with cosmic background
    final overlayPaint = Paint()
      ..color = baseColor.withValues(alpha: isDark ? 0.65 : 0.55)
      ..blendMode = BlendMode.multiply;
    canvas.drawRect(rect, overlayPaint);
    
    // Add texture patterns - subtle lines and imperfections
    final texturePaint = Paint()
      ..color = isDark 
          ? Colors.black.withValues(alpha: 0.25)
          : Colors.brown.withValues(alpha: 0.2)
      ..strokeWidth = 0.5;
    
    final random = math.Random(42); // Fixed seed for consistent pattern
    
    // Horizontal texture lines (reduced for performance)
    for (int i = 0; i < 15; i++) {
      final y = size.height * (i / 15.0) + random.nextDouble() * 4;
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        texturePaint,
      );
    }
    
    // Vertical texture lines (reduced for performance)
    for (int i = 0; i < 12; i++) {
      final x = size.width * (i / 12.0) + random.nextDouble() * 4;
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        texturePaint,
      );
    }
    
    // Add some random spots for aged look (reduced for performance)
    for (int i = 0; i < 25; i++) {
      final spotPaint = Paint()
        ..color = isDark
            ? Colors.black.withValues(alpha: 0.15)
            : Colors.brown.withValues(alpha: 0.1);
      
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final radius = 1.5 + random.nextDouble() * 4;
      
      canvas.drawCircle(Offset(x, y), radius, spotPaint);
    }
  }

  @override
  bool shouldRepaint(_LeatherTexturePainter oldDelegate) => false;
}

/// Ornate outer border with repeating patterns
class _OrnateOuterBorder extends StatelessWidget {
  final double width;
  final double height;

  const _OrnateOuterBorder({
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: _OrnateOuterBorderPainter(),
    );
  }
}

class _OrnateOuterBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final borderWidth = math.max(6.0, size.width * 0.02);
    
    final goldGradient = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: const [
          Color(0xFFFFD700), // Bright gold
          Color(0xFFD4AF37), // Antique gold
          Color(0xFFB8860B), // Dark goldenrod
          Color(0xFFD4AF37),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth;
    
    // Outer border rectangle
    final outerRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        borderWidth / 2,
        borderWidth / 2,
        size.width - borderWidth,
        size.height - borderWidth,
      ),
      const Radius.circular(6),
    );
    
    canvas.drawRRect(outerRect, goldGradient);
    
    // Draw repeating dot pattern along the border
    final dotPaint = Paint()
      ..color = const Color(0xFFD4AF37)
      ..style = PaintingStyle.fill;
    
    final dotSize = math.max(1.5, borderWidth * 0.2);
    final spacing = math.max(8.0, borderWidth * 1.5);
    
    // Top border dots
    for (double x = borderWidth * 2; x < size.width - borderWidth * 2; x += spacing) {
      canvas.drawCircle(Offset(x, borderWidth), dotSize, dotPaint);
    }
    
    // Bottom border dots
    for (double x = borderWidth * 2; x < size.width - borderWidth * 2; x += spacing) {
      canvas.drawCircle(Offset(x, size.height - borderWidth), dotSize, dotPaint);
    }
    
    // Left border dots
    for (double y = borderWidth * 2; y < size.height - borderWidth * 2; y += spacing) {
      canvas.drawCircle(Offset(borderWidth, y), dotSize, dotPaint);
    }
    
    // Right border dots
    for (double y = borderWidth * 2; y < size.height - borderWidth * 2; y += spacing) {
      canvas.drawCircle(Offset(size.width - borderWidth, y), dotSize, dotPaint);
    }
    
    // Braided/twisted rope pattern (simplified)
    final ropePaint = Paint()
      ..color = const Color(0xFFB8860B)
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth * 0.3;
    
    // Inner rope pattern
    final innerRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        borderWidth * 1.5,
        borderWidth * 1.5,
        size.width - borderWidth * 3,
        size.height - borderWidth * 3,
      ),
      const Radius.circular(4),
    );
    
    canvas.drawRRect(innerRect, ropePaint);
    
    // Additional mystical border patterns - ornate symbols
    final symbolPaint = Paint()
      ..color = const Color(0xFFD4AF37)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    
    final symbolSize = math.max(8.0, borderWidth * 1.5);
    final symbolSpacing = math.max(40.0, borderWidth * 6);
    
    // Top border mystical symbols
    for (double x = borderWidth * 3; x < size.width - borderWidth * 3; x += symbolSpacing) {
      _drawMysticalSymbol(canvas, Offset(x, borderWidth * 2), symbolSize, symbolPaint);
    }
    
    // Bottom border mystical symbols
    for (double x = borderWidth * 3; x < size.width - borderWidth * 3; x += symbolSpacing) {
      _drawMysticalSymbol(canvas, Offset(x, size.height - borderWidth * 2), symbolSize, symbolPaint);
    }
    
    // Left border mystical symbols
    for (double y = borderWidth * 3; y < size.height - borderWidth * 3; y += symbolSpacing) {
      _drawMysticalSymbol(canvas, Offset(borderWidth * 2, y), symbolSize, symbolPaint);
    }
    
    // Right border mystical symbols
    for (double y = borderWidth * 3; y < size.height - borderWidth * 3; y += symbolSpacing) {
      _drawMysticalSymbol(canvas, Offset(size.width - borderWidth * 2, y), symbolSize, symbolPaint);
    }
  }
  
  void _drawMysticalSymbol(Canvas canvas, Offset center, double size, Paint paint) {
    // Draw ornate mystical symbol (spiral with stars)
    final path = Path();
    
    // Central spiral
    for (double angle = 0; angle < math.pi * 2; angle += 0.2) {
      final radius = (angle / (math.pi * 2)) * size * 0.4;
      final x = center.dx + radius * math.cos(angle);
      final y = center.dy + radius * math.sin(angle);
      if (angle == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    
    canvas.drawPath(path, paint);
    
    // Small stars around
    for (int i = 0; i < 4; i++) {
      final angle = (i * math.pi * 2 / 4);
      final starX = center.dx + size * 0.6 * math.cos(angle);
      final starY = center.dy + size * 0.6 * math.sin(angle);
      _drawSmallStar(canvas, Offset(starX, starY), size * 0.15, paint);
    }
  }
  
  void _drawSmallStar(Canvas canvas, Offset center, double size, Paint paint) {
    final path = Path();
    final outerRadius = size;
    final innerRadius = size * 0.5;
    
    for (int i = 0; i < 5; i++) {
      final angle = (i * 4 * math.pi / 5) - (math.pi / 2);
      final x = center.dx + outerRadius * math.cos(angle);
      final y = center.dy + outerRadius * math.sin(angle);
      
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
      
      final innerAngle = angle + (2 * math.pi / 5);
      final innerX = center.dx + innerRadius * math.cos(innerAngle);
      final innerY = center.dy + innerRadius * math.sin(innerAngle);
      path.lineTo(innerX, innerY);
    }
    path.close();
    
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_OrnateOuterBorderPainter oldDelegate) => false;
}

/// Large corner embellishments with teal gems
class _CornerEmbellishments extends StatelessWidget {
  final double width;
  final double height;

  const _CornerEmbellishments({
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: _CornerEmbellishmentsPainter(),
    );
  }
}

class _CornerEmbellishmentsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cornerSize = math.max(35.0, size.width * 0.12);
    final tealGem = const Color(0xFF20B2AA); // Teal color for gems
    
    // Top-left corner
    _drawCornerEmbellishment(canvas, 0, 0, cornerSize, tealGem);
    
    // Top-right corner
    canvas.save();
    canvas.translate(size.width, 0);
    canvas.scale(-1, 1);
    _drawCornerEmbellishment(canvas, 0, 0, cornerSize, tealGem);
    canvas.restore();
    
    // Bottom-left corner
    canvas.save();
    canvas.translate(0, size.height);
    canvas.scale(1, -1);
    _drawCornerEmbellishment(canvas, 0, 0, cornerSize, tealGem);
    canvas.restore();
    
    // Bottom-right corner
    canvas.save();
    canvas.translate(size.width, size.height);
    canvas.scale(-1, -1);
    _drawCornerEmbellishment(canvas, 0, 0, cornerSize, tealGem);
    canvas.restore();
  }
  
  void _drawCornerEmbellishment(Canvas canvas, double x, double y, double size, Color gemColor) {
    canvas.save();
    canvas.translate(x, y);
    
    final goldPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: const [
          Color(0xFFFFD700),
          Color(0xFFD4AF37),
          Color(0xFFB8860B),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size, size))
      ..style = PaintingStyle.fill;
    
    // Draw ornate filigree pattern
    final path = Path();
    
    // Outer swirls
    path.moveTo(0, 0);
    path.quadraticBezierTo(size * 0.2, size * 0.1, size * 0.4, 0);
    path.quadraticBezierTo(size * 0.6, -size * 0.1, size * 0.7, size * 0.2);
    path.quadraticBezierTo(size * 0.8, size * 0.4, size * 0.6, size * 0.6);
    path.quadraticBezierTo(size * 0.4, size * 0.8, size * 0.2, size * 0.7);
    path.quadraticBezierTo(0, size * 0.6, 0, size * 0.4);
    path.quadraticBezierTo(0, size * 0.2, 0, 0);
    
    // Inner swirls
    path.moveTo(size * 0.15, size * 0.15);
    path.quadraticBezierTo(size * 0.3, size * 0.2, size * 0.45, size * 0.15);
    path.quadraticBezierTo(size * 0.6, size * 0.1, size * 0.55, size * 0.3);
    path.quadraticBezierTo(size * 0.5, size * 0.5, size * 0.3, size * 0.55);
    path.quadraticBezierTo(size * 0.1, size * 0.6, size * 0.1, size * 0.4);
    path.quadraticBezierTo(size * 0.1, size * 0.25, size * 0.15, size * 0.15);
    
    canvas.drawPath(path, goldPaint);
    
    // Additional ornate details - small decorative elements
    final detailPaint = Paint()
      ..color = const Color(0xFFD4AF37)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    
    // Decorative circles
    canvas.drawCircle(Offset(size * 0.2, size * 0.2), size * 0.05, detailPaint);
    canvas.drawCircle(Offset(size * 0.8, size * 0.2), size * 0.05, detailPaint);
    canvas.drawCircle(Offset(size * 0.2, size * 0.8), size * 0.05, detailPaint);
    canvas.drawCircle(Offset(size * 0.8, size * 0.8), size * 0.05, detailPaint);
    
    // Decorative lines connecting elements
    canvas.drawLine(
      Offset(size * 0.2, size * 0.2),
      Offset(size * 0.35, size * 0.35),
      detailPaint,
    );
    canvas.drawLine(
      Offset(size * 0.8, size * 0.2),
      Offset(size * 0.65, size * 0.35),
      detailPaint,
    );
    canvas.drawLine(
      Offset(size * 0.2, size * 0.8),
      Offset(size * 0.35, size * 0.65),
      detailPaint,
    );
    canvas.drawLine(
      Offset(size * 0.8, size * 0.8),
      Offset(size * 0.65, size * 0.65),
      detailPaint,
    );
    
    // Small stars at corners
    _drawCornerStar(canvas, Offset(size * 0.1, size * 0.1), size * 0.06, detailPaint);
    _drawCornerStar(canvas, Offset(size * 0.9, size * 0.1), size * 0.06, detailPaint);
    _drawCornerStar(canvas, Offset(size * 0.1, size * 0.9), size * 0.06, detailPaint);
    _drawCornerStar(canvas, Offset(size * 0.9, size * 0.9), size * 0.06, detailPaint);
    
    // Add teal gem in the center of the corner decoration
    final gemPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          gemColor,
          gemColor.withValues(alpha: 0.7),
          gemColor.withValues(alpha: 0.4),
        ],
      ).createShader(Rect.fromCircle(
        center: Offset(size * 0.35, size * 0.35),
        radius: size * 0.08,
      ))
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(Offset(size * 0.35, size * 0.35), size * 0.08, gemPaint);
    
    // Gem highlight
    final highlightPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.4)
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(Offset(size * 0.32, size * 0.32), size * 0.03, highlightPaint);
    
    canvas.restore();
  }
  
  void _drawCornerStar(Canvas canvas, Offset center, double size, Paint paint) {
    final path = Path();
    final outerRadius = size;
    final innerRadius = size * 0.5;
    
    for (int i = 0; i < 5; i++) {
      final angle = (i * 4 * math.pi / 5) - (math.pi / 2);
      final x = center.dx + outerRadius * math.cos(angle);
      final y = center.dy + outerRadius * math.sin(angle);
      
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
      
      final innerAngle = angle + (2 * math.pi / 5);
      final innerX = center.dx + innerRadius * math.cos(innerAngle);
      final innerY = center.dy + innerRadius * math.sin(innerAngle);
      path.lineTo(innerX, innerY);
    }
    path.close();
    
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_CornerEmbellishmentsPainter oldDelegate) => false;
}

/// Spine clasps and lock mechanism
class _SpineElements extends StatelessWidget {
  final double width;
  final double height;

  const _SpineElements({
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: _SpineElementsPainter(),
    );
  }
}

class _SpineElementsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final tealGem = const Color(0xFF20B2AA);
    final goldPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: const [
          Color(0xFFFFD700),
          Color(0xFFD4AF37),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;
    
    final borderWidth = math.max(4.0, size.width * 0.015);
    final claspWidth = math.max(8.0, size.width * 0.025);
    final gemSize = math.max(4.0, size.width * 0.015);
    
    // Left side spine - two golden bands/clasps
    final leftX = borderWidth * 1.5;
    
    // Top clasp
    final topClaspRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        leftX - claspWidth / 2,
        size.height * 0.25,
        claspWidth,
        size.height * 0.15,
      ),
      const Radius.circular(2),
    );
    canvas.drawRRect(topClaspRect, goldPaint);
    
    // Teal gem on top clasp
    final topGemPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          tealGem,
          tealGem.withValues(alpha: 0.7),
        ],
      ).createShader(Rect.fromCircle(
        center: Offset(leftX, size.height * 0.3),
        radius: gemSize,
      ))
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(Offset(leftX, size.height * 0.3), gemSize, topGemPaint);
    
    // Bottom clasp
    final bottomClaspRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        leftX - claspWidth / 2,
        size.height * 0.6,
        claspWidth,
        size.height * 0.15,
      ),
      const Radius.circular(2),
    );
    canvas.drawRRect(bottomClaspRect, goldPaint);
    
    // Teal gem on bottom clasp
    final bottomGemPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          tealGem,
          tealGem.withValues(alpha: 0.7),
        ],
      ).createShader(Rect.fromCircle(
        center: Offset(leftX, size.height * 0.675),
        radius: gemSize,
      ))
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(Offset(leftX, size.height * 0.675), gemSize, bottomGemPaint);
    
    // Right side - ornate lock mechanism (sunburst/flower shape)
    final rightX = size.width - borderWidth * 1.5;
    final lockCenter = Offset(rightX, size.height * 0.4);
    final lockRadius = math.max(12.0, size.width * 0.04);
    
    // Lock base circle
    canvas.drawCircle(lockCenter, lockRadius, goldPaint);
    
    // Sunburst rays
    final rayPaint = Paint()
      ..color = const Color(0xFFD4AF37)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    
    for (int i = 0; i < 8; i++) {
      final angle = (i * 2 * math.pi / 8);
      final startX = lockCenter.dx + lockRadius * math.cos(angle);
      final startY = lockCenter.dy + lockRadius * math.sin(angle);
      final endX = lockCenter.dx + (lockRadius * 1.4) * math.cos(angle);
      final endY = lockCenter.dy + (lockRadius * 1.4) * math.sin(angle);
      
      canvas.drawLine(
        Offset(startX, startY),
        Offset(endX, endY),
        rayPaint,
      );
    }
    
    // Teal gem in center of lock
    final lockGemPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          tealGem,
          tealGem.withValues(alpha: 0.7),
          tealGem.withValues(alpha: 0.4),
        ],
      ).createShader(Rect.fromCircle(
        center: lockCenter,
        radius: gemSize * 1.2,
      ))
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(lockCenter, gemSize * 1.2, lockGemPaint);
    
    // Gem highlight
    final highlightPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.5)
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(
      Offset(lockCenter.dx - gemSize * 0.3, lockCenter.dy - gemSize * 0.3),
      gemSize * 0.4,
      highlightPaint,
    );
  }

  @override
  bool shouldRepaint(_SpineElementsPainter oldDelegate) => false;
}

/// Highly ornate central golden frame
class _OrnateCentralFrame extends StatelessWidget {
  final double width;
  final double height;

  const _OrnateCentralFrame({
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: _OrnateCentralFramePainter(),
    );
  }
}

class _OrnateCentralFramePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final framePadding = math.max(30.0, size.width * 0.1);
    final frameWidth = size.width - framePadding * 2;
    final frameHeight = size.height - framePadding * 2;
    final frameX = framePadding;
    final frameY = framePadding;
    
    final frameThickness = math.max(5.0, size.width * 0.018);
    
    // Main frame gradient
    final goldGradient = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: const [
          Color(0xFFFFD700),
          Color(0xFFD4AF37),
          Color(0xFFB8860B),
          Color(0xFFD4AF37),
        ],
      ).createShader(Rect.fromLTWH(frameX, frameY, frameWidth, frameHeight))
      ..style = PaintingStyle.stroke
      ..strokeWidth = frameThickness;
    
    // Outer frame rectangle
    final outerFrame = RRect.fromRectAndRadius(
      Rect.fromLTWH(frameX, frameY, frameWidth, frameHeight),
      const Radius.circular(8),
    );
    
    canvas.drawRRect(outerFrame, goldGradient);
    
    // Inner beaded edge pattern
    final innerPadding = frameThickness * 1.5;
    final innerFrame = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        frameX + innerPadding,
        frameY + innerPadding,
        frameWidth - innerPadding * 2,
        frameHeight - innerPadding * 2,
      ),
      const Radius.circular(6),
    );
    
    final beadedPaint = Paint()
      ..color = const Color(0xFFD4AF37).withValues(alpha: 0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = frameThickness * 0.4;
    
    canvas.drawRRect(innerFrame, beadedPaint);
    
    // Draw beaded pattern along inner edge
    final beadPaint = Paint()
      ..color = const Color(0xFFFFD700)
      ..style = PaintingStyle.fill;
    
    final beadSize = math.max(2.0, frameThickness * 0.3);
    final beadSpacing = math.max(6.0, frameThickness * 1.2);
    
    // Top beaded edge
    for (double x = frameX + innerPadding * 2; x < frameX + frameWidth - innerPadding * 2; x += beadSpacing) {
      canvas.drawCircle(Offset(x, frameY + innerPadding), beadSize, beadPaint);
    }
    
    // Bottom beaded edge
    for (double x = frameX + innerPadding * 2; x < frameX + frameWidth - innerPadding * 2; x += beadSpacing) {
      canvas.drawCircle(Offset(x, frameY + frameHeight - innerPadding), beadSize, beadPaint);
    }
    
    // Left beaded edge
    for (double y = frameY + innerPadding * 2; y < frameY + frameHeight - innerPadding * 2; y += beadSpacing) {
      canvas.drawCircle(Offset(frameX + innerPadding, y), beadSize, beadPaint);
    }
    
    // Right beaded edge
    for (double y = frameY + innerPadding * 2; y < frameY + frameHeight - innerPadding * 2; y += beadSpacing) {
      canvas.drawCircle(Offset(frameX + frameWidth - innerPadding, y), beadSize, beadPaint);
    }
    
    // Scrollwork and floral motifs at corners of frame
    final scrollPaint = Paint()
      ..color = const Color(0xFFD4AF37)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    
    // Top-left scroll
    _drawScrollwork(canvas, frameX + frameThickness * 2, frameY + frameThickness * 2, frameThickness * 3, scrollPaint);
    
    // Top-right scroll
    canvas.save();
    canvas.translate(frameX + frameWidth - frameThickness * 2, frameY + frameThickness * 2);
    canvas.scale(-1, 1);
    _drawScrollwork(canvas, 0, 0, frameThickness * 3, scrollPaint);
    canvas.restore();
    
    // Bottom-left scroll
    canvas.save();
    canvas.translate(frameX + frameThickness * 2, frameY + frameHeight - frameThickness * 2);
    canvas.scale(1, -1);
    _drawScrollwork(canvas, 0, 0, frameThickness * 3, scrollPaint);
    canvas.restore();
    
    // Bottom-right scroll
    canvas.save();
    canvas.translate(frameX + frameWidth - frameThickness * 2, frameY + frameHeight - frameThickness * 2);
    canvas.scale(-1, -1);
    _drawScrollwork(canvas, 0, 0, frameThickness * 3, scrollPaint);
    canvas.restore();
  }
  
  void _drawScrollwork(Canvas canvas, double x, double y, double size, Paint paint) {
    final path = Path();
    path.moveTo(x, y);
    path.quadraticBezierTo(x + size * 0.3, y + size * 0.2, x + size * 0.6, y);
    path.quadraticBezierTo(x + size * 0.8, y - size * 0.1, x + size, y + size * 0.2);
    path.quadraticBezierTo(x + size * 0.9, y + size * 0.5, x + size * 0.7, y + size * 0.6);
    path.quadraticBezierTo(x + size * 0.4, y + size * 0.7, x + size * 0.2, y + size * 0.5);
    path.quadraticBezierTo(x, y + size * 0.3, x, y);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_OrnateCentralFramePainter oldDelegate) => false;
}

/// Ornate celestial symbols positioned correctly
class _OrnateCelestialSymbols extends StatelessWidget {
  final double width;
  final double height;
  final double shimmerProgress;

  const _OrnateCelestialSymbols({
    required this.width,
    required this.height,
    required this.shimmerProgress,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: _OrnateCelestialSymbolsPainter(shimmerProgress: shimmerProgress),
    );
  }
}

class _OrnateCelestialSymbolsPainter extends CustomPainter {
  final double shimmerProgress;

  _OrnateCelestialSymbolsPainter({required this.shimmerProgress});

  @override
  void paint(Canvas canvas, Size size) {
    final framePadding = math.max(30.0, size.width * 0.1);
    final frameWidth = size.width - framePadding * 2;
    final frameHeight = size.height - framePadding * 2;
    final frameX = framePadding;
    final frameY = framePadding;
    
    final goldColor = const Color(0xFFD4AF37);
    final symbolPaint = Paint()
      ..color = goldColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5;
    
    final fillPaint = Paint()
      ..color = goldColor.withValues(alpha: 0.3)
      ..style = PaintingStyle.fill;
    
    final frameThickness = math.max(5.0, size.width * 0.018);
    
    // Sun at top center of the central frame
    final sunCenter = Offset(frameX + frameWidth / 2, frameY + frameThickness * 2);
    final sunRadius = math.max(8.0, size.width * 0.03);
    
    // Sun circle
    canvas.drawCircle(sunCenter, sunRadius, fillPaint);
    canvas.drawCircle(sunCenter, sunRadius, symbolPaint);
    
    // Sun rays
    for (int i = 0; i < 8; i++) {
      final angle = (i * 2 * math.pi / 8);
      final startX = sunCenter.dx + sunRadius * math.cos(angle);
      final startY = sunCenter.dy + sunRadius * math.sin(angle);
      final endX = sunCenter.dx + (sunRadius * 1.6) * math.cos(angle);
      final endY = sunCenter.dy + (sunRadius * 1.6) * math.sin(angle);
      
      canvas.drawLine(
        Offset(startX, startY),
        Offset(endX, endY),
        symbolPaint,
      );
    }
    
    // Moon on upper left of central frame
    final moonCenter = Offset(frameX + frameWidth * 0.15, frameY + frameHeight * 0.2);
    final moonRadius = math.max(6.0, size.width * 0.025);
    
    // Crescent moon
    final moonPath = Path();
    moonPath.addArc(
      Rect.fromCircle(center: moonCenter, radius: moonRadius),
      0.5,
      math.pi * 1.8,
    );
    moonPath.addArc(
      Rect.fromCircle(
        center: Offset(moonCenter.dx - moonRadius * 0.4, moonCenter.dy),
        radius: moonRadius * 0.75,
      ),
      0.5,
      -math.pi * 1.8,
    );
    canvas.drawPath(moonPath, symbolPaint);
    
    // Stars hanging from chains
    final chainPaint = Paint()
      ..color = goldColor.withValues(alpha: 0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    
    final starPaint = Paint()
      ..color = goldColor
      ..style = PaintingStyle.fill;
    
    // Star on upper right of frame (hanging from chain)
    final topStarChainStart = Offset(frameX + frameWidth * 0.85, frameY + frameThickness * 2);
    final topStarCenter = Offset(frameX + frameWidth * 0.85, frameY + frameHeight * 0.25);
    canvas.drawLine(topStarChainStart, topStarCenter, chainPaint);
    _drawStar(canvas, topStarCenter, math.max(4.0, size.width * 0.015), starPaint);
    
    // Large star at bottom center (hanging from chain)
    final bottomStarChainStart = Offset(frameX + frameWidth / 2, frameY + frameHeight - frameThickness * 2);
    final bottomStarCenter = Offset(frameX + frameWidth / 2, frameY + frameHeight * 0.85);
    canvas.drawLine(bottomStarChainStart, bottomStarCenter, chainPaint);
    _drawStar(canvas, bottomStarCenter, math.max(5.0, size.width * 0.018), starPaint);
    
    // Two smaller stars on sides of bottom star
    final leftSmallStarCenter = Offset(frameX + frameWidth * 0.35, frameY + frameHeight * 0.82);
    final leftSmallStarChainStart = Offset(frameX + frameWidth * 0.35, frameY + frameHeight - frameThickness * 2);
    canvas.drawLine(leftSmallStarChainStart, leftSmallStarCenter, chainPaint);
    _drawStar(canvas, leftSmallStarCenter, math.max(3.0, size.width * 0.012), starPaint);
    
    final rightSmallStarCenter = Offset(frameX + frameWidth * 0.65, frameY + frameHeight * 0.82);
    final rightSmallStarChainStart = Offset(frameX + frameWidth * 0.65, frameY + frameHeight - frameThickness * 2);
    canvas.drawLine(rightSmallStarChainStart, rightSmallStarCenter, chainPaint);
    _drawStar(canvas, rightSmallStarCenter, math.max(3.0, size.width * 0.012), starPaint);
  }
  
  void _drawStar(Canvas canvas, Offset center, double size, Paint paint) {
    final path = Path();
    final outerRadius = size;
    final innerRadius = size * 0.5;
    
    for (int i = 0; i < 5; i++) {
      final angle = (i * 4 * math.pi / 5) - (math.pi / 2);
      final x = center.dx + outerRadius * math.cos(angle);
      final y = center.dy + outerRadius * math.sin(angle);
      
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
      
      final innerAngle = angle + (2 * math.pi / 5);
      final innerX = center.dx + innerRadius * math.cos(innerAngle);
      final innerY = center.dy + innerRadius * math.sin(innerAngle);
      path.lineTo(innerX, innerY);
    }
    path.close();
    
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_OrnateCelestialSymbolsPainter oldDelegate) =>
      oldDelegate.shimmerProgress != shimmerProgress;
}

/// Cosmic particles overlay with animated energy
class _CosmicParticles extends StatelessWidget {
  final double width;
  final double height;
  final double shimmerProgress;
  final double glowProgress;

  const _CosmicParticles({
    required this.width,
    required this.height,
    required this.shimmerProgress,
    required this.glowProgress,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: _CosmicParticlesPainter(
        shimmerProgress: shimmerProgress,
        glowProgress: glowProgress,
      ),
    );
  }
}

class _CosmicParticlesPainter extends CustomPainter {
  final double shimmerProgress;
  final double glowProgress;
  
  // Cache particle positions
  static final List<_ParticleData> _particleData = _generateParticleData(20, 123);
  
  // Reusable paint objects
  final _glowPaint = Paint()..style = PaintingStyle.fill;
  final _particlePaint = Paint()..style = PaintingStyle.fill;

  _CosmicParticlesPainter({
    required this.shimmerProgress,
    required this.glowProgress,
  });
  
  static List<_ParticleData> _generateParticleData(int count, int seed) {
    final random = math.Random(seed);
    final particles = <_ParticleData>[];
    for (int i = 0; i < count; i++) {
      particles.add(_ParticleData(
        baseX: random.nextDouble(),
        baseY: random.nextDouble(),
        size: 2 + random.nextDouble() * 3,
        phase: i * 0.1,
        opacityPhase: i * 0.5,
      ));
    }
    return particles;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final twoPi = 2 * math.pi;
    final shimmerPhase = shimmerProgress * twoPi;
    final glowPhase = glowProgress;
    
    // Animated cosmic particles
    for (final particle in _particleData) {
      // Animate particle position
      final offsetX = math.sin(shimmerPhase + particle.phase) * 10;
      final offsetY = math.cos(shimmerPhase + particle.phase * 0.7) * 10;
      final x = particle.baseX * size.width + offsetX;
      final y = particle.baseY * size.height + offsetY;
      
      final opacity = 0.4 + (math.sin(shimmerPhase + particle.opacityPhase) * 0.4);
      
      // Particle glow
      _glowPaint.color = const Color(0xFFD4AF37).withValues(alpha: opacity * glowPhase * 0.5);
      canvas.drawCircle(Offset(x, y), particle.size * 2, _glowPaint);
      
      // Particle center
      _particlePaint.color = const Color(0xFFFFD700).withValues(alpha: opacity);
      canvas.drawCircle(Offset(x, y), particle.size, _particlePaint);
    }
    
    // Cosmic energy lines connecting celestial symbols
    final energyPaint = Paint()
      ..color = const Color(0xFFD4AF37).withValues(alpha: 0.2 + glowProgress * 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    
    final framePadding = math.max(30.0, size.width * 0.1);
    final frameWidth = size.width - framePadding * 2;
    final frameHeight = size.height - framePadding * 2;
    final frameX = framePadding;
    final frameY = framePadding;
    
    // Draw energy connections
    final sunCenter = Offset(frameX + frameWidth / 2, frameY + 20);
    final moonCenter = Offset(frameX + frameWidth * 0.15, frameY + frameHeight * 0.2);
    
    // Energy line from sun to moon
    final path = Path();
    path.moveTo(sunCenter.dx, sunCenter.dy);
    path.quadraticBezierTo(
      (sunCenter.dx + moonCenter.dx) / 2,
      (sunCenter.dy + moonCenter.dy) / 2 + math.sin(shimmerProgress * 2 * math.pi) * 20,
      moonCenter.dx,
      moonCenter.dy,
    );
    canvas.drawPath(path, energyPaint);
  }

  @override
  bool shouldRepaint(_CosmicParticlesPainter oldDelegate) =>
      oldDelegate.shimmerProgress != shimmerProgress ||
      oldDelegate.glowProgress != glowProgress;
}

/// Book cover title "The book of answers"
class _BookCoverTitle extends StatelessWidget {
  final double width;
  final double height;
  final bool isDark;

  const _BookCoverTitle({
    required this.width,
    required this.height,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    // Calculate safe margins based on frame and design elements
    final framePadding = math.max(30.0, width * 0.1);
    final frameThickness = math.max(5.0, width * 0.018);
    final safeHorizontalMargin = framePadding + frameThickness * 2 + math.max(16.0, width * 0.05);
    final safeTopMargin = framePadding + frameThickness * 3 + math.max(20.0, height * 0.08);
    
    // Calculate available width for responsive font sizing
    final availableWidth = width - (safeHorizontalMargin * 2);
    
    // Responsive font size calculation - scales with screen size but maintains readability
    final baseFontSize = math.min(
      math.max(24.0, width * 0.10), // Minimum 24, scales with width
      math.max(28.0, height * 0.08), // Also consider height, minimum 28
    );
    
    // Ensure font size doesn't exceed available space (rough estimate: 8 chars per line)
    final maxFontSize = availableWidth / 8;
    final fontSize = math.min(baseFontSize, maxFontSize);
    
    // Position in upper half with safe margins
    // Target: upper 40% of cover (0-40%), positioned at around 20-30% from top
    final titleTopPosition = safeTopMargin;
    
    return Positioned(
      top: titleTopPosition,
      left: safeHorizontalMargin,
      right: safeHorizontalMargin,
      child: Text(
        'The book of answers',
        textAlign: TextAlign.center,
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
        style: GoogleFonts.cinzel(
          fontSize: fontSize,
          color: const Color(0xFFD4AF37), // Golden text color
          fontWeight: FontWeight.w700,
          letterSpacing: math.max(2.0, fontSize * 0.08),
          height: 1.2,
          shadows: [
            Shadow(
              color: Colors.black.withValues(alpha: 0.7),
              blurRadius: 6,
              offset: const Offset(3, 3),
            ),
            Shadow(
              color: const Color(0xFFFFD700).withValues(alpha: 0.6),
              blurRadius: 12,
              offset: const Offset(0, 0),
            ),
            Shadow(
              color: const Color(0xFFD4AF37).withValues(alpha: 0.5),
              blurRadius: 16,
              offset: const Offset(-3, -3),
            ),
          ],
        ),
      ),
    );
  }
}

/// Book cover text with golden embossed effect
class _BookCoverText extends StatelessWidget {
  final String message;
  final double width;
  final double height;
  final bool isDark;

  const _BookCoverText({
    required this.message,
    required this.width,
    required this.height,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    // Calculate safe margins to avoid clashing with design elements
    final framePadding = math.max(30.0, width * 0.1);
    final frameThickness = math.max(5.0, width * 0.018);
    final safeHorizontalMargin = framePadding + frameThickness * 2 + math.max(16.0, width * 0.05);
    final safeBottomMargin = framePadding + frameThickness * 3 + math.max(20.0, height * 0.08);
    
    // Position in lower half with safe margins from bottom
    // This ensures clear separation from title (which is in upper half)
    final textBottomPosition = safeBottomMargin;
    
    // Responsive font size for subtitle/author text
    final availableWidth = width - (safeHorizontalMargin * 2);
    final fontSize = math.min(
      math.max(11.0, width * 0.032), // Minimum 11, scales with width
      math.max(14.0, height * 0.025), // Also consider height, minimum 14
    );
    
    return Positioned(
      bottom: textBottomPosition,
      left: safeHorizontalMargin,
      right: safeHorizontalMargin,
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: GoogleFonts.cinzel(
          fontSize: fontSize,
          height: 1.6,
          color: const Color(0xFFD4AF37), // Golden text color
          fontWeight: FontWeight.w500,
          letterSpacing: math.max(1.0, fontSize * 0.1),
          shadows: [
            Shadow(
              color: Colors.black.withValues(alpha: 0.5),
              blurRadius: 3,
              offset: const Offset(1, 1),
            ),
            Shadow(
              color: const Color(0xFFFFD700).withValues(alpha: 0.4),
              blurRadius: 6,
              offset: const Offset(0, 0),
            ),
            Shadow(
              color: const Color(0xFFD4AF37).withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(-1, -1),
            ),
          ],
        ),
      ),
    );
  }
}

/// Worn edges effect for aged look
class _WornEdges extends StatelessWidget {
  final double width;
  final double height;

  const _WornEdges({
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: _WornEdgesPainter(),
    );
  }
}

class _WornEdgesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final edgePaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.2)
      ..style = PaintingStyle.fill;
    
    final random = math.Random(456); // Fixed seed
    
    // Top edge wear
    final topPath = Path();
    topPath.moveTo(0, 0);
    for (double x = 0; x < size.width; x += 4) {
      final y = random.nextDouble() * 4;
      topPath.lineTo(x, y);
    }
    topPath.lineTo(size.width, 0);
    topPath.close();
    canvas.drawPath(topPath, edgePaint);
    
    // Bottom edge wear
    final bottomPath = Path();
    bottomPath.moveTo(0, size.height);
    for (double x = 0; x < size.width; x += 4) {
      final y = size.height - random.nextDouble() * 4;
      bottomPath.lineTo(x, y);
    }
    bottomPath.lineTo(size.width, size.height);
    bottomPath.close();
    canvas.drawPath(bottomPath, edgePaint);
    
    // Left edge wear
    final leftPath = Path();
    leftPath.moveTo(0, 0);
    for (double y = 0; y < size.height; y += 4) {
      final x = random.nextDouble() * 4;
      leftPath.lineTo(x, y);
    }
    leftPath.lineTo(0, size.height);
    leftPath.close();
    canvas.drawPath(leftPath, edgePaint);
    
    // Right edge wear
    final rightPath = Path();
    rightPath.moveTo(size.width, 0);
    for (double y = 0; y < size.height; y += 4) {
      final x = size.width - random.nextDouble() * 4;
      rightPath.lineTo(x, y);
    }
    rightPath.lineTo(size.width, size.height);
    rightPath.close();
    canvas.drawPath(rightPath, edgePaint);
  }

  @override
  bool shouldRepaint(_WornEdgesPainter oldDelegate) => false;
}
