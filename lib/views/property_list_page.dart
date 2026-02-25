import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../controllers/property_controller.dart';
import 'property_detail_page.dart';
import 'property_add_page.dart';
import '../utils/locations_data.dart';

class PropertyListPage extends StatefulWidget {
  const PropertyListPage({super.key});

  @override
  State<PropertyListPage> createState() => _PropertyListPageState();
}

class _PropertyListPageState extends State<PropertyListPage> {
  @override
  void initState() {
    super.initState();
    // Charger les données dès que la page est créée
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PropertyController>(context, listen: false).fetchProperties();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<PropertyController>(context);
    final currentUser = FirebaseAuth.instance.currentUser;
    final themeColor = Colors.blue.shade900;

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          "Découvrir des biens",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: themeColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list, color: Colors.white),
            onPressed: () async {
              final result = await showDialog<Map<String, dynamic>>(
                context: context,
                builder: (context) => const AdvancedFilterDialog(),
              );
              if (result != null) {
                final min = result['min'] as double? ?? 0;
                final max = result['max'] as double? ?? 500000;
                final location = result['location'] as String? ?? '';
                controller.setFilteredProperties(
                  controller.filterByPriceAndLocation(min, max, location),
                );
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: () {
              controller.resetFilters();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Filtres réinitialisés"),
                  duration: Duration(seconds: 1),
                ),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: themeColor,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const PropertyAddPage()),
          );
        },
      ),
      body: controller.isLoading
          ? Center(child: CircularProgressIndicator(color: themeColor))
          : ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        itemCount: controller.filteredProperties.length,
        itemBuilder: (context, index) {
          final property = controller.filteredProperties[index];
          final isFavorite = currentUser != null &&
              property.favorites.contains(currentUser.uid);

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PropertyDetailPage(propertyId: property.id),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                        child: property.imageUrl.isNotEmpty
                            ? Image.network(
                          property.imageUrl,
                          height: 200,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        )
                            : Container(
                          height: 200,
                          width: double.infinity,
                          color: Colors.grey.shade200,
                          child: const Icon(Icons.home, size: 50, color: Colors.grey),
                        ),
                      ),
                      // Badge Prix
                      Positioned(
                        top: 15,
                        left: 15,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: themeColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            "${property.price} USD",
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      // Bouton Supprimer
                      Positioned(
                        top: 10,
                        right: 60,
                        child: CircleAvatar(
                          backgroundColor: Colors.white.withOpacity(0.9),
                          child: IconButton(
                            icon: const Icon(Icons.delete_outline, color: Colors.red),
                            onPressed: () => _confirmDelete(context, controller, property.id),
                          ),
                        ),
                      ),
                      // Bouton Favoris
                      Positioned(
                        top: 10,
                        right: 10,
                        child: CircleAvatar(
                          backgroundColor: Colors.white.withOpacity(0.9),
                          child: IconButton(
                            icon: Icon(
                              isFavorite ? Icons.favorite : Icons.favorite_border,
                              color: Colors.red,
                            ),
                            onPressed: () async {
                              if (currentUser == null) {
                                _showLoginWarning(context);
                                return;
                              }
                              await controller.toggleFavorite(property);
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          property.title,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 5),
                        Row(
                          children: [
                            Icon(Icons.location_on, size: 16, color: Colors.grey.shade600),
                            const SizedBox(width: 4),
                            Text(property.location, style: TextStyle(color: Colors.grey.shade600)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        const Divider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildIconInfo(Icons.king_bed_outlined, "${property.bedrooms} Chbres"),
                            _buildIconInfo(Icons.bathtub_outlined, "${property.bathrooms} SdB"),
                            _buildIconInfo(Icons.straighten, "${property.area} m²"),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.person, size: 14, color: Colors.grey.shade600),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                property.agentName,
                                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildIconInfo(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey.shade700),
        const SizedBox(width: 4),
        Text(label, style: TextStyle(color: Colors.grey.shade700, fontSize: 13)),
      ],
    );
  }

  void _confirmDelete(BuildContext context, PropertyController controller, String id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Supprimer l'annonce ?"),
        content: const Text("Êtes-vous sûr de vouloir supprimer ce bien ?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Annuler")),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await controller.deleteProperty(id);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Bien supprimé avec succès")),
                );
              }
            },
            child: const Text("Supprimer", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showLoginWarning(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Veuillez vous connecter pour gérer les favoris"),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.blue.shade900,
      ),
    );
  }
}

// --- Dialogue de filtre avancé (prix et lieu) ---
class AdvancedFilterDialog extends StatefulWidget {
  const AdvancedFilterDialog({super.key});

  @override
  State<AdvancedFilterDialog> createState() => _AdvancedFilterDialogState();
}

class _AdvancedFilterDialogState extends State<AdvancedFilterDialog> {
  RangeValues _currentRange = const RangeValues(0, 500000);
  final TextEditingController _locationController = TextEditingController();
  String? _selectedLocation;

  @override
  void dispose() {
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Filtres avancés", style: TextStyle(fontWeight: FontWeight.bold)),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Filtre par prix
            const Text("Prix (USD)", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
            const SizedBox(height: 8),
            Text(
              "De ${_currentRange.start.toInt()} USD à ${_currentRange.end.toInt()} USD",
              style: TextStyle(color: Colors.blue.shade900, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 10),
            RangeSlider(
              values: _currentRange,
              min: 0,
              max: 500000,
              divisions: 100,
              labels: RangeLabels(
                "${_currentRange.start.toInt()} USD",
                "${_currentRange.end.toInt()} USD",
              ),
              onChanged: (values) => setState(() => _currentRange = values),
            ),
            const SizedBox(height: 24),
            // Filtre par lieu
            const Text("Lieu", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _selectedLocation,
              decoration: InputDecoration(
                hintText: "Sélectionner une localisation",
                prefixIcon: const Icon(Icons.location_on),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.grey.shade50,
              ),
              items: [
                const DropdownMenuItem<String>(
                  value: null,
                  child: Text("Toutes les localisations"),
                ),
                ...LocationData.availableLocations.map((loc) {
                  return DropdownMenuItem<String>(
                    value: loc,
                    child: Row(
                      children: [
                        Icon(Icons.place, size: 18, color: Colors.blue.shade900),
                        const SizedBox(width: 8),
                        Text(loc),
                      ],
                    ),
                  );
                }),
              ],
              onChanged: (String? value) {
                setState(() {
                  _selectedLocation = value;
                  if (value != null) {
                    _locationController.text = value;
                  } else {
                    _locationController.clear();
                  }
                });
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _locationController,
              decoration: InputDecoration(
                hintText: "Ou rechercher par texte...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.grey.shade50,
              ),
              onChanged: (value) {
                if (value.isEmpty) {
                  setState(() {
                    _selectedLocation = null;
                  });
                }
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Annuler"),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue.shade900,
            foregroundColor: Colors.white,
          ),
          onPressed: () => Navigator.pop(context, {
            'min': _currentRange.start,
            'max': _currentRange.end,
            'location': _locationController.text.trim(),
          }),
          child: const Text("Appliquer"),
        ),
      ],
    );
  }
}