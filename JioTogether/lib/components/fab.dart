import 'package:flutter/material.dart';

class RotatingButton extends StatefulWidget {
  // Add an action
  final void Function() action;
  final bool isModalVisible;

  const RotatingButton({
    super.key,
    required this.action,
    required this.isModalVisible,
  });

  @override
  _RotatingButtonState createState() => _RotatingButtonState();
}

class _RotatingButtonState extends State<RotatingButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(_animationController);

    if (widget.isModalVisible) {
      _animationController.forward();
    }
  }

  @override
  void didUpdateWidget(RotatingButton oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Update animation when isModalVisible changes from outside
    if (widget.isModalVisible && !_animationController.isCompleted) {
      _animationController.forward();
    } else if (!widget.isModalVisible && _animationController.isCompleted) {
      _animationController.reverse();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (_animationController.isCompleted) {
          _animationController.reverse();
          widget.action();
        } else {
          _animationController.forward();
          widget.action();
        }
      },
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          return Transform.rotate(
            angle: _animation.value * 0.25 * 3.14159,
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 10,
                    spreadRadius: 1,
                  ),
                ],
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: Icon(
                Icons.add,
                size: 30,
                color: const Color(0xFFFF3F25),
              ),
            ),
          );
        },
      ),
    );
  }
}
