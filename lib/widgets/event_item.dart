import 'package:_04_evently/model/event.dart';
import 'package:_04_evently/provider/app_language_provider.dart';
import 'package:_04_evently/provider/app_theme_provider.dart';
import 'package:_04_evently/utiles/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EventItem extends StatelessWidget {
 final Event event;
  EventItem({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var languageProvider = Provider.of<AppLanguageProvider>(context);

    return Container(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      width: double.infinity,
      height: height * 0.24,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(event.eventImages)),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).highlightColor, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Theme.of(context).canvasColor,
              border: Border.all(
                color: Theme.of(context).highlightColor,
                width: 2,
              ),
            ),
            child: Text(
              DateFormat('d MMM').format(event.eventDate),
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ),

          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Theme.of(context).canvasColor,
              border: Border.all(
                color: Theme.of(context).highlightColor,
                width: 2,
              ),
            ),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  event.eventTitle,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                Icon(Icons.favorite_outline),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
