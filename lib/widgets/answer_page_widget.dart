import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/answer.dart';
import '../providers/favorites_provider.dart';
import '../utils/app_localizations.dart';

/// Widget displaying the answer page with mystical book theme
class AnswerPageWidget extends StatefulWidget {
  final Answer answer;
  final VoidCallback onClose;

  const AnswerPageWidget({
    super.key,
    required this.answer,
    required this.onClose,
  });

  @override
  State<AnswerPageWidget> createState() => _AnswerPageWidgetState();
}

class _AnswerPageWidgetState extends State<AnswerPageWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _pageTurnAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.8, curve: Curves.easeOut),
      ),
    );

    _pageTurnAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOut,
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Share the answer
  Future<void> _shareAnswer() async {
    HapticFeedback.lightImpact();
    await Share.share(
      widget.answer.text,
      subject: 'From Book of All Answers',
    );
  }

  /// Toggle favorite
  Future<void> _toggleFavorite() async {
    HapticFeedback.lightImpact();
    final favoritesProvider = Provider.of<FavoritesProvider>(context, listen: false);
    await favoritesProvider.toggleFavorite(widget.answer);
  }

  /// Close with animation
  Future<void> _closeWithAnimation() async {
    await _controller.reverse();
    widget.onClose();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final isFavorite = favoritesProvider.isFavorite(widget.answer.id);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: _closeWithAnimation,
      child: Container(
        color: Colors.black.withValues(alpha: 0.85),
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Center(
            child: GestureDetector(
              onTap: () {}, // Prevent tap from closing when tapping on page
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 40),
                  constraints: const BoxConstraints(
                    maxWidth: 700,
                    maxHeight: 800,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Stack(
                      children: [
                        // Old paper background (primary - no cosmic background for realistic paper look)
                        _MysticalBookPage(
                          isDark: isDark,
                          pageTurnProgress: _pageTurnAnimation.value,
                        ),
                        
                        // Content
                        Padding(
                          padding: const EdgeInsets.all(32.0),
                          child: SizedBox(
                            height: double.infinity,
                            child: Column(
                              children: [
                              // Header with close button
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  // Decorative element
                                  Container(
                                    width: 40,
                                    height: 4,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: const [
                                          Color(0xFFD4AF37),
                                          Color(0xFFB8860B),
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ),
                                  
                                  IconButton(
                                    icon: const Icon(
                                      Icons.close,
                                      color: Color(0xFFD4AF37),
                                    ),
                                    onPressed: _closeWithAnimation,
                                    tooltip: localizations.close,
                                    style: IconButton.styleFrom(
                                      backgroundColor: Colors.black.withValues(alpha: 0.3),
                                    ),
                                  ),
                                ],
                              ),
                              
                              // Spacer to push content to center
                              const Spacer(),
                              
                              // Answer text in ornate frame - centered in middle
                              Flexible(
                                child: SingleChildScrollView(
                                  child: _AnswerTextFrame(
                                    text: widget.answer.text,
                                    isDark: isDark,
                                  ),
                                ),
                              ),
                              
                              // Spacer to push content to center
                              const Spacer(),
                              
                              // Action buttons with mystical styling
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  _MysticalActionButton(
                                    icon: isFavorite ? Icons.favorite : Icons.favorite_border,
                                    isActive: isFavorite,
                                    onPressed: _toggleFavorite,
                                    tooltip: isFavorite
                                        ? localizations.unfavorite
                                        : localizations.favorite,
                                  ),
                                  
                                  const SizedBox(width: 24),
                                  
                                  _MysticalActionButton(
                                    icon: Icons.share,
                                    isActive: false,
                                    onPressed: _shareAnswer,
                                    tooltip: localizations.share,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Mystical book page background with parchment texture
class _MysticalBookPage extends StatelessWidget {
  final bool isDark;
  final double pageTurnProgress;

  const _MysticalBookPage({
    required this.isDark,
    required this.pageTurnProgress,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Try to load old paper image, fallback to programmatic texture
        return _OldPaperImageBackground(
          isDark: isDark,
          width: constraints.maxWidth,
          height: constraints.maxHeight,
          fallback: CustomPaint(
            size: Size(constraints.maxWidth, constraints.maxHeight),
            painter: _MysticalBookPagePainter(
              isDark: isDark,
              pageTurnProgress: pageTurnProgress,
            ),
          ),
        );
      },
    );
  }
}

/// Old paper image background widget
class _OldPaperImageBackground extends StatelessWidget {
  final bool isDark;
  final double width;
  final double height;
  final Widget fallback;

  const _OldPaperImageBackground({
    required this.isDark,
    required this.width,
    required this.height,
    required this.fallback,
  });

  @override
  Widget build(BuildContext context) {
    // Try to load the old paper image
    // Using BoxFit.cover to fill the entire area while maintaining aspect ratio
    // This handles different image sizes automatically:
    // - Small images: scales up to fill the area
    // - Large images: scales down to fit
    // - Different aspect ratios: crops to fill while maintaining center alignment
    return SizedBox(
      width: width,
      height: height,
      child: Image.asset(
        'assets/images/old_paper_texture.webp',
        width: width,
        height: height,
        fit: BoxFit.cover, // Covers entire area, maintains aspect ratio
        alignment: Alignment.center, // Center the image
        errorBuilder: (context, error, stackTrace) {
          // If image doesn't exist or fails to load, show fallback programmatic texture
          return fallback;
        },
      ),
    );
  }
}

class _MysticalBookPagePainter extends CustomPainter {
  final bool isDark;
  final double pageTurnProgress;

  _MysticalBookPagePainter({
    required this.isDark,
    required this.pageTurnProgress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    
    // Initialize random generator at the start
    final random = math.Random(42);
    
    // Base old paper color - more aged and realistic
    final baseColor = isDark 
        ? const Color(0xFF2A1F15) // Dark aged paper
        : const Color(0xFFF5E8D4); // Light aged paper (cream/beige)
    
    // Create aged paper gradient with variations
    final yellowedColor = Color.lerp(baseColor, const Color(0xFFE8D5B7), 0.3) ?? baseColor;
    final agedSpotColor = Color.lerp(baseColor, const Color(0xFFD4C4A8), 0.2) ?? baseColor;
    
    final gradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        baseColor,
        baseColor.withValues(alpha: 0.98),
        yellowedColor, // Slight yellowing
        agedSpotColor, // Aged spots
        baseColor,
      ],
      stops: const [0.0, 0.25, 0.5, 0.75, 1.0],
    );
    
    // Draw base old paper gradient - fully opaque for realistic paper look
    final parchmentPaint = Paint()..shader = gradient.createShader(rect);
    canvas.drawRect(rect, parchmentPaint);
    
    // Add subtle color overlay for more realistic aged look
    final overlayColor = isDark
        ? const Color(0xFF1A1208).withValues(alpha: 0.3)
        : const Color(0xFFE8D5B7).withValues(alpha: 0.2);
    final overlayPaint = Paint()..color = overlayColor;
    canvas.drawRect(rect, overlayPaint);
    
    // Add subtle paper fiber texture overlay
    final fiberPaint = Paint()
      ..color = isDark
          ? Colors.white.withValues(alpha: 0.03)
          : Colors.white.withValues(alpha: 0.05)
      ..style = PaintingStyle.fill;
    
    // Paper fiber pattern
    for (int i = 0; i < 50; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final length = 10.0 + random.nextDouble() * 20.0;
      final angle = random.nextDouble() * math.pi * 2;
      
      final fiberPath = Path();
      fiberPath.moveTo(x, y);
      fiberPath.lineTo(
        x + length * math.cos(angle),
        y + length * math.sin(angle),
      );
      
      final fiberStrokePaint = Paint()
        ..color = isDark
            ? Colors.white.withValues(alpha: 0.02)
            : Colors.brown.withValues(alpha: 0.03)
        ..strokeWidth = 0.5
        ..style = PaintingStyle.stroke;
      
      canvas.drawPath(fiberPath, fiberStrokePaint);
    }
    
    // Add paper texture with more detail
    
    // Aged paper texture - horizontal lines (paper grain)
    final texturePaint = Paint()
      ..color = isDark 
          ? Colors.black.withValues(alpha: 0.12)
          : Colors.brown.withValues(alpha: 0.08)
      ..strokeWidth = 0.3;
    
    // More texture lines for realistic paper feel
    for (int i = 0; i < 30; i++) {
      final y = size.height * (i / 30.0) + random.nextDouble() * 2;
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        texturePaint,
      );
    }
    
    // Vertical texture lines (paper fibers)
    final verticalTexturePaint = Paint()
      ..color = isDark 
          ? Colors.black.withValues(alpha: 0.08)
          : Colors.brown.withValues(alpha: 0.05)
      ..strokeWidth = 0.2;
    
    for (int i = 0; i < 25; i++) {
      final x = size.width * (i / 25.0) + random.nextDouble() * 2;
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        verticalTexturePaint,
      );
    }
    
    // Aged spots and imperfections (like old paper)
    final spotPaint = Paint()
      ..style = PaintingStyle.fill;
    
    // Random aged spots
    for (int i = 0; i < 15; i++) {
      final spotX = random.nextDouble() * size.width;
      final spotY = random.nextDouble() * size.height;
      final spotRadius = (2.0 + random.nextDouble() * 5.0);
      
      spotPaint.color = isDark
          ? Colors.black.withValues(alpha: 0.1)
          : const Color(0xFFD4C4A8).withValues(alpha: 0.15);
      
      canvas.drawCircle(Offset(spotX, spotY), spotRadius, spotPaint);
    }
    
    // Larger aged patches
    for (int i = 0; i < 5; i++) {
      final patchX = random.nextDouble() * size.width;
      final patchY = random.nextDouble() * size.height;
      final patchRadius = (8.0 + random.nextDouble() * 12.0);
      
      final patchPaint = Paint()
        ..shader = RadialGradient(
          colors: [
            isDark
                ? Colors.black.withValues(alpha: 0.08)
                : const Color(0xFFE8D5B7).withValues(alpha: 0.12),
            Colors.transparent,
          ],
        ).createShader(Rect.fromCircle(
          center: Offset(patchX, patchY),
          radius: patchRadius,
        ))
        ..style = PaintingStyle.fill;
      
      canvas.drawCircle(Offset(patchX, patchY), patchRadius, patchPaint);
    }
    
    // Edge darkening (like aged paper edges)
    final edgePaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        stops: const [0.0, 0.05, 0.95, 1.0],
        colors: [
          isDark
              ? Colors.black.withValues(alpha: 0.15)
              : Colors.brown.withValues(alpha: 0.1),
          Colors.transparent,
          Colors.transparent,
          isDark
              ? Colors.black.withValues(alpha: 0.15)
              : Colors.brown.withValues(alpha: 0.1),
        ],
      ).createShader(rect)
      ..style = PaintingStyle.fill;
    
    canvas.drawRect(rect, edgePaint);
    
    // Side edge darkening
    final sideEdgePaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        stops: const [0.0, 0.05, 0.95, 1.0],
        colors: [
          isDark
              ? Colors.black.withValues(alpha: 0.12)
              : Colors.brown.withValues(alpha: 0.08),
          Colors.transparent,
          Colors.transparent,
          isDark
              ? Colors.black.withValues(alpha: 0.12)
              : Colors.brown.withValues(alpha: 0.08),
        ],
      ).createShader(rect)
      ..style = PaintingStyle.fill;
    
    canvas.drawRect(rect, sideEdgePaint);
    
    // Ornate golden border
    final borderWidth = 4.0;
    final goldGradient = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: const [
          Color(0xFFFFD700),
          Color(0xFFD4AF37),
          Color(0xFFB8860B),
        ],
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = borderWidth;
    
    final borderRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        borderWidth / 2,
        borderWidth / 2,
        size.width - borderWidth,
        size.height - borderWidth,
      ),
      const Radius.circular(8),
    );
    
    canvas.drawRRect(borderRect, goldGradient);
    
    // Inner decorative border
    final innerBorder = Paint()
      ..color = const Color(0xFFD4AF37).withValues(alpha: 0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    
    final innerRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        borderWidth * 2,
        borderWidth * 2,
        size.width - borderWidth * 4,
        size.height - borderWidth * 4,
      ),
      const Radius.circular(6),
    );
    
    canvas.drawRRect(innerRect, innerBorder);
    
    // Corner decorations
    final cornerSize = 20.0;
    final cornerPaint = Paint()
      ..color = const Color(0xFFD4AF37)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    
    _drawCornerDecoration(canvas, 0, 0, cornerSize, cornerPaint);
    _drawCornerDecoration(canvas, size.width, 0, cornerSize, cornerPaint, rotate: true);
    _drawCornerDecoration(canvas, 0, size.height, cornerSize, cornerPaint, flipY: true);
    _drawCornerDecoration(canvas, size.width, size.height, cornerSize, cornerPaint, rotate: true, flipY: true);
    
    // Subtle celestial symbols
    final symbolPaint = Paint()
      ..color = const Color(0xFFD4AF37).withValues(alpha: 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    
    // Small stars
    for (int i = 0; i < 8; i++) {
      final x = size.width * (0.1 + (i % 4) * 0.25);
      final y = size.height * (0.1 + (i ~/ 4) * 0.8);
      _drawSmallStar(canvas, Offset(x, y), 3, symbolPaint);
    }
  }
  
  void _drawCornerDecoration(
    Canvas canvas,
    double x,
    double y,
    double size,
    Paint paint, {
    bool rotate = false,
    bool flipY = false,
  }) {
    canvas.save();
    canvas.translate(x, y);
    if (rotate) canvas.rotate(math.pi / 2);
    if (flipY) canvas.scale(1, -1);
    
    final path = Path();
    path.moveTo(0, 0);
    path.lineTo(size * 0.6, 0);
    path.quadraticBezierTo(size * 0.8, 0, size * 0.8, size * 0.2);
    path.lineTo(size * 0.8, size * 0.6);
    path.quadraticBezierTo(size * 0.8, size * 0.8, size, size * 0.8);
    path.lineTo(size, size);
    path.lineTo(0, size);
    path.close();
    
    canvas.drawPath(path, paint);
    canvas.restore();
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
  bool shouldRepaint(_MysticalBookPagePainter oldDelegate) =>
      oldDelegate.isDark != isDark || oldDelegate.pageTurnProgress != pageTurnProgress;
}

/// Answer text in ornate frame
class _AnswerTextFrame extends StatelessWidget {
  final String text;
  final bool isDark;

  const _AnswerTextFrame({
    required this.text,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0xFFD4AF37).withValues(alpha: 0.3),
          width: 2,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: GoogleFonts.cinzel(
          fontSize: 24, // Increased from 20 to 24 for better readability
          height: 1.8,
          color: Colors.black, // Pure black for maximum contrast on yellowish paper background
          fontWeight: FontWeight.w700, // Bolder font (increased from w600 to w700)
          letterSpacing: 1.0,
          shadows: [
            // Subtle shadow for depth without reducing readability
            Shadow(
              color: Colors.white.withValues(alpha: 0.3), // Light shadow for depth
              blurRadius: 2,
              offset: const Offset(1, 1),
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

/// Mystical styled action button
class _MysticalActionButton extends StatelessWidget {
  final IconData icon;
  final bool isActive;
  final VoidCallback onPressed;
  final String tooltip;

  const _MysticalActionButton({
    required this.icon,
    required this.isActive,
    required this.onPressed,
    required this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isActive
                ? const [
                    Color(0xFFFFD700),
                    Color(0xFFD4AF37),
                  ]
                : const [
                    Color(0xFFD4AF37),
                    Color(0xFFB8860B),
                  ],
          ),
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFD4AF37).withValues(alpha: 0.4),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Icon(
                icon,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
