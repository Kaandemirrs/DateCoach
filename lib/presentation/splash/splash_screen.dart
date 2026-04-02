import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0E0C20),
              Color(0xFF252147),
            ],
          ),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        center: const Alignment(0.8, -0.8),
                        radius: 1.1,
                        colors: [
                          const Color(0x26FF6A9F),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        center: const Alignment(-0.8, 0.9),
                        radius: 1.2,
                        colors: [
                          const Color(0x1AD2C976),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _LogoCluster(),
                    const SizedBox(height: 32),
                    Text(
                      'DateCoach',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.8,
                        color: const Color(0xFFE7E2FF),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'YOUR AI DATING ASSISTANT',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 2.5,
                        color: const Color(0xFFABA6D5),
                      ),
                    ),
                  ],
                ),
                const _BottomProgress(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LogoCluster extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 112,
      height: 112,
      decoration: BoxDecoration(
        color: const Color(0xFF191633),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withOpacity(0.6),
            blurRadius: 40,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: Center(
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF252147),
                    Color(0xFF0E0C20),
                  ],
                ),
              ),
            ),
            Icon(
              Icons.favorite,
              size: 42,
              color: Colors.white.withOpacity(0.9),
            ),
            Positioned(
              bottom: -4,
              right: -4,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF6A9F),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(0xFF191633),
                    width: 4,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFF6A9F).withOpacity(0.5),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.chat_bubble,
                  size: 18,
                  color: Color(0xFF470021),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomProgress extends StatelessWidget {
  const _BottomProgress();

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 56,
      left: 0,
      right: 0,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _Dot(
                color: const Color(0xFFD2C976),
                opacity: 1,
              ),
              const SizedBox(width: 8),
              _Dot(
                color: const Color(0xFFD2C976),
                opacity: 0.4,
              ),
              const SizedBox(width: 8),
              _Dot(
                color: const Color(0xFFD2C976),
                opacity: 0.2,
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            width: 180,
            height: 3,
            decoration: BoxDecoration(
              color: const Color(0xFF252147),
              borderRadius: BorderRadius.circular(99),
            ),
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: 0.3,
              child: Container(
                height: 3,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF6A9F),
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
          Container(
            width: 110,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.18),
              borderRadius: BorderRadius.circular(99),
            ),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  final Color color;
  final double opacity;

  const _Dot({
    required this.color,
    required this.opacity,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: color.withOpacity(opacity),
        shape: BoxShape.circle,
      ),
    );
  }
}
