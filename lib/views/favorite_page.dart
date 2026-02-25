import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/property_controller.dart';
import 'property_detail_page.dart';

class FavorisPage extends StatelessWidget {
  const FavorisPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<PropertyController>(context);
    final favorites = controller.getFavorites();
    final themeColor = Colors.blue.shade900;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Mes Favoris",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor:Colors.blue.shade900,
        elevation: 0,
        centerTitle: true,
      ),
      body: controller.isLoading
          ? Center(child: CircularProgressIndicator(color: themeColor))
          : favorites.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final property = favorites[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PropertyDetailPage(propertyId: property.id),
                    ),
                  );
                },
                child: Row(
                  children: [
                    // Image à gauche
                    Stack(
                      children: [
                        SizedBox(
                          width: 120,
                          height: 120,
                          child: property.imageUrl.isNotEmpty
                              ? Image.network(property.imageUrl, fit: BoxFit.cover)
                              : Container(color: Colors.grey.shade100, child: const Icon(Icons.home)),
                        ),
                      ],
                    ),
                    // Infos à droite
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              property.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "${property.price} USD",
                              style: TextStyle(
                                color: themeColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Icon(Icons.location_on, size: 12, color: Colors.grey.shade600),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    property.location,
                                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.king_bed_outlined, size: 14, color: Colors.grey.shade600),
                                    const SizedBox(width: 4),
                                    Text("${property.bedrooms}", style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                                    const SizedBox(width: 12),
                                    Icon(Icons.bathtub_outlined, size: 14, color: Colors.grey.shade600),
                                    const SizedBox(width: 4),
                                    Text("${property.bathrooms}", style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                                    const SizedBox(width: 12),
                                    Icon(Icons.straighten, size: 14, color: Colors.grey.shade600),
                                    const SizedBox(width: 4),
                                    Text("${property.area.toInt()}m²", style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                                  ],
                                ),
                                IconButton(
                                  icon: const Icon(Icons.favorite, color: Colors.red),
                                  onPressed: () {
                                    controller.toggleFavorite(property);
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // Widget si la liste est vide
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.favorite_border, size: 80, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          const Text(
            "Votre liste est vide",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey),
          ),
          const SizedBox(height: 8),
          const Text(
            "Enregistrez les biens qui vous plaisent\npour les retrouver ici.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}