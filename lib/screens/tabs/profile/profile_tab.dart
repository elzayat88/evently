import 'package:_04_evently/l10n/app_localizations.dart';
import 'package:_04_evently/provider/app_theme_provider.dart';
import 'package:_04_evently/screens/tabs/profile/language_bottom_sheet.dart';
import 'package:_04_evently/utiles/app_assets.dart';
import 'package:_04_evently/utiles/app_colors.dart';
import 'package:_04_evently/utiles/app_routes.dart';
import 'package:_04_evently/widgets/settings_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  bool isDark = false;
  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.04,
            vertical: height * 0.06,
          ),
          child: Column(
            spacing: height * 0.02,
            children: [
              Image.asset(AppAssets.profilePic),

              Text(
                'John Safwat',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              Text(
                'johnsafwat.route@gmail.com',
                style: Theme.of(context).textTheme.headlineSmall,
              ),

              SettingsItem(
                title: AppLocalizations.of(context)!.darktheme,
                widget: Switch(
                  value: isDark,
                  onChanged: (value) {
                    setState(() {
                      isDark = value;
                    });

                    themeProvider.changeTheme(
                      value ? ThemeMode.dark : ThemeMode.light,
                    );
                  },
                  activeTrackColor: Colors.indigo[400],
                  inactiveThumbColor: AppLightColors.inputs,
                  inactiveTrackColor: Color(0xffE9EAEB),
                  trackOutlineColor: WidgetStateProperty.all(
                    Colors.transparent,
                  ),
                ),
              ),

              SettingsItem(
                title: AppLocalizations.of(context)!.language,
                widget: IconButton(
                  onPressed: () => showLanguageModalBottomSheet(),
                  icon: Icon(
                    Icons.arrow_forward_ios_outlined,
                    color: themeProvider.isDark()
                        ? AppDarkColors.mainColor
                        : AppLightColors.mainText,
                  ),
                ),
              ),

              SettingsItem(
                title: AppLocalizations.of(context)!.logout,
                widget: IconButton(
                  onPressed: () => {
                    Navigator.of(context).pushReplacementNamed(AppRoutes.loginScreenRoute),
                  },
                  icon: Icon(Icons.logout, color: Colors.red, size: 25),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showLanguageModalBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => LanguageBottomSheet(),
    );
  }
}
