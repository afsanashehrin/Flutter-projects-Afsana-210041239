import 'package:flutter/material.dart';

class OnboardingAnimationScreen extends StatefulWidget {
  const OnboardingAnimationScreen({Key? key}) : super(key: key);

  @override
  _OnboardingAnimationScreenState createState() => _OnboardingAnimationScreenState();
}

class _OnboardingAnimationScreenState extends State<OnboardingAnimationScreen> 
    with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  
  // Animation controllers
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;
  
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  
  late AnimationController _fadeRotateController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _rotateAnimation;

  @override
  void initState() {
    super.initState();
    
    // Initialize animation controllers
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true); // This makes it continuously pulse
    
    _fadeRotateController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    
    // Initialize animations
    _slideAnimation = Tween<Offset>(
      begin: const Offset(1.5, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutBack,
    ));
    
    // Pulse animation - goes from normal size to bigger and back
    _pulseAnimation = Tween<double>(
      begin: 1.0,  // Normal size
      end: 1.3,    // 30% bigger
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeRotateController,
      curve: Curves.easeIn,
    ));
    
    _rotateAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0, // One full rotation (360 degrees)
    ).animate(CurvedAnimation(
      parent: _fadeRotateController,
      curve: Curves.easeOut,
    ));
    
    // Start first animation
    _slideController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _slideController.dispose();
    _pulseController.dispose();
    _fadeRotateController.dispose();
    super.dispose();
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
    
    // Stop all animations first
    _slideController.stop();
    _pulseController.stop();
    _fadeRotateController.stop();
    
    // Reset and start appropriate animation
    switch (page) {
      case 0:
        _slideController.reset();
        _slideController.forward();
        break;
      case 1:
        _pulseController.repeat(reverse: true); // Start continuous pulsing
        break;
      case 2:
        _fadeRotateController.reset();
        _fadeRotateController.forward();
        break;
    }
  }

  void _navigateToChat() {
    Navigator.pushReplacementNamed(context, '/chat');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: _onPageChanged,
                children: [
                  // Page 1: Slide Animation
                  _buildSlidePage(),
                  
                  // Page 2: Pulse Animation (Bigger & Smaller)
                  _buildPulsePage(),
                  
                  // Page 3: Fade + Rotate Animation
                  _buildFadeRotatePage(),
                ],
              ),
            ),
            // Page indicators
            _buildPageIndicator(),
            // Continue button
            _buildContinueButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildSlidePage() {
    return SlideTransition(
      position: _slideAnimation,
      child: _buildOnboardingPage(
        image: 'assets/images/onboard1.png',
      ),
    );
  }

  Widget _buildPulsePage() {
    return ScaleTransition(
      scale: _pulseAnimation,
      child: _buildOnboardingPage(
        image: 'assets/images/onboard2.png',
      ),
    );
  }

  Widget _buildFadeRotatePage() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: RotationTransition(
        turns: _rotateAnimation,
        child: _buildOnboardingPage(
          image: 'assets/images/onboard3.png',
        ),
      ),
    );
  }

  Widget _buildOnboardingPage({
    required String image,
  }) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      child: Center(
        child: Container(
          height: 500,
          width: 500,
          child: Image.asset(
            image,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }

  Widget _buildPageIndicator() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          3,
          (index) => Container(
            margin: const EdgeInsets.symmetric(horizontal: 6),
            width: _currentPage == index ? 20 : 8,
            height: 8,
            decoration: BoxDecoration(
              borderRadius: _currentPage == index 
                  ? BorderRadius.circular(4) 
                  : null,
              shape: _currentPage == index ? BoxShape.rectangle : BoxShape.circle,
              color: _currentPage == index ? Colors.blue : Colors.grey.shade300,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContinueButton() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            if (_currentPage == 2) {
              _navigateToChat();
            } else {
              _pageController.nextPage(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
              );
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
          ),
          child: Text(
            _currentPage == 2 ? 'Get Started' : 'Continue',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}