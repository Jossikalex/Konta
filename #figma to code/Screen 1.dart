class Screen1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 412,
          height: 916,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(color: const Color(0xFF2A3E46)),
          child: Stack(
            children: [
              Positioned(
                left: 25,
                top: 7,
                child: Container(
                  width: 361,
                  height: 21,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 276.45,
                        top: 0,
                        child: Container(
                          width: 20.13,
                          height: 20.23,
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0),
                          ),
                          child: Stack(),
                        ),
                      ),
                      Positioned(
                        left: 340.87,
                        top: 0,
                        child: Container(
                          width: 20.13,
                          height: 20.23,
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0),
                          ),
                          child: Stack(),
                        ),
                      ),
                      Positioned(
                        left: 308.66,
                        top: 0,
                        child: Container(
                          width: 20.13,
                          height: 20.23,
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0),
                          ),
                          child: Stack(),
                        ),
                      ),
                      Positioned(
                        left: 0,
                        top: 0,
                        child: Text(
                          '9:30 PM',
                          style: TextStyle(
                            color: const Color(0xFFFFFAFA),
                            fontSize: 14.55,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 319,
                top: 870,
                child: SizedBox(
                  width: 78,
                  height: 25,
                  child: Text(
                    'About',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFFEFF6FF),
                      fontSize: 14,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 1.37,
                      letterSpacing: -0.50,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 221,
                top: 870,
                child: SizedBox(
                  width: 78,
                  height: 25,
                  child: Text(
                    'Categories',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFFEFF6FF),
                      fontSize: 14,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 1.37,
                      letterSpacing: -0.50,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 112,
                top: 870,
                child: SizedBox(
                  width: 78,
                  height: 25,
                  child: Text(
                    'Favourite',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFFEFF6FF),
                      fontSize: 14,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 1.37,
                      letterSpacing: -0.50,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 17,
                top: 870,
                child: SizedBox(
                  width: 78,
                  height: 25,
                  child: Text(
                    'Home',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFFEFF6FF),
                      fontSize: 14,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 1.37,
                      letterSpacing: -0.50,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                top: 536,
                child: Container(
                  width: 412,
                  height: 284,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        left: 12,
                        top: 0,
                        child: Container(
                          width: 378,
                          height: 534,
                          child: Stack(
                            children: [
                              Positioned(
                                left: 56,
                                top: 482,
                                child: SizedBox(
                                  width: 81,
                                  height: 25,
                                  child: Text(
                                    'Wisdom',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w700,
                                      height: 1.20,
                                      letterSpacing: -0.50,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 246,
                                top: 347,
                                child: SizedBox(
                                  width: 81,
                                  height: 25,
                                  child: Text(
                                    'Spirituality',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w700,
                                      height: 1.20,
                                      letterSpacing: -0.50,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 56,
                                top: 347,
                                child: SizedBox(
                                  width: 81,
                                  height: 26,
                                  child: Text(
                                    'Nature',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w700,
                                      height: 1.20,
                                      letterSpacing: -0.50,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 246,
                                top: 212,
                                child: SizedBox(
                                  width: 81,
                                  height: 25,
                                  child: Text(
                                    'Character',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w700,
                                      height: 1.20,
                                      letterSpacing: -0.50,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 56,
                                top: 212,
                                child: SizedBox(
                                  width: 93,
                                  height: 25,
                                  child: Text(
                                    'Community',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w700,
                                      height: 1.20,
                                      letterSpacing: -0.50,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 246,
                                top: 79,
                                child: SizedBox(
                                  width: 81,
                                  height: 26,
                                  child: Text(
                                    'Work',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w700,
                                      height: 1.20,
                                      letterSpacing: -0.50,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 56,
                                top: 79,
                                child: SizedBox(
                                  width: 81,
                                  height: 25,
                                  child: Text(
                                    'Life',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w700,
                                      height: 1.20,
                                      letterSpacing: -0.50,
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
                ),
              ),
              Positioned(
                left: -13,
                top: 507,
                child: SizedBox(
                  width: 156,
                  height: 26,
                  child: Text(
                    'CATEGORIES',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFFB0C4C9),
                      fontSize: 14,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600,
                      height: 1.37,
                      letterSpacing: -0.50,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 332,
                top: 441,
                child: Opacity(
                  opacity: 0.55,
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: ShapeDecoration(
                      color: Colors.white.withValues(alpha: 0.24),
                      shape: OvalBorder(),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 289,
                top: 441,
                child: Opacity(
                  opacity: 0.55,
                  child: Container(
                    width: 31,
                    height: 30,
                    decoration: ShapeDecoration(
                      color: Colors.white.withValues(alpha: 0.24),
                      shape: OvalBorder(),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 25,
                top: 401,
                child: SizedBox(
                  width: 246,
                  height: 26,
                  child: Text(
                    'በሽመታ የተገዛው በሬ ወደ ገፈቱ ይጎትታል',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFFB0C4C9),
                      fontSize: 12,
                      fontFamily: 'Menbere',
                      fontWeight: FontWeight.w700,
                      height: 1.60,
                      letterSpacing: -0.50,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 23,
                top: 357,
                child: SizedBox(
                  width: 293,
                  height: 26,
                  child: Text(
                    'Zaakkuwaan shamettide booray                     dimbuwa bagga dapeese',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 1.13,
                      letterSpacing: -0.50,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 16,
                top: 298,
                child: SizedBox(
                  width: 156,
                  height: 26,
                  child: Text(
                    'PROVERB OF THE DAY',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFFF2C94C),
                      fontSize: 14,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600,
                      height: 1.37,
                      letterSpacing: -0.50,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                top: 234,
                child: Container(
                  width: 412,
                  height: 64,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        left: 25,
                        top: 18,
                        child: Container(
                          width: 692,
                          height: 32,
                          child: Stack(
                            children: [
                              Positioned(
                                left: 611,
                                top: 3,
                                child: SizedBox(
                                  width: 81,
                                  height: 26,
                                  child: Text(
                                    'Character',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: const Color(0xFFEFF6FF),
                                      fontSize: 14,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w700,
                                      height: 1.37,
                                      letterSpacing: -0.50,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 520,
                                top: 3,
                                child: SizedBox(
                                  width: 59,
                                  height: 26,
                                  child: Text(
                                    'Wisdom',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: const Color(0xFFEFF6FF),
                                      fontSize: 14,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w700,
                                      height: 1.37,
                                      letterSpacing: -0.50,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 410,
                                top: 0,
                                child: SizedBox(
                                  width: 81,
                                  height: 26,
                                  child: Text(
                                    'Sprituality',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: const Color(0xFFEFF6FF),
                                      fontSize: 14,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w700,
                                      height: 1.37,
                                      letterSpacing: -0.50,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 322,
                                top: 3,
                                child: SizedBox(
                                  width: 59,
                                  height: 26,
                                  child: Text(
                                    'Wisdom',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: const Color(0xFFEFF6FF),
                                      fontSize: 14,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w700,
                                      height: 1.37,
                                      letterSpacing: -0.50,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 228,
                                top: 3,
                                child: SizedBox(
                                  width: 59,
                                  height: 25,
                                  child: Text(
                                    'Family',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: const Color(0xFFEFF6FF),
                                      fontSize: 14,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w700,
                                      height: 1.37,
                                      letterSpacing: -0.50,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 154,
                                top: 3,
                                child: SizedBox(
                                  width: 40,
                                  height: 25,
                                  child: Text(
                                    'Work',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: const Color(0xFFEFF6FF),
                                      fontSize: 14,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w700,
                                      height: 1.37,
                                      letterSpacing: -0.50,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 76,
                                top: 3,
                                child: SizedBox(
                                  width: 41,
                                  height: 25,
                                  child: Text(
                                    'Life',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: const Color(0xFFEFF6FF),
                                      fontSize: 14,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w700,
                                      height: 1.37,
                                      letterSpacing: -0.50,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 7,
                                top: 3,
                                child: SizedBox(
                                  width: 40,
                                  height: 25,
                                  child: Text(
                                    'All',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: const Color(0xFFEFF6FF),
                                      fontSize: 14,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w700,
                                      height: 1.37,
                                      letterSpacing: -0.50,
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
                ),
              ),
              Positioned(
                left: 250,
                top: 191,
                child: SizedBox(
                  width: 77,
                  height: 25,
                  child: Text(
                    'አማርኛ',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFFB0C4C9),
                      fontSize: 14,
                      fontFamily: 'Menbere',
                      fontWeight: FontWeight.w700,
                      height: 1.37,
                      letterSpacing: -0.50,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 73,
                top: 192,
                child: SizedBox(
                  width: 80,
                  height: 25,
                  child: Text(
                    'Kontigna',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFFEFF6FF),
                      fontSize: 16,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 1.20,
                      letterSpacing: -0.50,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 67,
                top: 115,
                child: SizedBox(
                  width: 178,
                  height: 31,
                  child: Opacity(
                    opacity: 0.35,
                    child: Text(
                      'Search proverbs...',
                      style: TextStyle(
                        color: const Color(0xFF8EAEB8),
                        fontSize: 17,
                        fontFamily: 'Menbere',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 345,
                top: 46,
                child: Opacity(
                  opacity: 0.55,
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: ShapeDecoration(
                      color: Colors.white.withValues(alpha: 0.24),
                      shape: OvalBorder(
                        side: BorderSide(
                          width: 1,
                          color: const Color(0xFF3A555F),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 2,
                top: 51,
                child: SizedBox(
                  width: 209,
                  height: 26,
                  child: Text(
                    'Konta Proverbs',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFFF0F1F2),
                      fontSize: 23,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 0.83,
                      letterSpacing: -0.50,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}