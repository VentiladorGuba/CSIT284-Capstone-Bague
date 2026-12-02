import 'item.dart';

List<Item> buildDummyItems(){
  final now =DateTime.now();

  return[
    Item(
      id: '1',
      title: 'Black Wireless Earbuds',
      description: 'Vention brand with scratch on the lid',
      type: ItemType.lost,
      category: ItemCategory.electronic,
      location: 'Library, Computer Terminal',
      date: now.subtract(const Duration(days: 1)),
      contactName: 'Judas Amats',
      contactInfo: '0923-123-4567',
    ),

    Item(
      id: '2',
      title: 'Calculus Textbook',
      description: 'Thick blue textbook with name written inside the cover.',
      type: ItemType.found,
      category: ItemCategory.book,
      location: 'Room 204, NGL Building',
      date: now.subtract(const Duration(days: 2)),
      contactName: 'Jun Reyes',
      contactInfo: 'jun.reyes@school.edu',
    ),

    Item(
      id: '3',
      title: 'Grey Hoodie',
      description: 'Size M grey hoodie with a small logo on the chest.',
      type: ItemType.lost,
      category: ItemCategory.clothing,
      location: 'Gym bleachers',
      date: now.subtract(const Duration(days: 3)),
      contactName: 'Paolo Lim',
      contactInfo: '0928-555-0192',
    ),

    Item(
      id: '4',
      title: 'Silver Wristwatch',
      description: 'Analog watch with a brown leather strap.',
      type: ItemType.found,
      category: ItemCategory.accessory,
      location: 'Restroom, RTL Building',
      date: now.subtract(const Duration(days: 4)),
      contactName: 'Clarisse Go',
      contactInfo: 'clarisse.go@school.edu',
    ),
    
    Item(
      id: '5',
      title: 'Umbrella (Blue)',
      description: 'Large navy umbrella with a wooden handle.',
      type: ItemType.found,
      category: ItemCategory.other,
      location: 'Lobby chairs',
      date: now.subtract(const Duration(days: 5)),
      contactName: 'Front Desk',
      contactInfo: 'Local 100',
      claimed: true,
    ),

    Item(
      id: '6',
      title: 'Prescription Glasses',
      description: 'Black rectangular frames in a green case.',
      type: ItemType.lost,
      category: ItemCategory.accessory,
      location: 'Auditorium',
      date: now.subtract(const Duration(days: 2, hours: 3)),
      contactName: 'Liza Ramos',
      contactInfo: '0915-882-4410',
    ),

    Item(
      id: '7',
      title: 'Water Bottle (Teal)',
      description: 'Insulated teal bottle with stickers on the side.',
      type: ItemType.found,
      category: ItemCategory.other,
      location: 'Basketball court',
      date: now.subtract(const Duration(hours: 20)),
      contactName: 'Coach Dizon',
      contactInfo: '0917-300-1122',
    ),

    Item(
      id: '8',
      title: 'Phone Charger & Cable',
      description: 'White 20W charger with a braided USB-C cable.',
      type: ItemType.found,
      category: ItemCategory.electronic,
      location: 'Library, charging area',
      date: now.subtract(const Duration(days: 3, hours: 4)),
      contactName: 'Library Desk',
      contactInfo: 'Local 120',
    ),

    Item(
      id: '9',
      title: 'Library Card',
      description: 'Library card with the name partially worn off.',
      type: ItemType.lost,
      category: ItemCategory.id,
      location: 'Near Registrar',
      date: now.subtract(const Duration(days: 7)),
      contactName: 'Mark Dela Cruz',
      contactInfo: '0906-445-7788',
    ),

    Item(
      id: '10',
      title: 'Student ID - Ana Cruz',
      description: 'Found near the cafeteria entrance. Please claim with another ID.',
      type: ItemType.found,
      category: ItemCategory.id,
      location: 'Cafeteria entrance',
      date: now.subtract(const Duration(hours: 5)),
      contactName: 'Security Office',
      contactInfo: 'Local 101',
    ),

  ];
}