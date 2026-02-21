
class Event {
  String id;
  String eventImages;
  String eventName;
  String eventTitle;
  String eventDescription;
  DateTime eventDate;
  String eventTime;
  bool isFavorite;

  static const String collectionName = 'Events';


  Event({
    this.id = '',
    required this.eventImages,
    required this.eventName,
    required this.eventTitle,
    required this.eventDescription,
    required this.eventDate,
    required this.eventTime,
    this.isFavorite = false,
  });

  Map<String, dynamic> toFireStore() {
    return {
      'id': id,
      'eventImages': eventImages,
      'eventName': eventName,
      'eventTitle': eventTitle,
      'eventDescription': eventDescription,
      'eventDate': eventDate.millisecondsSinceEpoch,
      'eventTime': eventTime,
      'isFavorite': isFavorite,
    };
  }

  Event.formFireStore(Map<String, dynamic> data) : this(
   id: data['id'],
   eventImages: data['eventImages'],
   eventName: data['eventName'],
   eventTitle: data['eventTitle'],
   eventDescription: data['eventDescription'],
   eventDate: DateTime.fromMillisecondsSinceEpoch(data['eventDate']),
   eventTime: data['eventTime'],
   isFavorite: data['isFavorite']

  );
}
