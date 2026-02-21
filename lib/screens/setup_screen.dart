import 'package:_04_evently/l10n/app_localizations.dart';
import 'package:_04_evently/provider/app_language_provider.dart';
import 'package:_04_evently/provider/app_theme_provider.dart';
import 'package:_04_evently/utiles/app_assets.dart';
import 'package:_04_evently/utiles/app_routes.dart';
import 'package:_04_evently/utiles/app_style.dart';
import 'package:_04_evently/widgets/language_switcher.dart';
import 'package:_04_evently/widgets/main_button.dart';
import 'package:_04_evently/widgets/theme_switcher.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class SetupScreen extends StatelessWidget {
  const SetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    List<String> lang = ['en', 'ar'];
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            // spacing: 24,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Image.asset(themeProvider.themeMode == ThemeMode.light ? AppAssets.eventlyLogoPng : AppAssets.darkLogo),
              SvgPicture.asset(themeProvider.themeMode == ThemeMode.light ? AppAssets.beingCreative : AppAssets.beingCreativeDark),

              Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context)!.personalizeYourExperience,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  Text(
                    AppLocalizations.of(context)!.chooseMessage,
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                ],
              ),

              LanguageSwitcher(
                currentIndex: languageProvider.appLanguage == 'en' ? 0 : 1,
                textLoc: AppLocalizations.of(context)!.language,
                onToggle: (index) {
                  languageProvider.changeLanguage(lang[index!]);
                },
              ),

              ThemeSwitcher(
                textLoc: AppLocalizations.of(context)!.theme,
                currentIndex: themeProvider.themeMode == ThemeMode.light ? 0 : 1,
                onToggle: (index) {
                  themeProvider.changeTheme(
                    index == 0 ? ThemeMode.light : ThemeMode.dark,
                  );
                },
              ),
              MainButton(
                mainButtonTitle: AppLocalizations.of(context)!.lets_Start,
                mainonPressedButton: () => {
                  Navigator.pushReplacementNamed(
                    context,
                    AppRoutes.onboardinScreenRoute,
                  ),
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
