import 'dart:ui';
import 'package:flutter/material.dart';

class Display extends StatefulWidget {
  final String displayText;
  final String resultText;

  const Display({
    Key? key,
    required this.displayText,
    required this.resultText,
  }) : super(key: key);

  @override
  State<Display> createState() => _DisplayState();
}

class _DisplayState extends State<Display> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );
  }

  @override
  void didUpdateWidget(Display oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.resultText != widget.resultText) {
      _animationController.forward().then((_) {
        _animationController.reverse();
      });
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isLandscape = screenSize.width > screenSize.height;

    // Calcula tamanho responsivo
    final displayHeight = isLandscape ? screenSize.height * 0.35 : screenSize.height * 0.22;
    final resultFontSize = _calculateFontSize(widget.resultText, screenSize);

    return Container(
      height: displayHeight,
      margin: EdgeInsets.symmetric(
        horizontal: screenSize.width * 0.04,
        vertical: screenSize.height * 0.015,
      ),
      decoration: BoxDecoration(
        // Gradiente premium
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.grey[900]!,
            Colors.grey[850]!,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.grey[700]!,
          width: 1,
        ),
        boxShadow: [
          // Sombra externa
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 16,
            offset: const Offset(0, 8),
            spreadRadius: 2,
          ),
          // Sombra superior (destaque sutil)
          BoxShadow(
            color: Colors.white.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 0.5, sigmaY: 0.5),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: screenSize.width * 0.06,
              vertical: screenSize.height * 0.015,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Display da operação
                Flexible(
                  flex: 1,
                  child: Container(
                    alignment: Alignment.centerRight,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      reverse: true,
                      child: Text(
                        widget.displayText.isEmpty ? '' : widget.displayText,
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[400],
                          fontWeight: FontWeight.w400,
                          letterSpacing: 0.5,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ),
                // Divisor
                if (widget.displayText.isNotEmpty)
                  Container(
                    height: 1,
                    margin: EdgeInsets.symmetric(vertical: screenSize.height * 0.008),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.grey[700]!.withOpacity(0),
                          Colors.grey[600]!.withOpacity(0.5),
                          Colors.grey[700]!.withOpacity(0),
                        ],
                      ),
                    ),
                  ),
                // Display do resultado com animação
                Flexible(
                  flex: 2,
                  child: ScaleTransition(
                    scale: _scaleAnimation,
                    child: Container(
                      alignment: Alignment.centerRight,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        reverse: true,
                        child: ShaderMask(
                          shaderCallback: (bounds) => LinearGradient(
                            colors: [
                              Colors.white.withOpacity(0.7),
                              Colors.white,
                            ],
                          ).createShader(bounds),
                          child: Text(
                            widget.resultText.isEmpty ? '0' : widget.resultText,
                            style: TextStyle(
                              fontSize: resultFontSize,
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -1,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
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

  /// Calcula tamanho da fonte dinamicamente baseado no comprimento do texto
  double _calculateFontSize(String text, Size screenSize) {
    double baseSize = screenSize.width > screenSize.height ? 42 : 48;

    if (text.length > 12) {
      return baseSize * 0.7;
    } else if (text.length > 8) {
      return baseSize * 0.85;
    }
    return baseSize;
  }
}

