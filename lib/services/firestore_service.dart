import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/item_model.dart';

class FirestoreService {
  final CollectionReference _items =
      FirebaseFirestore.instance.collection('items');

  // CREATE
  Future<void> addItem(String title) async {
    await _items.add({
      'title': title,
      'createdAt': DateTime.now(),
      'isDone': false,
    });
  }

  // READ
 Stream<List<ItemModel>> getItems() {
  return _items
      .orderBy('createdAt', descending: true)
      .snapshots()
      .map((snapshot) {
    return snapshot.docs.map((doc) {
      return ItemModel.fromMap(
        doc.id,
        doc.data() as Map<String, dynamic>,
      );
    }).toList();
  });
}


  // UPDATE STATUS
  Future<void> updateStatus(String id, bool isDone) async {
    await _items.doc(id).update({'isDone': isDone});
  }

  // UPDATE TITLE
  Future<void> updateTitle(String id, String title) async {
    await _items.doc(id).update({'title': title});
  }

  // DELETE
  Future<void> deleteItem(String id) async {
    await _items.doc(id).delete();
  }
}

