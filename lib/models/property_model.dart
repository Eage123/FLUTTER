// lib/models/property_model.dart
import 'package:cloud_firestore/cloud_firestore.dart';

class Property {
  String id;
  String title;
  String description;
  String imageUrl;
  double price;
  String location;
  int bedrooms;
  int bathrooms; // Ajout du nombre de salles de bain
  double area;
  List<String> favorites; // pour les favoris
  String agentName; // Nom de l'agent
  String agentPhone; // Numéro WhatsApp de l'agent

  Property({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.location,
    required this.bedrooms,
    required this.area,
    List<String>? favorites,
    this.bathrooms = 1,
    this.agentName = 'Agent Immobilier',
    this.agentPhone = '',
  }) : favorites = favorites ?? [];

  // Convertir un document Firestore en Property
  factory Property.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Property(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      location: data['location'] ?? '',
      bedrooms: (data['bedrooms'] ?? 0),
      bathrooms: (data['bathrooms'] ?? 1),
      area: (data['area'] ?? 0).toDouble(),
      favorites: List<String>.from(data['favorites'] ?? []),
      agentName: data['agentName'] ?? 'Agent Immobilier',
      agentPhone: data['agentPhone'] ?? '',
    );
  }

  // Convertir Property en Map pour Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'price': price,
      'location': location,
      'bedrooms': bedrooms,
      'bathrooms': bathrooms,
      'area': area,
      'favorites': favorites,
      'agentName': agentName,
      'agentPhone': agentPhone,
    };
  }
}