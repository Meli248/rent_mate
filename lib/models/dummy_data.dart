class PropertyModel {
  final String title;
  final String location;

  const PropertyModel({required this.title, required this.location});
}

class RoommateModel {
  final String name;
  final String location;

  const RoommateModel({required this.name, required this.location});
}

const lstProperties = [
  PropertyModel(title: 'Sunny 2BHK Flat', location: 'Jhamsikhel, Lalitpur'),
  PropertyModel(title: 'Cozy Single Room', location: 'Baneshwor, Kathmandu'),
];

const lstRoommates = [
  RoommateModel(name: 'Salifa Shrestha', location: 'Ason, Kathmandu'),
  RoommateModel(name: 'Riya Shrestha', location: 'Baneshwor, Kathmandu'),
  RoommateModel(name: 'Melisha Shakya', location: 'Mangalbazar, Patan'),
];
