import 'package:_04_evently/l10n/app_localizations.dart';
import 'package:_04_evently/model/event.dart';
import 'package:_04_evently/provider/app_language_provider.dart';
import 'package:_04_evently/provider/app_theme_provider.dart';
import 'package:_04_evently/provider/event_list_provider.dart';
import 'package:_04_evently/utiles/app_colors.dart';
import 'package:_04_evently/utiles/app_style.dart';
import 'package:_04_evently/utiles/app_theme.dart';
import 'package:_04_evently/widgets/event_item.dart';
import 'package:_04_evently/widgets/tab_widget.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:icons_plus/icons_plus.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});
  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  int selectedIndex = 0;
  late EventListProvider eventListProvider;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPersistentFrameCallback((_) {
      eventListProvider.getAllEventFromFireStore();
    });
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    eventListProvider = Provider.of<EventListProvider>(context);
    List<String> eventsName = [
      AppLocalizations.of(context)!.all,
      AppLocalizations.of(context)!.sport,
      AppLocalizations.of(context)!.birthday,
      AppLocalizations.of(context)!.meeting,
      AppLocalizations.of(context)!.gaming,
      AppLocalizations.of(context)!.workShop,
      AppLocalizations.of(context)!.bookClub,
      AppLocalizations.of(context)!.exhibition,
      AppLocalizations.of(context)!.holiday,
    ];
    List iconTabs = [
      Iconsax.element_3_bold,
      Iconsax.activity_bold,
      Iconsax.cake_bold,
      Iconsax.people_bold,
      Iconsax.game_bold,
      Iconsax.briefcase_bold,
      Iconsax.book_1_bold,
      Iconsax.gallery_bold,
      Iconsax.sun_1_bold,
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Column(
          spacing: height * 0.01,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context)!.welcome_back,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            Text(
              'Route Academy',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
          ],
        ),
        actionsPadding: EdgeInsets.symmetric(horizontal: width * 0.027),
        actions: [
          Icon(
            themeProvider.isDark()
                ? Icons.dark_mode_outlined
                : Icons.light_mode_outlined,
            color: Theme.of(context).cardColor,
          ),
          Container(
            alignment: Alignment.center,
            margin: EdgeInsets.symmetric(horizontal: width * 0.027),
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Theme.of(context).cardColor,
            ),
            child: Text(
              languageProvider.appLanguage == 'en' ? "En" : 'Ar',
              style: GoogleFonts.poppins(
                color: AppLightColors.inputs,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: height * 0.03),
            child: DefaultTabController(
              length: eventsName.length,
              child: TabBar(
                isScrollable: true,
                dividerHeight: 0,
                indicatorColor: Colors.transparent,
                labelPadding: EdgeInsets.symmetric(horizontal: width * 0.02),
                tabAlignment: TabAlignment.start,
                onTap: (index) {
                  setState(() {
                    eventListProvider.changeSelectedIndex(index, eventsName);
                  });
                },
                tabs: eventsName.map((eventName) {
                  return TabWidget(
                    eventName: eventName,
                    isSelected:
                        eventListProvider.selectedIndex ==
                        eventsName.indexOf(eventName),
                    selectedColor: Theme.of(context).cardColor,
                    unSelectedColor: Theme.of(context).hintColor,
                    selectedTextStyle: AppStyle.medium16White,
                    unselectedTextStyle: Theme.of(
                      context,
                    ).textTheme.headlineMedium!,
                    icon: iconTabs[eventsName.indexOf(eventName)],
                    selectIcon:
                        eventListProvider.selectedIndex ==
                        iconTabs.indexOf(
                          iconTabs[eventsName.indexOf(eventName)],
                        ),
                    iconSelectedColor: AppLightColors.inputs,
                    iconUnSelectedColor: themeProvider.isDark()
                        ? AppDarkColors.mainColor
                        : AppLightColors.mainColor,
                  );
                }).toList(),
              ),
            ),
          ),
          Expanded(
            child: eventListProvider.filterList.isEmpty
                ? Center(
                    child: Text(
                      AppLocalizations.of(context)!.no_events_found,
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                  )
                : ListView.separated(
                    itemBuilder: (context, index) {
                      return EventItem(
                        event: eventListProvider.filterList[index],
                      );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(height: height * 0.02);
                    },
                    itemCount: eventListProvider.filterList.length,
                  ),
          ),
        ],
      ),
    );
  }
}
