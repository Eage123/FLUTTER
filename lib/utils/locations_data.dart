// Liste des localisations disponibles
class LocationData {
  // Liste des localisations prédéfinies
  static const List<String> availableLocations = [
    'Bandal',
    'Kintambo',
    'Lingwala',
  ];

  // Vérifier si une localisation existe
  static bool isValidLocation(String location) {
    return availableLocations.any((loc) => loc.toLowerCase() == location.toLowerCase());
  }

  // Récupérer toutes les localisations
  static List<String> getAllLocations() {
    return List.from(availableLocations);
  }
}
