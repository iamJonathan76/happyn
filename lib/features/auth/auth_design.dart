import 'package:flutter/material.dart';
import 'package:happyn/core/theme/app_colors.dart';
import 'package:happyn/core/theme/app_text.dart';
import 'package:happyn/l10n/app_localizations.dart';

class HappynWordmark extends StatelessWidget {
  const HappynWordmark({super.key, this.size = 34});
  final double size;
  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Image.asset(
        'assets/images/logo_h.png',
        height: size,
        width: size,
        excludeFromSemantics: true,
      ),
      const SizedBox(width: 10),
      Text(
        'HAPPYN',
        style: AppText.h3.copyWith(
          color: AppColors.textHigh,
          fontSize: size * .66,
          letterSpacing: 1.2,
        ),
      ),
    ],
  );
}

class AuthPrimaryButton extends StatelessWidget {
  const AuthPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.busy = false,
  });
  final String label;
  final VoidCallback? onPressed;
  final bool busy;
  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    child: FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textHigh,
        minimumSize: const Size(0, 52),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      onPressed: busy ? null : onPressed,
      child: busy
          ? const SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.textHigh,
              ),
            )
          : Text(label, textAlign: TextAlign.center, style: AppText.h5),
    ),
  );
}

class EventCollage extends StatelessWidget {
  const EventCollage({super.key});
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return LayoutBuilder(
      builder: (context, b) {
        Widget card(
          double left,
          double top,
          double width,
          double height,
          double angle,
          String image,
          String title,
          IconData icon,
        ) => Positioned(
          left: b.maxWidth * left,
          top: b.maxHeight * top,
          width: b.maxWidth * width,
          height: b.maxHeight * height,
          child: Transform.rotate(
            angle: angle,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    image,
                    fit: BoxFit.cover,
                    excludeFromSemantics: true,
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.center,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, AppColors.background],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 10,
                    right: 8,
                    bottom: 12,
                    child: Row(
                      children: [
                        Icon(icon, color: AppColors.lavenderLight, size: 16),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.smallBold.copyWith(
                              color: AppColors.textHigh,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
        return Stack(
          clipBehavior: Clip.none,
          children: [
            card(
              .03,
              .03,
              .47,
              .59,
              -.10,
              'assets/images/onboarding_basketball.png',
              l.introBasketball,
              Icons.sports_basketball_outlined,
            ),
            card(
              .50,
              .15,
              .47,
              .46,
              .12,
              'assets/images/onboarding_music.png',
              l.introMusic,
              Icons.music_note_outlined,
            ),
            card(
              .08,
              .64,
              .78,
              .35,
              .07,
              'assets/images/onboarding_meetup.png',
              l.introMeetup,
              Icons.people_outline,
            ),
          ],
        );
      },
    );
  }
}
