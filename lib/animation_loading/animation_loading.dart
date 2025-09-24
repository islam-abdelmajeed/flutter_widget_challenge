import 'package:flutter/material.dart';

class AdvancedAnimationChain extends StatefulWidget {
  const AdvancedAnimationChain({super.key});

  @override
  State<AdvancedAnimationChain> createState() => _AdvancedAnimationChainState();
}

class _AdvancedAnimationChainState extends State<AdvancedAnimationChain> with TickerProviderStateMixin {
  late AnimationController _firstController;
  late Animation<double> _firstScaleAnimation;
  late Animation<double> _firstOpacityAnimation;

  late AnimationController _secondController;
  late Animation<double> _secondScaleAnimation;
  late Animation<double> _secondOpacityAnimation;

  late AnimationController _thirdController;
  late Animation<double> _thirdScaleAnimation;
  late Animation<double> _thirdOpacityAnimation;

  @override
  void initState() {
    super.initState();

    // 1) First Item
    _firstController = AnimationController(vsync: this, duration: const Duration(seconds: 1));

    _firstScaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _firstController,
        curve: const Interval(0.0, 0.7, curve: Curves.easeInOutBack),
      ),
    );

    _firstOpacityAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _firstController,
        curve: const Interval(0.7, 1.0, curve: Curves.easeIn),
      ),
    );

    // 2) Second Item
    _secondController = AnimationController(vsync: this, duration: const Duration(seconds: 1));

    _secondScaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _secondController,
        curve: const Interval(0.0, 0.7, curve: Curves.easeInOutBack),
      ),
    );

    _secondOpacityAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _secondController,
        curve: const Interval(0.7, 1.0, curve: Curves.easeIn),
      ),
    );

    // 3) Third Item
    _thirdController = AnimationController(vsync: this, duration: const Duration(seconds: 1));

    _thirdScaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _thirdController,
        curve: const Interval(0.0, 0.7, curve: Curves.easeInOutBack),
      ),
    );

    _thirdOpacityAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _thirdController,
        curve: const Interval(0.7, 1.0, curve: Curves.easeIn),
      ),
    );

    _firstScaleAnimation.addListener(() {
      if (_firstScaleAnimation.value >= 0.7) {
        _secondController.forward();
      }
    });

    _secondScaleAnimation.addListener(() {
      if (_secondScaleAnimation.value >= 0.7) {
        _thirdController.forward();
      }
    });

    _thirdOpacityAnimation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _firstController.reset();
        _secondController.reset();
        _thirdController.reset();
        _firstController.forward();
      }
    });

    // Start first animation
    _firstController.forward();
  }

  @override
  void dispose() {
    _firstController.dispose();
    _secondController.dispose();
    _thirdController.dispose();
    super.dispose();
  }

  Widget _loadingItem(AnimationController controller, Animation<double> scaleAnimation, Animation<double> opacityAnimation) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Opacity(
          opacity: opacityAnimation.value,
          child: Transform.scale(
            scale: scaleAnimation.value,
            child: CircleAvatar(radius: 20, backgroundColor: Colors.blue),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Loading Animation"),
        centerTitle: true,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _loadingItem(_firstController, _firstScaleAnimation, _firstOpacityAnimation),
            _loadingItem(_secondController, _secondScaleAnimation, _secondOpacityAnimation),
            _loadingItem(_thirdController, _thirdScaleAnimation, _thirdOpacityAnimation),
          ],
        ),
      ),
    );
  }
}
