import 'package:firebase_database/firebase_database.dart';

import '../models/dummy_items.dart';
import '../models/item.dart';

class ItemService {
  final DatabaseReference _items = FirebaseDatabase.instance.ref('items');

  Future<void> seedIfEmpty() async {
    try {
      final snapshot = await _items.get();
      if (snapshot.exists) return;

      for (final item in buildDummyItems()) {
        await _items.push().set(item.toMap());
      }
    } catch (_) {
    }
  }

  Future<void> addItem(Item item) async {
    await _items.push().set(item.toMap());
  }

  Stream<List<Item>> watchItems() {
    return _items.onValue.map((event) {
      final raw = event.snapshot.value;
      if (raw == null) return <Item>[];

      final nodes = Map<Object?, Object?>.from(raw as Map);
      final items = nodes.entries.map((entry) {
        final data = Map<String, dynamic>.from(entry.value as Map);
        return Item.fromMap(entry.key as String, data);
      }).toList();

      items.sort((a, b) => b.date.compareTo(a.date));
      return items;
    });
  }

  Future<void> markClaimed(String id) async {
    await _items.child(id).update({'claimed': true});
  }

  Future<void> deleteItem(String id) async {
    await _items.child(id).remove();
  }
}