import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;
import 'dart:ui';

class CatchMeMovieScreen extends StatefulWidget {
  const CatchMeMovieScreen({Key? key}) : super(key: key);

  @override
  State<CatchMeMovieScreen> createState() => _CatchMeMovieScreenState();
}

class _CatchMeMovieScreenState extends State<CatchMeMovieScreen>
    with TickerProviderStateMixin {
  late ScrollController _scrollController;
  late AnimationController _planeController;
  late AnimationController _typewriterController;
  late AnimationController _checkController;
  late AnimationController _silhouetteController;
  late AnimationController _pulseController;
  late AnimationController _moneyController;
  late AnimationController _badgeController;
  double _scrollOffset = 0.0;
  bool _isBookmarked = false;
  int _selectedTab = 0;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()
      ..addListener(() {
        setState(() {
          _scrollOffset = _scrollController.offset;
        });
      });

    _planeController = AnimationController(
      duration: const Duration(seconds: 6),
      vsync: this,
    )..repeat();

    _typewriterController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..forward();

    _checkController = AnimationController(
      duration: const Duration(seconds: 12),
      vsync: this,
    )..repeat();

    _silhouetteController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _pulseController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _moneyController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat();

    _badgeController = AnimationController(
      duration: const Duration(seconds: 5),
      vsync: this,
    )..repeat(reverse: true);

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _planeController.dispose();
    _typewriterController.dispose();
    _checkController.dispose();
    _silhouetteController.dispose();
    _pulseController.dispose();
    _moneyController.dispose();
    _badgeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1a1a2e),
      body: Stack(
        children: [
          // Enhanced Retro geometric pattern background
          CustomPaint(
            size: Size.infinite,
            painter: _RetroPatternPainter(_scrollOffset),
          ),

          // Multiple flying planes animation
          for (int i = 0; i < 3; i++)
            AnimatedBuilder(
              animation: _planeController,
              builder: (context, child) {
                return Positioned(
                  top: 80 + i * 60 + math.sin(_planeController.value * 2 * math.pi + i) * 40,
                  left: MediaQuery.of(context).size.width * (_planeController.value + i * 0.3) - 100,
                  child: Transform.rotate(
                    angle: -0.2 + i * 0.1,
                    child: Icon(
                      Icons.airplanemode_active,
                      color: [Colors.blue.shade700, Colors.red.shade600, Colors.green.shade600][i].withOpacity(0.8),
                      size: 35 + i * 10,
                    ),
                  ),
                );
              },
            ),

          // Floating money animation
          AnimatedBuilder(
            animation: _moneyController,
            builder: (context, child) {
              return Positioned(
                top: 180,
                right: 20 + math.cos(_moneyController.value * 2 * math.pi) * 25,
                child: Transform.rotate(
                  angle: _moneyController.value * 2 * math.pi,
                  child: Container(
                    width: 100,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      gradient: LinearGradient(
                        colors: [
                          Colors.green.shade300.withOpacity(0.8),
                          Colors.green.shade600.withOpacity(0.8),
                        ],
                      ),
                      border: Border.all(
                        color: Colors.green.shade800,
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.green.withOpacity(0.5),
                          blurRadius: 15,
                          spreadRadius: 3,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        '\$2.5M',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          shadows: [
                            Shadow(
                              blurRadius: 5,
                              color: Colors.black.withOpacity(0.5),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),

          // Floating profession badges
          AnimatedBuilder(
            animation: _badgeController,
            builder: (context, child) {
              return Positioned(
                top: 280,
                left: 20 + math.sin(_badgeController.value * 2 * math.pi) * 15,
                child: Transform.rotate(
                  angle: _badgeController.value * 0.5,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade700.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white, width: 1),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withOpacity(0.6),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.flight, color: Colors.white, size: 16),
                        SizedBox(width: 4),
                        Text(
                          'PILOT',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),

          // Doctor badge
          AnimatedBuilder(
            animation: _badgeController,
            builder: (context, child) {
              return Positioned(
                top: 340,
                right: 30 + math.cos(_badgeController.value * 2 * math.pi + 1) * 20,
                child: Transform.rotate(
                  angle: -_badgeController.value * 0.3,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.red.shade600.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white, width: 1),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.red.withOpacity(0.6),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.medical_services, color: Colors.white, size: 16),
                        SizedBox(width: 4),
                        Text(
                          'DOCTOR',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),

          CustomScrollView(
            controller: _scrollController,
            slivers: [
              SliverAppBar(
                expandedHeight: 550.0,
                pinned: true,
                backgroundColor: Colors.transparent,
                leading: IconButton(
                  icon: Icon(
                    Icons.arrow_back_ios_new, // or Icons.arrow_back
                    color: Colors.white, // 👈 your custom color
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Enhanced Retro gradient background
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              const Color(0xFF1565C0),
                              const Color(0xFF2E7D32),
                              const Color(0xFFFF6F00),
                              const Color(0xFFC62828),
                            ],
                            stops: const [0.0, 0.4, 0.7, 1.0],
                          ),
                        ),
                      ),

                      // Enhanced Animated silhouettes
                      AnimatedBuilder(
                        animation: _silhouetteController,
                        builder: (context, child) {
                          return CustomPaint(
                            size: Size.infinite,
                            painter: _SilhouettePainter(
                              _silhouetteController.value,
                              _scrollOffset,
                            ),
                          );
                        },
                      ),

                      // Enhanced Title with typewriter effect
                      Positioned(
                        bottom: 120,
                        left: 30,
                        right: 30,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AnimatedBuilder(
                              animation: _typewriterController,
                              builder: (context, child) {
                                final text = 'CATCH ME IF YOU CAN';
                                final count = (_typewriterController.value * text.length).round();
                                return Row(
                                  children: [
                                    Text(
                                      text.substring(0, count),
                                      style: TextStyle(
                                        fontSize: 42,
                                        fontWeight: FontWeight.w900,
                                        color: Colors.white,
                                        letterSpacing: 3,
                                        shadows: [
                                          Shadow(
                                            blurRadius: 15,
                                            color: Colors.black.withOpacity(0.8),
                                            offset: const Offset(4, 4),
                                          ),
                                          Shadow(
                                            blurRadius: 25,
                                            color: Colors.blue.withOpacity(0.4),
                                            offset: const Offset(-3, -3),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (count < text.length)
                                      AnimatedBuilder(
                                        animation: _pulseController,
                                        builder: (context, child) {
                                          return Opacity(
                                            opacity: _pulseController.value,
                                            child: Container(
                                              width: 4,
                                              height: 42,
                                              color: Colors.white,
                                              margin: const EdgeInsets.only(left: 4),
                                            ),
                                          );
                                        },
                                      ),
                                  ],
                                );
                              },
                            ),
                            const SizedBox(height: 15),
                            AnimatedBuilder(
                              animation: _pulseController,
                              builder: (context, child) {
                                return Text(
                                  'The true story of a real fake',
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.white.withOpacity(0.9 + _pulseController.value * 0.1),
                                    fontStyle: FontStyle.italic,
                                    letterSpacing: 1.5,
                                    shadows: [
                                      Shadow(
                                        blurRadius: 8,
                                        color: Colors.black.withOpacity(0.6),
                                        offset: const Offset(2, 2),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),

                      // Enhanced Retro badges
                      Positioned(
                        top: 70,
                        right: 20,
                        child: AnimatedBuilder(
                          animation: _pulseController,
                          builder: (context, child) {
                            return Transform.rotate(
                              angle: 0.1,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.red.shade600,
                                      Colors.red.shade800,
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(25),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.red.withOpacity(0.5),
                                      blurRadius: 15,
                                      offset: const Offset(3, 3),
                                    ),
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.3),
                                      blurRadius: 5,
                                      offset: const Offset(2, 2),
                                    ),
                                  ],
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 1,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Icon(Icons.verified, color: Colors.white, size: 16),
                                    SizedBox(width: 6),
                                    Text(
                                      'TRUE STORY',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                        letterSpacing: 1.2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      // Additional badge
                      Positioned(
                        top: 130,
                        right: 20,
                        child: AnimatedBuilder(
                          animation: _pulseController,
                          builder: (context, child) {
                            return Transform.rotate(
                              angle: -0.05,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.amber.shade600,
                                      Colors.orange.shade600,
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.orange.withOpacity(0.5),
                                      blurRadius: 10,
                                      offset: const Offset(2, 2),
                                    ),
                                  ],
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 1,
                                  ),
                                ),
                                child: Text(
                                  '1960s ERA',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      // Enhanced Play button with retro TV style
                      Positioned(
                        bottom: 40,
                        right: 30,
                        child: GestureDetector(
                          onTap: () {},
                          child: AnimatedBuilder(
                            animation: _pulseController,
                            builder: (context, child) {
                              return Container(
                                width: 90 + _pulseController.value * 10,
                                height: 90 + _pulseController.value * 10,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: RadialGradient(
                                    colors: [
                                      Colors.orange.shade400,
                                      Colors.orange.shade600,
                                      Colors.orange.shade800,
                                    ],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.orange.withOpacity(0.6),
                                      blurRadius: 30,
                                      spreadRadius: 5,
                                    ),
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.3),
                                      blurRadius: 10,
                                      offset: const Offset(4, 4),
                                    ),
                                  ],
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 3,
                                  ),
                                ),
                                child: Icon(
                                  Icons.play_arrow,
                                  color: Colors.white,
                                  size: 50,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: Container(
                  color: const Color(0xFF1a1a2e),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Enhanced Retro tab selector
                      Container(
                        margin: const EdgeInsets.all(20),
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                            BoxShadow(
                              color: Colors.white.withOpacity(0.1),
                              blurRadius: 5,
                              offset: const Offset(0, -2),
                            ),
                          ],
                          border: Border.all(
                            color: Colors.white.withOpacity(0.2),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            _buildEnhancedTabButton('STORY', 0, Icons.description),
                            _buildEnhancedTabButton('CAST', 1, Icons.people),
                            _buildEnhancedTabButton('FACTS', 2, Icons.lightbulb),
                            _buildEnhancedTabButton('QUOTES', 3, Icons.format_quote),
                          ],
                        ),
                      ),

                      // Enhanced Quick stats with retro cards
                      Container(
                        height: 140,
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          children: [
                            _buildEnhancedRetroCard('141', 'Minutes', Colors.blue, Icons.timer),
                            _buildEnhancedRetroCard('8.1', 'IMDb', Colors.orange, Icons.star),
                            _buildEnhancedRetroCard('2002', 'Year', Colors.green, Icons.calendar_today),
                            _buildEnhancedRetroCard('96%', 'Fresh', Colors.red, Icons.favorite),
                            _buildEnhancedRetroCard('26', 'Countries', Colors.purple, Icons.public),
                            _buildEnhancedRetroCard('4', 'Identities', Colors.amber, Icons.person),
                          ],
                        ),
                      ),

                      // Enhanced Synopsis with vintage paper style
                      Container(
                        margin: const EdgeInsets.all(20),
                        padding: const EdgeInsets.all(30),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.4),
                              blurRadius: 25,
                              offset: const Offset(0, 10),
                            ),
                          ],
                          border: Border.all(
                            color: Colors.white.withOpacity(0.1),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 5,
                                  height: 35,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [Colors.blue, Colors.green],
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                    ),
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const Text(
                                  'THE GREATEST CON IN HISTORY',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 25),
                            Text(
                              'Before his 19th birthday, Frank Abagnale Jr. successfully conned millions of dollars\' worth of checks as a Pan Am pilot, a doctor, and a legal prosecutor. A seasoned FBI agent pursues the young con artist across 26 countries in one of the most extraordinary true stories ever told. The film masterfully blends comedy, drama, and suspense in this cat-and-mouse chase that spans continents and identities.',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white.withOpacity(0.9),
                                height: 1.8,
                                letterSpacing: 0.5,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const SizedBox(height: 25),
                            // Enhanced Fun facts ticker
                            Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.amber.withOpacity(0.2),
                                    Colors.orange.withOpacity(0.1),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  color: Colors.amber.withOpacity(0.3),
                                  width: 2,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.lightbulb_outline,
                                    color: Colors.amber.shade300,
                                    size: 28,
                                  ),
                                  const SizedBox(width: 15),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'UNBELIEVABLE FACT:',
                                          style: TextStyle(
                                            color: Colors.amber.shade300,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14,
                                            letterSpacing: 1,
                                          ),
                                        ),
                                        SizedBox(height: 4),
                                        Text(
                                          'Frank successfully impersonated an airline pilot, doctor, lawyer, and professor – all before turning 21 years old!',
                                          style: TextStyle(
                                            color: Colors.white.withOpacity(0.9),
                                            fontSize: 15,
                                            height: 1.4,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Enhanced Cast with playing cards style
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildEnhancedSectionTitle('LEGENDARY CAST'),
                            const SizedBox(height: 25),
                            Row(
                              children: [
                                Expanded(
                                  child: _buildEnhancedMainCastCard(
                                    'Leonardo DiCaprio',
                                    'Frank Abagnale Jr.',
                                    Colors.blue,
                                    '🎭',
                                    'The Young Con Artist',
                                  ),
                                ),
                                const SizedBox(width: 20),
                                Expanded(
                                  child: _buildEnhancedMainCastCard(
                                    'Tom Hanks',
                                    'Carl Hanratty',
                                    Colors.red,
                                    '🕵️',
                                    'The FBI Agent',
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            SizedBox(
                              height: 130,
                              child: ListView(
                                scrollDirection: Axis.horizontal,
                                children: [
                                  _buildEnhancedSupportingCast('Christopher Walken', 'Frank Abagnale Sr.', Icons.business_center),
                                  _buildEnhancedSupportingCast('Amy Adams', 'Brenda Strong', Icons.favorite),
                                  _buildEnhancedSupportingCast('Martin Sheen', 'Roger Strong', Icons.work),
                                  _buildEnhancedSupportingCast('Nathalie Baye', 'Paula Abagnale', Icons.family_restroom),
                                  _buildEnhancedSupportingCast('James Brolin', 'Jack Barnes', Icons.security),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Enhanced Director spotlight
                      Container(
                        margin: const EdgeInsets.all(20),
                        padding: const EdgeInsets.all(25),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.indigo.withOpacity(0.3),
                              Colors.blue.withOpacity(0.2),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.indigo.withOpacity(0.4),
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.indigo.withOpacity(0.2),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 90,
                              height: 90,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.indigo.shade400,
                                    Colors.indigo.shade600,
                                    Colors.indigo.shade800,
                                  ],
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.indigo.withOpacity(0.5),
                                    blurRadius: 20,
                                    spreadRadius: 3,
                                  ),
                                ],
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                              child: const Icon(
                                Icons.movie_filter,
                                color: Colors.white,
                                size: 45,
                              ),
                            ),
                            const SizedBox(width: 25),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'STEVEN SPIELBERG',
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      letterSpacing: 1.5,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'Master Director & Producer',
                                    style: TextStyle(
                                      color: Colors.indigo.shade300,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    '"One of the most entertaining true stories ever brought to screen - a perfect blend of comedy, drama, and suspense that keeps you guessing until the very end."',
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.9),
                                      fontSize: 14,
                                      fontStyle: FontStyle.italic,
                                      height: 1.6,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Enhanced Retro trivia cards
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildEnhancedSectionTitle('BEHIND THE SCENES MAGIC'),
                            const SizedBox(height: 25),
                            _buildEnhancedTriviaCard(
                              'The Real Frank Cameo',
                              'Frank Abagnale Jr. himself appears in the film as the French police officer who arrests Leonardo DiCaprio\'s character!',
                              Icons.person_pin,
                              Colors.green,
                            ),
                            _buildEnhancedTriviaCard(
                              'Method Acting Mastery',
                              'Leonardo DiCaprio spent weeks with the real Frank Abagnale to perfect his mannerisms and charm.',
                              Icons.theater_comedy,
                              Colors.purple,
                            ),
                            _buildEnhancedTriviaCard(
                              'Box Office Smash',
                              'The film earned over \$352 million worldwide against a \$52 million budget, becoming a massive critical and commercial success.',
                              Icons.attach_money,
                              Colors.orange,
                            ),
                            _buildEnhancedTriviaCard(
                              'Award Recognition',
                              'Nominated for 2 Academy Awards and won several other prestigious film awards for its screenplay and performances.',
                              Icons.emoji_events,
                              Colors.amber,
                            ),
                          ],
                        ),
                      ),

                      // New Quotes Section
                      Container(
                        margin: const EdgeInsets.all(20),
                        padding: const EdgeInsets.all(25),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.red.withOpacity(0.2),
                              Colors.orange.withOpacity(0.1),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.red.withOpacity(0.3),
                            width: 2,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildEnhancedSectionTitle('MEMORABLE QUOTES'),
                            const SizedBox(height: 20),
                            _buildQuoteCard(
                              '"Why did the FBI stick with you? Because I never stopped."',
                              '- Frank Abagnale Jr.',
                              Icons.format_quote,
                            ),
                            _buildQuoteCard(
                              '"I\'m not the FBI. I\'m just a guy who\'s looking for another guy."',
                              '- Carl Hanratty',
                              Icons.search,
                            ),
                            _buildQuoteCard(
                              '"Two little mice fell in a bucket of cream..."',
                              '- Frank Abagnale Sr.',
                              Icons.lightbulb_outline,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 120),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Enhanced Bottom bar with retro style
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.95),
                    Colors.black.withOpacity(0.8),
                  ],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.6),
                    blurRadius: 40,
                    offset: const Offset(0, -15),
                  ),
                ],
                border: Border.all(
                  color: Colors.white.withOpacity(0.1),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 65,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.blue.shade600,
                            Colors.green.shade600,
                            Colors.blue.shade800,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(35),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.withOpacity(0.5),
                            blurRadius: 25,
                            spreadRadius: 3,
                          ),
                          BoxShadow(
                            color: Colors.green.withOpacity(0.3),
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                          BoxShadow(
                            color: Colors.black.withOpacity(0.4),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(35),
                          onTap: () {},
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.play_circle_filled,
                                  color: Colors.white,
                                  size: 32,
                                ),
                                const SizedBox(width: 12),
                                const Text(
                                  'START THE CHASE',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _isBookmarked = !_isBookmarked;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 500),
                      width: 65,
                      height: 65,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: _isBookmarked
                            ? LinearGradient(
                          colors: [Colors.red.shade600, Colors.red.shade800],
                        )
                            : LinearGradient(
                          colors: [
                            Colors.white.withOpacity(0.2),
                            Colors.white.withOpacity(0.1),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: _isBookmarked
                                ? Colors.red.withOpacity(0.5)
                                : Colors.black.withOpacity(0.4),
                            blurRadius: 20,
                            spreadRadius: 3,
                          ),
                        ],
                        border: Border.all(
                          color: _isBookmarked
                              ? Colors.red.shade300
                              : Colors.white.withOpacity(0.3),
                          width: 2,
                        ),
                      ),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 400),
                        child: _isBookmarked
                            ? Icon(
                          Icons.bookmark,
                          color: Colors.white,
                          size: 32,
                          key: ValueKey('bookmarked'),
                        )
                            : Icon(
                          Icons.bookmark_border,
                          color: Colors.white.withOpacity(0.8),
                          size: 32,
                          key: ValueKey('not_bookmarked'),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnhancedTabButton(String label, int index, IconData icon) {
    bool isSelected = _selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedTab = index;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
          decoration: BoxDecoration(
            gradient: isSelected
                ? LinearGradient(
              colors: [
                Colors.blue.shade600,
                Colors.green.shade600,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            )
                : null,
            borderRadius: BorderRadius.circular(15),
            boxShadow: isSelected
                ? [
              BoxShadow(
                color: Colors.blue.withOpacity(0.4),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: isSelected ? Colors.white : Colors.white.withOpacity(0.6),
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.white.withOpacity(0.6),
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEnhancedRetroCard(String value, String label, Color color, IconData icon) {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) {
        return Container(
          width: 130,
          margin: const EdgeInsets.only(right: 18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                color.withOpacity(0.3),
                color.withOpacity(0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: color.withOpacity(0.5),
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                  icon,
                  color: color.withOpacity(0.9 + _pulseController.value * 0.1),
                  size: 36
              ),
              const SizedBox(height: 12),
              Text(
                value,
                style: TextStyle(
                  color: color,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      blurRadius: 5,
                      color: Colors.black.withOpacity(0.3),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEnhancedSectionTitle(String title) {
    return Row(
      children: [
        Container(
          width: 6,
          height: 30,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.orange, Colors.red, Colors.purple],
            ),
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildEnhancedMainCastCard(String name, String character, Color color, String emoji, String role) {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.withOpacity(0.2),
            color.withOpacity(0.05),
            Colors.transparent,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: color.withOpacity(0.4),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            emoji,
            style: const TextStyle(
              fontSize: 50,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            name,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            character,
            style: TextStyle(
              fontSize: 16,
              color: color,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            role,
            style: TextStyle(
              fontSize: 13,
              color: Colors.white.withOpacity(0.7),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildEnhancedSupportingCast(String name, String character, IconData icon) {
    return Container(
      width: 170,
      margin: const EdgeInsets.only(right: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.08),
            Colors.white.withOpacity(0.02),
          ],
        ),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: Colors.white.withOpacity(0.15),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: Colors.white.withOpacity(0.7),
            size: 35,
          ),
          const SizedBox(height: 10),
          Text(
            name,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 5),
          Text(
            character,
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withOpacity(0.7),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildEnhancedTriviaCard(String title, String text, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.withOpacity(0.15),
            color.withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.2),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: color,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  text,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuoteCard(String quote, String author, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.08),
            Colors.white.withOpacity(0.02),
          ],
        ),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: Colors.red.withOpacity(0.7),
            size: 24,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  quote,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 16,
                    fontStyle: FontStyle.italic,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  author,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Custom Painters
class _RetroPatternPainter extends CustomPainter {
  final double scrollOffset;

  _RetroPatternPainter(this.scrollOffset);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF1a1a2e)
      ..style = PaintingStyle.fill;

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);

    // Draw enhanced retro geometric pattern
    final patternPaint = Paint()
      ..color = Colors.white.withOpacity(0.03)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (int i = 0; i < size.width; i += 25) {
      for (int j = 0; j < size.height; j += 25) {
        final offset = Offset(i.toDouble(), j.toDouble() + scrollOffset * 0.3);
        canvas.drawCircle(offset, 1.5, patternPaint);
      }
    }

    // Draw enhanced retro lines
    final linePaint = Paint()
      ..color = Colors.blue.withOpacity(0.05)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    for (int i = 0; i < size.width; i += 60) {
      final start = Offset(i.toDouble(), 0);
      final end = Offset(i.toDouble(), size.height);
      canvas.drawLine(start, end, linePaint);
    }

    // Draw additional diagonal patterns
    final diagonalPaint = Paint()
      ..color = Colors.purple.withOpacity(0.03)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (int i = -size.height.toInt(); i < size.width.toInt(); i += 40) {
      final start = Offset(i.toDouble(), 0);
      final end = Offset(i.toDouble() + size.height, size.height);
      canvas.drawLine(start, end, diagonalPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class _SilhouettePainter extends CustomPainter {
  final double animationValue;
  final double scrollOffset;

  _SilhouettePainter(this.animationValue, this.scrollOffset);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black.withOpacity(0.15 * animationValue)
      ..style = PaintingStyle.fill;

    // Draw enhanced running silhouette (Frank)
    final frankPath = Path();
    frankPath.moveTo(size.width * 0.2, size.height * 0.6);
    frankPath.lineTo(size.width * 0.15, size.height * 0.75);
    frankPath.lineTo(size.width * 0.25, size.height * 0.75);
    frankPath.close();
    canvas.drawPath(frankPath, paint);

    // Draw enhanced chasing silhouette (Carl)
    final carlPath = Path();
    carlPath.moveTo(size.width * 0.4, size.height * 0.5);
    carlPath.lineTo(size.width * 0.35, size.height * 0.65);
    carlPath.lineTo(size.width * 0.45, size.height * 0.65);
    carlPath.close();
    canvas.drawPath(carlPath, paint);

    // Draw additional silhouettes for depth
    final additionalPaint = Paint()
      ..color = Colors.black.withOpacity(0.08 * animationValue)
      ..style = PaintingStyle.fill;

    // Background silhouette 1
    final bg1Path = Path();
    bg1Path.moveTo(size.width * 0.1, size.height * 0.7);
    bg1Path.lineTo(size.width * 0.05, size.height * 0.8);
    bg1Path.lineTo(size.width * 0.15, size.height * 0.8);
    bg1Path.close();
    canvas.drawPath(bg1Path, additionalPaint);

    // Background silhouette 2
    final bg2Path = Path();
    bg2Path.moveTo(size.width * 0.5, size.height * 0.4);
    bg2Path.lineTo(size.width * 0.45, size.height * 0.55);
    bg2Path.lineTo(size.width * 0.55, size.height * 0.55);
    bg2Path.close();
    canvas.drawPath(bg2Path, additionalPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}