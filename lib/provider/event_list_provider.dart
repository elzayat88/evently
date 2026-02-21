import 'package:_04_evently/firebase_utils.dart';
import 'package:_04_evently/model/event.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';


class EventListProvider extends ChangeNotifier {
  List<Event> eventList = []; 
  List<Event> filterList = []; 
  int selectedIndex = 0;

  Future<void> getAllEventFromFireStore() async {
    QuerySnapshot<Event> querySnapshot =
        await FirebaseUtils.getEventsCollection().get();
    
    eventList = querySnapshot.docs.map((doc) => doc.data()).toList();
    
    applyFilter(); 
  }

  void applyFilter() {
    if (selectedIndex == 0) {
      filterList = eventList;
    } else {
      filterList = eventList.where((event) {
        return event.eventName == _currentCategoryName; 
      }).toList();
    }
    notifyListeners();
  }

  String _currentCategoryName = "";

  void changeSelectedIndex(int newSelectedIndex, List<String> eventsNameList) {
    selectedIndex = newSelectedIndex;
    _currentCategoryName = eventsNameList[selectedIndex];
    applyFilter();
  }
}