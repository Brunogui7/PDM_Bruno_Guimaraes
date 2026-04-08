import 'package:flutter/material.dart';

enum SpecialButtonType { clear, delete, equals }

class SpecialButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final SpecialButtonType type;
  final String? secondaryLabel;

  const SpecialButton({
    Key? key,
    required this.label,
    required this.onPressed,
    required this.type,
    this.secondaryLabel,
  }) : super(key: key);

  @override
  State<SpecialButton> createState() => _SpecialButtonState();
}

class _SpecialButtonState extends State<SpecialButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scale;
  late Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );

    _scale = Tween<double>(begin: 1.0, end: 0.92).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _opacity = Tween<double>(begin: 1.0, end: 0.75).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    _animationController.forward();
  }

  void _handleTapUp(TapUpDetails details) {
    _animationController.reverse();
    widget.onPressed();
  }

  void _handleTapCancel() {
    _animationController.reverse();
  }

  Color _getBackgroundColor() {
    switch (widget.type) {
      case SpecialButtonType.clear:
        return Colors.red[600]!;
      case SpecialButtonType.delete:
        return Colors.amber[600]!;
      case SpecialButtonType.equals:
        return Colors.green[600]!;
    }
  }

  Color _getShadowColor() {
    switch (widget.type) {
      case SpecialButtonType.clear:
        return Colors.red[900]!;
      case SpecialButtonType.delete:
        return Colors.amber[900]!;
      case SpecialButtonType.equals:
        return Colors.green[900]!;
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final backgroundColor = _getBackgroundColor();

    return Expanded(
      child: GestureDetector(
        onTapDown: _handleTapDown,
        onTapUp: _handleTapUp,
        onTapCancel: _handleTapCancel,
        child: ScaleTransition(
          scale: _scale,
          child: FadeTransition(
            opacity: _opacity,
            child: Container(
              margin: EdgeInsets.all(screenSize.width * 0.01),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    backgroundColor,
                    Color.lerp(backgroundColor, Colors.black, 0.2) ?? backgroundColor,
                  ],
                ),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  // Sombra principal
                  BoxShadow(
                    color: _getShadowColor().withOpacity(0.5),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                    spreadRadius: 1,
                  ),
                  // Destaque superior
                  BoxShadow(
                    color: Colors.white.withOpacity(0.15),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
                border: Border.all(
                  color: Colors.white.withOpacity(0.1),
                  width: 1,
                ),
              ),
              child: Center(
                child: Text(
                  widget.label,
                  style: TextStyle(
                    fontSize: screenSize.width > 600 ? 22 : 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: 0.5,
                    shadows: [
                      Shadow(
                        color: Colors.black.withOpacity(0.3),
                        offset: const Offset(0, 2),
                        blurRadius: 4,
                      ),
                    ],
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
