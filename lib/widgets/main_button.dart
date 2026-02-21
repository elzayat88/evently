import 'package:_04_evently/provider/app_theme_provider.dart';
import 'package:_04_evently/utiles/app_colors.dart';
import 'package:_04_evently/utiles/app_style.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class MainButton extends StatelessWidget {
  String mainButtonTitle;
  VoidCallback mainonPressedButton;
  MainButton({super.key, required this.mainButtonTitle, required this.mainonPressedButton});

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context);
    return Container(
      // margin: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.height * 0.01),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: mainonPressedButton,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 9),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          backgroundColor:themeProvider.themeMode == ThemeMode.light ? AppLightColors.mainColor : AppDarkColors.mainColor,
        ),
        child: Text(mainButtonTitle, style: AppStyle.mainButtonText),
      ),
    );
  }
}
