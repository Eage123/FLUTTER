import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:immo_vente/models/property_model.dart';

class PropertyController with ChangeNotifier {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  List<Property> _filteredProperties = [];
  List<Property> _properties = [];
  List<Property> get properties => _properties;
  List<Property> get filteredProperties => _filteredProperties;

  bool isLoading = false;

  Future<void> fetchProperties() async {
    isLoading = true;
    notifyListeners();

    try {
      final snapshot = await _db.collection('properties').get();
      _properties = snapshot.docs.map((doc) => Property.fromFirestore(doc)).toList();

      _filteredProperties = List.from(_properties);
    } catch (e) {
      debugPrint("Erreur : $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addProperty(Property property) async {
    await _db.collection('properties').add(property.toMap());
    await fetchProperties();
  }

  Future<Property?> getProperty(String id) async {
    final doc = await _db.collection('properties').doc(id).get();
    if (!doc.exists) return null;
    return Property.fromFirestore(doc);
  }
  Future<void> deleteProperty(String id) async {
    try {
      await _db.collection('properties').doc(id).delete();
      _properties.removeWhere((p) => p.id == id);
      _filteredProperties.removeWhere((p) => p.id == id);
      notifyListeners();
    } catch (e) {
      debugPrint("Erreur suppression: $e");
    }
  }


  Future<void> toggleFavorite(Property property) async {
    final user = _auth.currentUser;
    if (user == null) return;

    final uid = user.uid;
    final docRef = _db.collection('properties').doc(property.id);

    try {
      if (property.favorites.contains(uid)) {
        property.favorites.remove(uid);
      } else {
        property.favorites.add(uid);
      }

      // Mettre à jour Firestore
      await docRef.update({'favorites': property.favorites});
      notifyListeners();
    } catch (e) {
      debugPrint("Error toggling favorite: $e");
    }
  }


  List<Property> filterByPrice(double min, double max) {
    return properties.where((p) => p.price >= min && p.price <= max).toList();
  }

  List<Property> filterByLocation(String location) {
    if (location.isEmpty) return properties;
    return properties.where((p) => 
      p.location.toLowerCase().contains(location.toLowerCase())
    ).toList();
  }

  List<Property> filterByPriceAndLocation(double min, double max, String location) {
    var filtered = properties.where((p) => p.price >= min && p.price <= max).toList();
    if (location.isNotEmpty) {
      filtered = filtered.where((p) => 
        p.location.toLowerCase().contains(location.toLowerCase())
      ).toList();
    }
    return filtered;
  }

  void resetFilters() {
    _filteredProperties = List.from(_properties);
    notifyListeners();
  }

  void setFilteredProperties(List<Property> filtered) {
    _filteredProperties = filtered;
    notifyListeners();
  }



  List<Property> getFavorites() {
    final user = _auth.currentUser;
    if (user == null) return [];
    return properties.where((p) => p.favorites.contains(user.uid)).toList();
  }
}