import 'package:flutter/material.dart';
import '../../ui/components/animated_robot_face.dart';
import '../../ui/components/hiar_kit.dart';
import '../../ui/theme/hiar_colors.dart';
import '../../ui/theme/hiar_tokens.dart';

class SplashScreen extends StatelessWidget {
  final VoidCallback onStart;

  const SplashScreen({super.key, required this.onStart});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onStart,
        child: Container(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(0.0, -0.06),
              radius: 1.15,
              colors: [
                Color(0xFFFFFFFF),
                Color(0xFFF7FBFE),
                Color(0xFFEAF4FB),
              ],
              stops: [0.0, 0.55, 1.0],
            ),
          ),
          child: SafeArea(
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Séquence logo HIAR plein écran : neutre → curieux → sourire enthousiaste
                LayoutBuilder(
                  builder: (context, constraints) {
                    const double faceAspect = 1.34;
                    final double availW = constraints.maxWidth * 0.96;
                    final double availH = constraints.maxHeight * 0.95;
                    double faceW = availW;
                    double faceH = faceW / faceAspect;
                    if (faceH > availH) {
                      faceH = availH;
                      faceW = faceH * faceAspect;
                    }
                    return Center(
                      child: AnimatedRobotFace(
                        playIntroSequence: true,
                        width: faceW,
                        height: faceH,
                      ),
                    );
                  },
                ),
                // Seul texte conservé : bouton flottant « Commencer » en bas à droite
                Align(
                  alignment: Alignment.bottomRight,
                  child: Padding(
                    padding: const EdgeInsets.only(
                      right: HiarSpace.xl,
                      bottom: HiarSpace.xl,
                    ),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: HiarRadius.pillAll,
                        boxShadow: [
                          BoxShadow(
                            color: HiarColors.shadow.withOpacity(0.24),
                            blurRadius: 18,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: HiarButton.primary(
                        label: "Commencer",
                        icon: Icons.touch_app_rounded,
                        onPressed: onStart,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
