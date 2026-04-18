class Screen4 extends StatelessWidget {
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
                left: 92,
                top: 651,
                child: SizedBox(
                  width: 194,
                  height: 26,
                  child: Text(
                    'Download from Play Store',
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
                left: 121,
                top: 779,
                child: SizedBox(
                  width: 160,
                  height: 27,
                  child: Text(
                    'Konta proverbs v1.0.0',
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
                left: 103,
                top: 625,
                child: SizedBox(
                  width: 207,
                  height: 28,
                  child: Text(
                    'Share App',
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
                left: 103,
                top: 540,
                child: SizedBox(
                  width: 207,
                  height: 27,
                  child: Text(
                    'Rate and Review',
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
                left: 103,
                top: 443,
                child: SizedBox(
                  width: 207,
                  height: 27,
                  child: Text(
                    'Privacy Policy',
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
                left: 103,
                top: 346,
                child: SizedBox(
                  width: 207,
                  height: 28,
                  child: Text(
                    'About the Developer',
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
                left: 103,
                top: 249,
                child: SizedBox(
                  width: 207,
                  height: 28,
                  child: Text(
                    'Konta language guide',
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
                left: 103,
                top: 151,
                child: SizedBox(
                  width: 168,
                  height: 27,
                  child: Text(
                    'Acknowledgements',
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
                left: 76,
                top: 56,
                child: SizedBox(
                  width: 98,
                  height: 26,
                  child: Text(
                    'Settings',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFFEFF6FF),
                      fontSize: 19,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 1.01,
                      letterSpacing: -0.50,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 21,
                top: 45,
                child: Opacity(
                  opacity: 0.55,
                  child: Container(
                    width: 45,
                    height: 47,
                    decoration: ShapeDecoration(
                      color: Colors.white.withValues(alpha: 0.24),
                      shape: OvalBorder(),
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