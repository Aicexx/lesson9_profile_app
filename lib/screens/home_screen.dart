import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../utils/constants.dart';
import '../widgets/profile_item.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onThemeToggle;

  const HomeScreen({
    super.key,
    required this.onThemeToggle,
  });

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    final background = isDark
        ? const Color(0xFF070817)
        : const Color(0xFFF9F3FF);

    final primaryText = isDark
        ? Colors.white
        : const Color(0xFF241936);

    final secondaryText = isDark
        ? const Color(0xFFBDB8D3)
        : const Color(0xFF756A85);

    final today =
        DateFormat('dd MMM yyyy').format(DateTime.now());

    return Scaffold(
      backgroundColor: background,
      body: Stack(
        children: [
          _BackgroundDecorations(isDark: isDark),

          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final contentWidth =
                    constraints.maxWidth > 900
                        ? 820.0
                        : constraints.maxWidth - 32;

                return Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 22,
                    ),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: contentWidth,
                      ),
                      child: Column(
                        children: [
                          _Header(
                            isDark: isDark,
                            primaryText: primaryText,
                            onThemeToggle:
                                onThemeToggle,
                          ),

                          const SizedBox(height: 24),

                          _ProfileHero(
                            isDark: isDark,
                            primaryText: primaryText,
                          ),

                          const SizedBox(height: 18),

                          _SchoolCard(
                            isDark: isDark,
                            primaryText: primaryText,
                            secondaryText:
                                secondaryText,
                          ),

                          const SizedBox(height: 25),

                          _SectionTitle(
                            text: 'PROFILE INFORMATION',
                            isDark: isDark,
                          ),

                          const SizedBox(height: 14),

                          ProfileItem(
                            title: 'Name',
                            value:
                                AppConstants.fullName,
                            icon:
                                Icons.person_outline_rounded,
                          ),

                          ProfileItem(
                            title: 'Course & Section',
                            value:
                                AppConstants.course,
                            icon:
                                Icons.school_outlined,
                          ),

                          ProfileItem(
                            title: 'Student Number',
                            value:
                                AppConstants.studentNumber,
                            icon:
                                Icons.badge_outlined,
                          ),

                          ProfileItem(
                            title: 'Email',
                            value:
                                AppConstants.email,
                            icon:
                                Icons.mail_outline_rounded,
                          ),

                          ProfileItem(
                            title: 'Date',
                            value: today,
                            icon:
                                Icons.calendar_month_outlined,
                          ),

                          const SizedBox(height: 12),

                          _Footer(
                            isDark: isDark,
                          ),

                          const SizedBox(height: 14),

                          // ONLY ADDITION:
                          // Lesson 9 label at the very bottom.
                          Text(
                            'FLUTTER LESSON 9 • PROJECT STRUCTURE & PACKAGE MANAGEMENT',
                            textAlign: TextAlign.center,
                            style:
                                GoogleFonts.spaceGrotesk(
                              color: isDark
                                  ? const Color(
                                      0xFF77718F,
                                    )
                                  : const Color(
                                      0xFF9A91A2,
                                    ),
                              fontSize: 10,
                              fontWeight:
                                  FontWeight.w600,
                              letterSpacing: 1.1,
                            ),
                          ),

                          const SizedBox(height: 6),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------
// HEADER
// ------------------------------------------------------------

class _Header extends StatelessWidget {
  final bool isDark;
  final Color primaryText;
  final VoidCallback onThemeToggle;

  const _Header({
    required this.isDark,
    required this.primaryText,
    required this.onThemeToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 5,
          height: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF8B5CF6),
                Color(0xFFFF3CAC),
              ],
            ),
          ),
        ),

        const SizedBox(width: 14),

        Expanded(
          child: ShaderMask(
            shaderCallback: (bounds) {
              return const LinearGradient(
                colors: [
                  Color(0xFF7C3AED),
                  Color(0xFFFF3CAC),
                ],
              ).createShader(bounds);
            },
            child: Text(
              AppConstants.appTitle,
              textAlign: TextAlign.center,
              style: GoogleFonts.sora(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.8,
              ),
            ),
          ),
        ),

        const SizedBox(width: 14),

        GestureDetector(
          onTap: onThemeToggle,
          child: Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: isDark
                    ? const [
                        Color(0xFFFF3CAC),
                        Color(0xFF7C3AED),
                      ]
                    : const [
                        Color(0xFFE9D5FF),
                        Color(0xFFFCE7F3),
                      ],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF9B5CFF)
                      .withValues(alpha: 0.25),
                  blurRadius: 16,
                ),
              ],
            ),
            child: Icon(
              isDark
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
              color: isDark
                  ? Colors.white
                  : const Color(0xFF6D28D9),
            ),
          ),
        ),
      ],
    );
  }
}

// ------------------------------------------------------------
// PROFILE
// ------------------------------------------------------------

class _ProfileHero extends StatelessWidget {
  final bool isDark;
  final Color primaryText;

  const _ProfileHero({
    required this.isDark,
    required this.primaryText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        24,
        28,
        24,
        27,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? const [
                  Color(0xFF15112D),
                  Color(0xFF110D25),
                  Color(0xFF101B3F),
                ]
              : const [
                  Color(0xFFFFE7F8),
                  Color(0xFFEDE3FF),
                  Color(0xFFE6E8FF),
                ],
        ),
        border: Border.all(
          color: isDark
              ? const Color(0xFF39305B)
              : const Color(0xFFD8B4FE),
        ),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? const Color(0xFF9B2CFF)
                    .withValues(alpha: 0.18)
                : const Color(0xFFB65CFF)
                    .withValues(alpha: 0.14),
            blurRadius: 30,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFFF3CAC),
                  Color(0xFF8B5CF6),
                  Color(0xFF06B6D4),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFF3CAC)
                      .withValues(alpha: 0.35),
                  blurRadius: 25,
                ),
              ],
            ),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDark
                    ? const Color(0xFF09091A)
                    : Colors.white,
              ),
              child: const CircleAvatar(
                radius: 72,
                backgroundImage: AssetImage(
                  AppConstants.profileImage,
                ),
              ),
            ),
          ),

          const SizedBox(height: 18),

          Text(
            AppConstants.fullName,
            textAlign: TextAlign.center,
            style: GoogleFonts.sora(
              color: primaryText,
              fontSize: 26,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.7,
            ),
          ),

          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 9,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF7C3AED),
                  Color(0xFFFF3CAC),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFF3CAC)
                      .withValues(alpha: 0.28),
                  blurRadius: 15,
                ),
              ],
            ),
            child: Text(
              AppConstants.course,
              style: GoogleFonts.spaceGrotesk(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),

          const SizedBox(height: 15),

          Row(
            mainAxisAlignment:
                MainAxisAlignment.center,
            children: [
              _Line(isDark: isDark),
              const SizedBox(width: 12),
              Text(
                'STUDENT PROFILE',
                style: GoogleFonts.spaceGrotesk(
                  color: isDark
                      ? const Color(0xFFFF6BD6)
                      : const Color(0xFF8B3FEF),
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 2.5,
                ),
              ),
              const SizedBox(width: 12),
              _Line(isDark: isDark),
            ],
          ),
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  final bool isDark;

  const _Line({
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 45,
      height: 2,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFFF3CAC),
            Color(0xFF8B5CF6),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------------
// SCHOOL CARD
// ------------------------------------------------------------

class _SchoolCard extends StatelessWidget {
  final bool isDark;
  final Color primaryText;
  final Color secondaryText;

  const _SchoolCard({
    required this.isDark,
    required this.primaryText,
    required this.secondaryText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF111329)
            : Colors.white.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: isDark
              ? const Color(0xFF9B5CFF)
                  .withValues(alpha: 0.35)
              : const Color(0xFFE2C8FF),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF9B5CFF)
                .withValues(alpha: 0.10),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 72,
            height: 72,
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFFF3CAC),
                  Color(0xFF8B5CF6),
                ],
              ),
            ),
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDark
                    ? const Color(0xFF0B0B1D)
                    : Colors.white,
              ),
              child: const CircleAvatar(
                backgroundImage: AssetImage(
                  AppConstants.schoolLogo,
                ),
              ),
            ),
          ),

          const SizedBox(width: 18),

          Container(
            width: 1,
            height: 58,
            color: isDark
                ? const Color(0xFFFF3CAC)
                    .withValues(alpha: 0.5)
                : const Color(0xFFD8B4FE),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  AppConstants.schoolName,
                  style: GoogleFonts.sora(
                    color: primaryText,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 7),

                Text(
                  AppConstants.schoolMotto,
                  style: GoogleFonts.spaceGrotesk(
                    color: isDark
                        ? const Color(0xFFFF63D8)
                        : const Color(0xFFD52DA8),
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2,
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

// ------------------------------------------------------------
// SECTION TITLE
// ------------------------------------------------------------

class _SectionTitle extends StatelessWidget {
  final String text;
  final bool isDark;

  const _SectionTitle({
    required this.text,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 7,
          height: 22,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: const LinearGradient(
              colors: [
                Color(0xFFFF43C8),
                Color(0xFF713BFF),
              ],
            ),
          ),
        ),

        const SizedBox(width: 10),

        Text(
          text,
          style: GoogleFonts.spaceGrotesk(
            color: isDark
                ? const Color(0xFFB8AECF)
                : const Color(0xFF756B81),
            fontSize: 12,
            fontWeight: FontWeight.w800,
            letterSpacing: 2,
          ),
        ),
      ],
    );
  }
}

// ------------------------------------------------------------
// FOOTER
// ------------------------------------------------------------

class _Footer extends StatelessWidget {
  final bool isDark;

  const _Footer({
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 20,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Color(0xFFFF32C3),
            Color(0xFF9B38FF),
            Color(0xFF633CFF),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF3CAC)
                .withValues(alpha: 0.22),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 62,
            height: 62,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(
                alpha: 0.95,
              ),
            ),
            child: const CircleAvatar(
              backgroundColor: Colors.white,
              backgroundImage: AssetImage(
                AppConstants.schoolLogo,
              ),
            ),
          ),

          const SizedBox(width: 17),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  AppConstants.schoolName,
                  style: GoogleFonts.sora(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  AppConstants.schoolMotto,
                  style: GoogleFonts.spaceGrotesk(
                    color: Colors.white
                        .withValues(alpha: 0.9),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.verified_rounded,
            color: Colors.white,
            size: 28,
          ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------
// BACKGROUND
// ------------------------------------------------------------

class _BackgroundDecorations extends StatelessWidget {
  final bool isDark;

  const _BackgroundDecorations({
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: [
          Positioned(
            top: -100,
            right: -80,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFFFF3CAC)
                        .withValues(
                      alpha: isDark ? 0.12 : 0.10,
                    ),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            bottom: -100,
            left: -80,
            child: Container(
              width: 320,
              height: 320,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFF7C3AED)
                        .withValues(
                      alpha: isDark ? 0.12 : 0.08,
                    ),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}