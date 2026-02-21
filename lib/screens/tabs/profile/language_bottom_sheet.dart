import 'package:_04_evently/l10n/app_localizations.dart';
import 'package:_04_evently/provider/app_language_provider.dart';
import 'package:_04_evently/provider/app_theme_provider.dart';
import 'package:_04_evently/utiles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LanguageBottomSheet extends StatelessWidget {
 const LanguageBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsets.all(width * 0.05),
      child: Column(
        spacing: height * 0.02,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: () {
              languageProvider.changeLanguage('en');
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(AppLocalizations.of(context)!.english , style: Theme.of(context).textTheme.headlineMedium,),
                if(languageProvider.appLanguage == 'en') Icon(Icons.check,color:  themeProvider.isDark() ? AppDarkColors.mainText : AppLightColors.mainText),
              ],
            ),
          ),
          InkWell(
            onTap: () {
              languageProvider.changeLanguage('ar');
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(AppLocalizations.of(context)!.arabic, style: Theme.of(context).textTheme.headlineMedium,),
                if(languageProvider.appLanguage == 'ar') Icon(Icons.check, color:themeProvider.isDark() ? AppDarkColors.mainText : AppLightColors.mainText),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
