class Screen6 extends StatelessWidget {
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
                left: 46,
                top: 769,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: ShapeDecoration(
                    color: const Color(0xFFE6B85C),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 46,
                top: 689,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: ShapeDecoration(
                    color: const Color(0xFFE6B85C),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 47,
                top: 729,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: ShapeDecoration(
                    color: const Color(0xFFE6B85C),
                    shape: OvalBorder(),
                  ),
                ),
              ),
              Positioned(
                left: 36,
                top: 641,
                child: SizedBox(
                  width: 209,
                  height: 26,
                  child: Text(
                    'Special Thanks',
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
                left: 3,
                top: 230,
                child: SizedBox(
                  width: 383,
                  child: Text(
                    '   We extend our deepest gratitude to\n the Konta community elders and cultural\n keepers who have preserved these\n proverbs through countless generations, \npassing down wisdom from one voice to \nthe next.                     Our heartfelt thanks to every contributor\nwho helped collect and translate these\nproverbs, bridging languages and\nensuring their meaning endures.                     And to everyone supporting the \npreservation of the Konta language and \nculture — your dedication keeps \nthis heritage alive for future generations.',
                    textAlign: TextAlign.center,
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
                left: 127,
                top: 179,
                child: SizedBox(
                  width: 139,
                  height: 26,
                  child: Text(
                    'Thank You',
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
                left: 47,
                top: 137,
                child: Opacity(
                  opacity: 0.55,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: ShapeDecoration(
                      color: Colors.white.withValues(alpha: 0.24),
                      shape: OvalBorder(),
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
                    'Acknowledgements',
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
            ],
          ),
        ),
      ],
    );
  }
}