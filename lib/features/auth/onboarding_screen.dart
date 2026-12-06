import 'package:flutter/material.dart';
import 'package:happyn/core/theme/app_colors.dart';
import 'package:happyn/core/theme/app_text.dart';
import 'package:happyn/l10n/app_localizations.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'auth_design.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pages = PageController();
  int _current = 0;
  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _finish() => Navigator.of(context).pushReplacementNamed('/signup');
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final titles = [l.onbTitle1, l.onbTitle2, l.onbTitle3];
    final subtitles = [l.onbSub1, l.onbSub2, l.onbSub3];
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: _finish,
                child: Text(
                  l.skip,
                  style: AppText.bodySm.copyWith(color: AppColors.textMed),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pages,
                itemCount: 3,
                onPageChanged: (i) => setState(() => _current = i),
                itemBuilder: (context, index) => LayoutBuilder(
                  builder: (context, b) => SingleChildScrollView(
                    child: Center(
                      child: SizedBox(
                        width: 460,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 28),
                          child: Column(
                            children: [
                              SizedBox(
                                height: (b.maxHeight * .64).clamp(260.0, 480.0),
                                child: index == 0
                                    ? const EventCollage()
                                    : index == 1
                                    ? const FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: SizedBox(
                                          width: 330,
                                          child: _SocialPreview(),
                                        ),
                                      )
                                    : const FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: SizedBox(
                                          width: 290,
                                          child: _TicketPreview(),
                                        ),
                                      ),
                              ),
                              const SizedBox(height: 26),
                              Text(
                                titles[index],
                                textAlign: TextAlign.center,
                                style: AppText.display.copyWith(
                                  fontSize: 30,
                                  height: 1.15,
                                  color: AppColors.textHigh,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                subtitles[index],
                                textAlign: TextAlign.center,
                                style: AppText.body.copyWith(
                                  color: AppColors.textMed,
                                  height: 1.5,
                                ),
                              ),
                              const SizedBox(height: 24),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 20),
              child: Center(
                child: SizedBox(
                  width: 412,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          3,
                          (i) => Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 5),
                            child: Semantics(
                              label: '${i + 1}/3',
                              selected: i == _current,
                              child: Container(
                                width: 7,
                                height: 7,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: i == _current
                                      ? AppColors.lavender
                                      : AppColors.textFaint,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      AuthPrimaryButton(
                        label: _current == 2 ? l.getStarted : l.onbContinue,
                        onPressed: () {
                          if (_current == 2) {
                            _finish();
                          } else {
                            _pages.nextPage(
                              duration: MediaQuery.disableAnimationsOf(context)
                                  ? Duration.zero
                                  : const Duration(milliseconds: 220),
                              curve: Curves.easeOutCubic,
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TicketPreview extends StatelessWidget {
  const _TicketPreview();
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 290),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: ColoredBox(
            color: AppColors.lavenderLight,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 140,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        'assets/images/onboarding_basketball.png',
                        fit: BoxFit.cover,
                        excludeFromSemantics: true,
                      ),
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [AppColors.background, Colors.transparent],
                          ),
                        ),
                      ),
                      const Positioned(
                        top: 16,
                        left: 16,
                        child: HappynWordmark(size: 22),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.introBasketball,
                        style: AppText.h3.copyWith(color: AppColors.background),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l.introTicketDate,
                        style: AppText.bodySm.copyWith(
                          color: AppColors.background,
                        ),
                      ),
                      Text(
                        l.introTicketVenue,
                        style: AppText.bodySm.copyWith(
                          color: AppColors.background,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Divider(
                        color: AppColors.background.withValues(alpha: .25),
                      ),
                      // Donnée fictive explicite : ce QR de présentation ne peut pas ouvrir un billet réel.
                      Center(
                        child: ExcludeSemantics(
                          child: QrImageView(
                            data: 'HAPPYN-ONBOARDING-DEMO-NOT-A-TICKET',
                            size: 104,
                          ),
                        ),
                      ),
                      Center(
                        child: Text(
                          l.introTicketDemo,
                          style: AppText.small.copyWith(
                            color: AppColors.background,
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
      ),
    );
  }
}

class _SocialPreview extends StatelessWidget {
  const _SocialPreview();
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    Widget bubble(String text, bool mine) => Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: mine ? AppColors.action : AppColors.card,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: AppText.body.copyWith(color: AppColors.textHigh),
        ),
      ),
    );
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 330),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const HappynWordmark(size: 28),
            const SizedBox(height: 24),
            bubble(l.introMessage, true),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                alignment: Alignment.bottomLeft,
                children: [
                  Image.asset(
                    'assets/images/onboarding_meetup.png',
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    excludeFromSemantics: true,
                  ),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    color: AppColors.background.withValues(alpha: .75),
                    child: Text(l.introMeetup, style: AppText.h5),
                  ),
                ],
              ),
            ),
            bubble(l.introReply, false),
          ],
        ),
      ),
    );
  }
}
