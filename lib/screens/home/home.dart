import 'package:_04_evently/l10n/app_localizations.dart';
import 'package:_04_evently/screens/tabs/favorite/favorite_tab.dart';
import 'package:_04_evently/screens/tabs/home/home_tab.dart';
import 'package:_04_evently/screens/tabs/profile/profile_tab.dart';
import 'package:_04_evently/utiles/app_colors.dart';
import 'package:_04_evently/utiles/app_routes.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  var cIndex = 0;
  List tabs = <Widget>[HomeTab(), FavoriteTab(), ProfileTab()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: cIndex,
        onTap: (index) {
          setState(() {
            cIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(cIndex == 0 ? Icons.home : Icons.home_outlined),
            label: AppLocalizations.of(context)!.home,
          ),
          BottomNavigationBarItem(
            icon: Icon(cIndex == 1 ? Icons.favorite : Icons.favorite_outline),
            label: AppLocalizations.of(context)!.favorite,
          ),
          BottomNavigationBarItem(
            icon: Icon(cIndex == 2 ? Icons.person : Icons.person_outline),
            label: AppLocalizations.of(context)!.profile,
          ),
        ],
      ),

      body: tabs[cIndex],

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed(AppRoutes.addEventScreenRoute);
        },
        child: Icon(Icons.add, color: AppLightColors.inputs),
      ),
    );
  }
}
