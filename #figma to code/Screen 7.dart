class Screen7 extends StatelessWidget {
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
                left: 287,
                top: 777,
                child: SizedBox(
                  width: 84,
                  height: 26,
                  child: Text(
                    'Telegram',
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
                left: 300,
                top: 719,
                child: Container(
                  width: 57,
                  height: 54,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF1A2F36),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 199,
                top: 777,
                child: SizedBox(
                  width: 86,
                  height: 26,
                  child: Text(
                    'LinkedIn',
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
                left: 213,
                top: 719,
                child: Container(
                  width: 57,
                  height: 54,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF1A2F36),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 114,
                top: 777,
                child: SizedBox(
                  width: 83,
                  height: 26,
                  child: Text(
                    'GitHub',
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
                left: 128,
                top: 719,
                child: Container(
                  width: 57,
                  height: 54,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF1A2F36),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 30,
                top: 777,
                child: SizedBox(
                  width: 84,
                  height: 26,
                  child: Text(
                    'Email',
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
                left: 42,
                top: 719,
                child: Container(
                  width: 56,
                  height: 54,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF1A2F36),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 146,
                top: 678,
                child: SizedBox(
                  width: 110,
                  height: 27,
                  child: Text(
                    'Connect',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 1.07,
                      letterSpacing: -0.50,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 40,
                top: 318,
                child: SizedBox(
                  width: 333,
                  height: 370,
                  child: Text(
                    'Yosef is a passion software developer                     from the community in southern                     Ethiopia. With a deep love for his cultural                     roots and background in mobile                     development, he set out to build tools that                     bridge tradition and technology ---                      ensurinng that the wisdom of konta elders                     is never lost but shared with the world.\n                     By collecting, translating, and sharing these oral wisdoms in both kontigna and Amharic to keep alive in digital age --- accessible to anyone, anywhere, at any time.                      ',
                    style: TextStyle(
                      color: const Color(0xFFB0C4C9),
                      fontSize: 16,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 1.56,
                      letterSpacing: -0.50,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 39,
                top: 253,
                child: SizedBox(
                  width: 337,
                  height: 26,
                  child: Text(
                    'App Developer & Konta Culture Enthusiast',
                    style: TextStyle(
                      color: const Color(0xFFB0C4C9),
                      fontSize: 16,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 1.56,
                      letterSpacing: -0.50,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 126,
                top: 218,
                child: SizedBox(
                  width: 146,
                  height: 26,
                  child: Text(
                    'Yosef A.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 0.87,
                      letterSpacing: -0.50,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 155,
                top: 107,
                child: Container(
                  width: 92,
                  height: 89,
                  decoration: ShapeDecoration(
                    color: const Color(0x59E6B85C),
                    shape: OvalBorder(
                      side: BorderSide(
                        width: 3,
                        color: const Color(0xFFFFFAFA),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 74,
                top: 58,
                child: SizedBox(
                  width: 200,
                  height: 26,
                  child: Text(
                    'About the Developer',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFFEFF6FF),
                      fontSize: 20,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 0.96,
                      letterSpacing: -0.50,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 19,
                top: 49,
                child: Opacity(
                  opacity: 0.55,
                  child: Container(
                    width: 44,
                    height: 43,
                    decoration: ShapeDecoration(
                      color: Colors.white.withValues(alpha: 0.24),
                      shape: OvalBorder(),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 153,
                top: 106,
                child: Container(
                  width: 95,
                  height: 98,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF666A79),
                    shape: OvalBorder(
                      side: BorderSide(
                        width: 1,
                        color: const Color(0x6DE6B85C),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 153,
                top: 106,
                child: Container(
                  width: 95,
                  height: 98,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF666A79),
                    shape: OvalBorder(
                      side: BorderSide(
                        width: 1,
                        color: const Color(0x6DE6B85C),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 145,
                top: 103,
                child: Container(
                  width: 109,
                  height: 126,
                  decoration: ShapeDecoration(
                    image: DecorationImage(
                      image: NetworkImage("https://placehold.co/109x126"),
                      fit: BoxFit.cover,
                    ),
                    shape: RoundedRectangleBorder(
                      side: BorderSide(
                        width: 1,
                        color: const Color(0x6DE6B85C),
                      ),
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