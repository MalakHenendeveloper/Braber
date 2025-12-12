import 'package:flutter/material.dart';
import 'package:braber/Core/Theme/AppTheme.dart';

/// زر متحرك مع حالات مختلفة (Normal, Loading, Success, Error)
class AnimatedButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isSuccess;
  final bool isError;
  final IconData? icon;
  final double? width;
  final double height;

  const AnimatedButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isSuccess = false,
    this.isError = false,
    this.icon,
    this.width,
    this.height = 55,
  });

  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppTheme.fastAnimation,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  BoxDecoration _getDecoration() {
    if (widget.isSuccess) {
      return BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF4caf50), Color(0xFF66bb6a)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: AppTheme.buttonRadius,
        boxShadow: AppTheme.buttonShadow,
      );
    } else if (widget.isError) {
      return BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFf44336), Color(0xFFe57373)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: AppTheme.buttonRadius,
        boxShadow: AppTheme.buttonShadow,
      );
    }
    return AppTheme.buttonDecoration;
  }

  Widget _getButtonContent() {
    if (widget.isLoading) {
      return const SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(
          color: Colors.white,
          strokeWidth: 2.5,
        ),
      );
    } else if (widget.isSuccess) {
      return const Icon(
        Icons.check_circle,
        color: Colors.white,
        size: 26,
      );
    } else if (widget.isError) {
      return const Icon(
        Icons.error_outline,
        color: Colors.white,
        size: 26,
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.icon != null) ...[
          Icon(widget.icon, color: Colors.white, size: 22),
          const SizedBox(width: 8),
        ],
        Text(
          widget.text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        if (!widget.isLoading && widget.onPressed != null) {
          _controller.forward();
        }
      },
      onTapUp: (_) {
        if (!widget.isLoading && widget.onPressed != null) {
          _controller.reverse();
          widget.onPressed!();
        }
      },
      onTapCancel: () {
        if (!widget.isLoading) {
          _controller.reverse();
        }
      },
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          width: widget.width,
          height: widget.height,
          decoration: _getDecoration(),
          alignment: Alignment.center,
          child: AnimatedSwitcher(
            duration: AppTheme.normalAnimation,
            transitionBuilder: (child, animation) {
              return FadeTransition(
                opacity: animation,
                child: ScaleTransition(
                  scale: animation,
                  child: child,
                ),
              );
            },
            child: _getButtonContent(),
          ),
        ),
      ),
    );
  }
}
