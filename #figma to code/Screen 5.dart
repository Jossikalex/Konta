class Screen5 extends StatelessWidget {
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
                left: 349,
                top: 684,
                child: Opacity(
                  opacity: 0.50,
                  child: Container(
                    width: 35,
                    height: 31,
                    decoration: ShapeDecoration(
                      color: const Color(0xFFE6B85C),
                      shape: OvalBorder(),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 337,
                top: 688,
                child: SizedBox(
                  width: 58,
                  height: 25,
                  child: Text(
                    'Soon',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 8,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 2.40,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 305,
                top: 697,
                child: SizedBox(
                  width: 58,
                  height: 25,
                  child: Text(
                    'Listen',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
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
                left: 180,
                top: 697,
                child: SizedBox(
                  width: 58,
                  height: 25,
                  child: Text(
                    'Copy',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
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
                left: 56,
                top: 697,
                child: SizedBox(
                  width: 58,
                  height: 25,
                  child: Text(
                    'Share',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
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
                left: 33,
                top: 517,
                child: SizedBox(
                  width: 362,
                  height: 124,
                  child: Text(
                    'This Proverb teaches that something                     acquires without effort or genuine                     ownership will not stay loyal or serve its                     purpose well. A bull bought through                     appointed authority (rather than earned) will always pull towards its original home.',
                    style: TextStyle(
                      color: const Color(0xFFB0C4C9),
                      fontSize: 16,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 1.58,
                      letterSpacing: -0.50,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 10,
                top: 457,
                child: SizedBox(
                  width: 159,
                  height: 16,
                  child: Text(
                    'Meaning and Context',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFFEFF6FF),
                      fontSize: 15,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 1.28,
                      letterSpacing: -0.50,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 72,
                top: 382,
                child: SizedBox(
                  width: 58,
                  height: 25,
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
                left: 43,
                top: 315,
                child: SizedBox(
                  width: 308,
                  height: 26,
                  child: Text(
                    'በሽመታ የተገዛው በሬ ወደ ገፈቱ ይጎትታል',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontFamily: 'Menbere',
                      fontWeight: FontWeight.w700,
                      height: 1.13,
                      letterSpacing: -0.50,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 39,
                top: 291,
                child: SizedBox(
                  width: 44,
                  height: 16,
                  child: Text(
                    'አማርኛ',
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
                left: 44,
                top: 227,
                child: SizedBox(
                  width: 287,
                  height: 26,
                  child: Text(
                    'ዛኩዋን ሻመትዴ ቦራይ ዲምቡዋ ባጋ ዳፔሴ',
                    style: TextStyle(
                      color: const Color(0xFFB0C4C9),
                      fontSize: 15,
                      fontFamily: 'Menbere',
                      fontWeight: FontWeight.w700,
                      height: 1.28,
                      letterSpacing: -0.50,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 43,
                top: 160,
                child: SizedBox(
                  width: 317,
                  height: 57,
                  child: Text(
                    'Zaakkuwaan shamettide booray                     dimbuwa bagga dapeese',
                    style: TextStyle(
                      color: Colors.white,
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
                left: 26,
                top: 139,
                child: SizedBox(
                  width: 111,
                  height: 16,
                  child: Text(
                    'KONTIGNA',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFFEFF6FF),
                      fontSize: 15,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 1.28,
                      letterSpacing: -0.50,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 28,
                top: 49,
                child: SizedBox(
                  width: 139,
                  height: 26,
                  child: Text(
                    'Proverb ',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFFF0F1F2),
                      fontSize: 20,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      height: 0.96,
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