import 'package:_04_evently/l10n/app_localizations.dart';
import 'package:_04_evently/provider/app_theme_provider.dart';
import 'package:_04_evently/utiles/app_assets.dart';
import 'package:_04_evently/utiles/app_colors.dart';
import 'package:_04_evently/utiles/app_routes.dart';
import 'package:_04_evently/widgets/main_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  List<String> introImgLight = [
    AppAssets.onboarding1Light,
    AppAssets.onboarding2Light,
    AppAssets.onboarding3Light,
  ];
  List<String> introImgDark = [
    AppAssets.onboarding1Dark,
    AppAssets.onboarding2Dark,
    AppAssets.onboarding3Dark,
  ];

  final PageController _controller = PageController();
  bool onLastPage = false;
  @override
  Widget build(BuildContext context) {
    List<String> bottomIntroText = [
      AppLocalizations.of(context)!.intro_txt_1,
      AppLocalizations.of(context)!.intro_txt_2,
      AppLocalizations.of(context)!.intro_txt_3,
    ];

    List<String> topIntroText = [
      AppLocalizations.of(context)!.intro_title_1,
      AppLocalizations.of(context)!.intro_title_2,
      AppLocalizations.of(context)!.intro_title_3,
    ];

    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    var themeProvider = Provider.of<AppThemeProvider>(context);
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            PageView.builder(
              onPageChanged: (index) {
                setState(() {
                  index == 3 ? onLastPage = true : onLastPage = false;
                });
              },
              controller: _controller,
              itemCount: introImgLight.length,
              itemBuilder: (context, index) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        index > 0
                            ? IconButton(
                                onPressed: () {
                                  _controller.previousPage(
                                    duration: Duration(milliseconds: 300),
                                    curve: Curves.easeIn,
                                  );
                                },
                                icon: Icon(
                                  Icons.arrow_back,
                                  color:
                                      themeProvider.themeMode == ThemeMode.light
                                      ? AppLightColors.mainText
                                      : AppDarkColors.mainText,
                                ),
                              )
                            : SizedBox(),

                        Image.asset(
                          themeProvider.themeMode == ThemeMode.light
                              ? AppAssets.eventlyLogoPng
                              : AppAssets.darkLogo,
                        ),
                        index < 2
                            ? ElevatedButton(
                                onPressed: () {
                                  _controller.nextPage(
                                    duration: Duration(milliseconds: 300),
                                    curve: Curves.easeIn,
                                  );
                                },
                                child: Text(
                                  AppLocalizations.of(context)!.next,
                                  style: Theme.of(context).textTheme.titleSmall,
                                ),
                              )
                            : SizedBox(),
                      ],
                    ),

                    Container(
                      padding: EdgeInsets.only(bottom: 20),
                      height: 340,
                      child: SvgPicture.asset(
                        themeProvider.themeMode == ThemeMode.light
                            ? introImgLight[index]
                            : introImgDark[index],
                      ),
                    ),


                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: height * 0.02,
                        children: [
                          Text(
                            topIntroText[index],
                            style: Theme.of(context).textTheme.headlineLarge,
                          ),
                          Text(
                            bottomIntroText[index],
                            style: Theme.of(
                              context,
                            ).textTheme.displaySmall!.copyWith(height: 1.5),
                          ),
                        ],
                      ),
                    ),

                    // SizedBox(height: height * 0.04),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: MainButton(
                        mainButtonTitle: index < 2
                            ? AppLocalizations.of(context)!.next
                            : AppLocalizations.of(context)!.get_start,
                        mainonPressedButton: () {
                          if (index < 2) {
                            _controller.nextPage(
                              duration: Duration(milliseconds: 300),
                              curve: Curves.easeIn,
                            );
                          } else {
                            Navigator.of(
                              context,
                            ).pushReplacementNamed(AppRoutes.loginScreenRoute);
                          }
                        },
                      ),
                    ),
                  ],
                );
              },
            ),

            Positioned(
              top: MediaQuery.of(context).size.height * 0.50,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SmoothPageIndicator(
                    controller: _controller,
                    count: introImgLight.length,
                    effect: WormEffect(
                      dotWidth: 7,
                      dotHeight: 7,
                      dotColor: AppLightColors.disable,
                      activeDotColor: AppDarkColors.mainColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
