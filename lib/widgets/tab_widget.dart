import 'package:_04_evently/provider/app_language_provider.dart';
import 'package:_04_evently/provider/app_theme_provider.dart';
import 'package:_04_evently/utiles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TabWidget extends StatelessWidget {
  bool isSelected;
  bool selectIcon;
  Color selectedColor;
  Color unSelectedColor;
  Color iconSelectedColor;
  Color iconUnSelectedColor;
  String eventName;
  TextStyle selectedTextStyle;
  TextStyle unselectedTextStyle;
  IconData icon;

  TabWidget({
    super.key,
    required this.isSelected,
    required this.selectedColor,
    required this.unSelectedColor,
    required this.eventName,
    required this.selectedTextStyle,
    required this.unselectedTextStyle,
    required this.icon,
    required this.iconSelectedColor,
    required this.iconUnSelectedColor,
    required this.selectIcon,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: height * 0.01,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: isSelected ? selectedColor : unSelectedColor,
      ),

      child: Row(
        spacing: width * 0.04,
        children: [
          Icon(icon, color: selectIcon ? iconSelectedColor : iconUnSelectedColor),
          Text(
            eventName,
            style: isSelected ? selectedTextStyle : unselectedTextStyle,
          ),
        ],
      ),
    );
  }
}
