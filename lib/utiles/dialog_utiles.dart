import 'package:_04_evently/provider/app_theme_provider.dart';
import 'package:_04_evently/utiles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DialogUtiles {
  static void showLoading({
    required BuildContext context,
    required String loadingMsg,
  }) {
    final themeProvider = context.read<AppThemeProvider>();
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return AlertDialog(
          // backgroundColor: Color(value),
          content: Row(
            spacing: 10,
            children: [
              CircularProgressIndicator(
                color: themeProvider.isDark()
                    ? AppDarkColors.mainColor
                    : AppLightColors.mainColor,
              ),
              Text(loadingMsg, style: Theme.of(context).textTheme.labelLarge),
            ],
          ),
        );
      },
    );
  }

  static void hideLoading({required BuildContext context}) {
    Navigator.pop(context);
  }

  static void showMsg({
    required BuildContext context,
    required String message,
    String title = '',
  }) {
    List<Widget> actions = [];
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          content: Text(message, style: Theme.of(context).textTheme.labelLarge),
          title: Text(title, style: Theme.of(context).textTheme.labelLarge),
          actions: actions,
        );
      },
    );
  }
}
