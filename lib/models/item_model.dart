import 'package:cloud_firestore/cloud_firestore.dart';

class ItemModel {
  final String id;
  final String title;
  final DateTime createdAt;
  final bool isDone;

  ItemModel({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.isDone,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'createdAt': createdAt,
      'isDone': isDone,
    };
  }

  factory ItemModel.fromMap(String id, Map<String, dynamic> map) {
    return ItemModel(
      id: id,
      title: map['title'] ?? '',
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      isDone: map['isDone'] ?? false, // 🔥 INI PENTING
    );
  }
}
