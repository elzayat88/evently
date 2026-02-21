import 'package:_04_evently/firebase_utils.dart';
import 'package:_04_evently/l10n/app_localizations.dart';
import 'package:_04_evently/model/event.dart';
import 'package:_04_evently/provider/app_language_provider.dart';
import 'package:_04_evently/provider/app_theme_provider.dart';
import 'package:_04_evently/provider/event_list_provider.dart';
import 'package:_04_evently/utiles/app_assets.dart';
import 'package:_04_evently/utiles/app_colors.dart';
import 'package:_04_evently/utiles/app_routes.dart';
import 'package:_04_evently/utiles/app_style.dart';
import 'package:_04_evently/widgets/custom_textField.dart';
import 'package:_04_evently/widgets/main_button.dart';
import 'package:_04_evently/widgets/tab_widget.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class AddEvent extends StatefulWidget {
  const AddEvent({super.key});

  @override
  State<AddEvent> createState() => _AddEventState();
}

class _AddEventState extends State<AddEvent> {
  int selectedIndex = 0;
  final _formKey = GlobalKey<FormState>();
  String title = '';
  String description = '';
  DateTime? selectedDate;
  String formatDate = '';
  TimeOfDay? selectedTime;
  String formatTime = '';
  String selectedEventsImage = '';
  String selectedEventsName = '';
  late EventListProvider eventListProvider;
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    eventListProvider = Provider.of<EventListProvider>(context);

    List<String> eventsName = [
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

    List<String> eventImgLight = [
      AppAssets.sport,
      AppAssets.birthday,
      AppAssets.meeting,
      AppAssets.game,
      AppAssets.workShop,
      AppAssets.bookClub,
      AppAssets.exhibition,
      AppAssets.holiday,
    ];

    List<String> eventImgDark = [
      AppAssets.sportDark,
      AppAssets.birthdayDark,
      AppAssets.meetingDark,
      AppAssets.gameDark,
      AppAssets.workShopDark,
      AppAssets.bookClubDark,
      AppAssets.exhibitionDark,
      AppAssets.holidayDark,
    ];

    selectedEventsName = eventsName[selectedIndex];
    selectedEventsImage = themeProvider.isDark()
        ? eventImgDark[selectedIndex]
        : eventImgLight[selectedIndex];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).canvasColor,
        title: Text(
          AppLocalizations.of(context)!.add_event,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () =>
              Navigator.pushReplacementNamed(context, AppRoutes.homeRoute),
          icon: Icon(Icons.arrow_back_ios),
          color: Theme.of(context).cardColor,
        ),
      ),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              spacing: height * 0.01,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Theme.of(context).highlightColor),
                  ),
                  child: Image.asset(selectedEventsImage),
                ),

                SizedBox(
                  height: height * 0.06,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                        child: TabWidget(
                          isSelected: selectedIndex == index,
                          selectedColor: Theme.of(context).cardColor,
                          unSelectedColor: Theme.of(context).hintColor,
                          eventName: eventsName[index],
                          selectedTextStyle: AppStyle.medium16White,
                          unselectedTextStyle: Theme.of(
                            context,
                          ).textTheme.headlineMedium!,
                          icon: iconTabs[index],
                          iconSelectedColor: AppLightColors.inputs,
                          iconUnSelectedColor: themeProvider.isDark()
                              ? AppDarkColors.mainColor
                              : AppLightColors.mainColor,
                          selectIcon: selectedIndex == index,
                        ),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(width: width * 0.02);
                    },
                    itemCount: eventsName.length,
                  ),
                ),

                Text(
                  AppLocalizations.of(context)!.title,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),

                CustomTextfield(
                  hint: AppLocalizations.of(context)!.event_title,
                  onChanged: (text) {
                    title = text;
                  },

                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return AppLocalizations.of(
                        context,
                      )!.please_enter_event_title;
                    }
                    return null;
                  },
                ),

                Text(
                  AppLocalizations.of(context)!.description,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),

                CustomTextfield(
                  hint: AppLocalizations.of(context)!.event_description,
                  maxLines: 5,
                  onChanged: (text) {
                    description = text;
                  },

                  validator: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return AppLocalizations.of(
                        context,
                      )!.please_enter_event_desc;
                    }
                    return null;
                  },
                ),

                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          spacing: width * 0.02,
                          children: [
                            Icon(
                              Iconsax.calendar_add_outline,
                              color: Theme.of(context).cardColor,
                            ),
                            Text(
                              AppLocalizations.of(context)!.event_date,
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                          ],
                        ),
                        TextButton(
                          onPressed: () async {
                            var chooseDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime.now(),
                              lastDate: DateTime.now().add(Duration(days: 365)),
                            );

                            selectedDate = chooseDate;
                            if (selectedDate != null) {
                              formatDate = DateFormat(
                                'MMM d, yyyy',
                              ).format(selectedDate!);
                            }

                            setState(() {});
                          },
                          child: Text(
                            selectedDate == null
                                ? AppLocalizations.of(context)!.choose_date
                                : formatDate,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  decoration: TextDecoration.underline,
                                ),
                          ),
                        ),
                      ],
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          spacing: width * 0.02,
                          children: [
                            Icon(
                              Iconsax.clock_1_outline,
                              color: Theme.of(context).cardColor,
                            ),
                            Text(
                              AppLocalizations.of(context)!.event_time,
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                          ],
                        ),
                        TextButton(
                          onPressed: () async {
                            var chooseTime = await showTimePicker(
                              context: context,
                              initialTime: TimeOfDay.now(),
                            );

                            selectedTime = chooseTime;
                            if (selectedTime != null) {
                              formatTime = selectedTime!.format(context);
                            }

                            setState(() {});
                          },
                          child: Text(
                            selectedTime == null
                                ? AppLocalizations.of(context)!.choose_time
                                : formatTime,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  decoration: TextDecoration.underline,
                                ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: height * 0.03),
                    MainButton(
                      mainButtonTitle: AppLocalizations.of(context)!.add_event,
                      mainonPressedButton: addEvent,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void addEvent() {
    if (_formKey.currentState?.validate() == true) {
      Event event = Event(
        eventImages: selectedEventsImage,
        eventName: selectedEventsName,
        eventTitle: title,
        eventDescription: description,
        eventDate: selectedDate!,
        eventTime: formatTime,
      );

      FirebaseUtils.addEventToFireStore(event).timeout(
        Duration(seconds: 1),
        onTimeout: () {
          print('Event Added Successfully');
          eventListProvider.getAllEventFromFireStore();
          Navigator.pop(context);
        },
      );
    }
  }
}
