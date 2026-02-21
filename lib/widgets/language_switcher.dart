import 'package:_04_evently/l10n/app_localizations.dart';
import 'package:_04_evently/utiles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:toggle_switch/toggle_switch.dart';
import 'package:provider/provider.dart';
import 'package:_04_evently/provider/app_theme_provider.dart';

// ignore: must_be_immutable
class LanguageSwitcher extends StatelessWidget {
  String textLoc;
  OnToggle? onToggle;
  int currentIndex;
  LanguageSwitcher({
    super.key,
    required this.textLoc,
    required this.onToggle,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(textLoc, style: Theme.of(context).textTheme.displayMedium),

        ToggleSwitch(
          initialLabelIndex: currentIndex,
          activeBgColor: [
            themeProvider.themeMode == ThemeMode.light
                ? AppLightColors.mainColor
                : AppDarkColors.mainColor,
          ],
          activeFgColor: AppLightColors.inputs,
          inactiveFgColor: themeProvider.themeMode == ThemeMode.light
              ? AppLightColors.mainColor
              : AppDarkColors.mainColor,
          inactiveBgColor: AppLightColors.inputs,
          fontSize: 14,
          minHeight: 32,
          minWidth: 83,
          totalSwitches: 2,
          animate: true,
          curve: Curves.linear,
          labels: [
            AppLocalizations.of(context)!.english,
            AppLocalizations.of(context)!.arabic,
          ],
          onToggle: onToggle,
        ),
      ],
    );
  }
}
