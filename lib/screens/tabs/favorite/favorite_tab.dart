import 'package:_04_evently/l10n/app_localizations.dart';
import 'package:_04_evently/provider/app_language_provider.dart';
import 'package:_04_evently/provider/app_theme_provider.dart';
import 'package:_04_evently/widgets/custom_textField.dart';
import 'package:_04_evently/widgets/event_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_launcher_icons/main.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:provider/provider.dart';
import 'package:icons_plus/icons_plus.dart';

class FavoriteTab extends StatelessWidget {
  const FavoriteTab({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var languageProvider = Provider.of<AppLanguageProvider>(context);

    return Scaffold(
      // appBar: AppBar(
      //   backgroundColor: Colors.transparent,
      //   title: CustomTextfield(
      //     hint: AppLocalizations.of(context)!.searchforevent,
      //     suffixIcon: Icon(Iconsax.search_normal_1_outline),
      //   ),
      // ),
      body: ListView.separated(
        padding: EdgeInsets.only(top: height * 0.03),
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: CustomTextfield(
                hint: AppLocalizations.of(context)!.searchforevent,
                suffixIcon: Icon(Iconsax.search_normal_1_outline),
              ),
            );
          }
          return Container();
        },
        separatorBuilder: (context, index) {
          return SizedBox(height: height * 0.02);
        },
        itemCount: 21, // زودنا 1 علشان السيرش
      ),
    );
  }
}





/* 

Column(
        children: [
          SizedBox(height: height * 0.03,),

          Padding(
            padding:EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: CustomTextfield(
              hint: AppLocalizations.of(context)!.searchforevent,
              suffixIcon: Icon(Iconsax.search_normal_1_outline),
            ),
          ),

          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) {
                return EventItem();
              },
          
              separatorBuilder: (context, index) {
                return SizedBox(height: height * 0.02);
              },
          
              itemCount: 20,
            ),
          ),
        ],
      ),

*/