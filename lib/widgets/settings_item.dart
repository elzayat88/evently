import 'package:flutter/material.dart';

// ignore: must_be_immutable
class SettingsItem extends StatelessWidget {
  String title;
  Widget widget;
  SettingsItem({super.key, required this.title, required this.widget});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: width * 0.01,
        horizontal: height * 0.02,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).highlightColor, width: 2)
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          widget,
        ],
      ),
    );
  }
}
