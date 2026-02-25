import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../controllers/property_controller.dart';
import '../models/property_model.dart';

class PropertyDetailPage extends StatelessWidget {
  final String propertyId;
  const PropertyDetailPage({super.key, required this.propertyId});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<PropertyController>(context);
    final themeColor = Colors.blue.shade900;

    // Récupérer la propriété depuis la liste si disponible
    Property? propertyFromList;
    try {
      propertyFromList = controller.properties.firstWhere(
        (p) => p.id == propertyId,
      );
    } catch (e) {
      propertyFromList = null;
    }

    // Si la propriété est dans la liste, l'utiliser directement
    if (propertyFromList != null) {
      return _buildDetailView(context, propertyFromList, controller, themeColor);
    }

    // Sinon, charger depuis Firestore
    return FutureBuilder<Property?>(
      future: controller.getProperty(propertyId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            appBar: AppBar(backgroundColor: themeColor),
            body: const Center(child: CircularProgressIndicator()),
          );
        }
        if (!snapshot.hasData || snapshot.data == null) {
          return Scaffold(
            appBar: AppBar(backgroundColor: themeColor),
            body: const Center(child: Text("Bien introuvable")),
          );
        }
        return _buildDetailView(context, snapshot.data!, controller, themeColor);
      },
    );
  }

  Widget _buildDetailView(BuildContext context, Property property, PropertyController controller, Color themeColor) {
    return Scaffold(
      backgroundColor: Colors.white,
      // BottomNavigationBar utilisé comme barre d'action fixe
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
        ),
        child: Row(
          children: [
            // Bouton Favoris
            Consumer<PropertyController>(
              builder: (context, controller, _) {
                final currentUser = FirebaseAuth.instance.currentUser;
                final isFavorite = currentUser != null &&
                    property.favorites.contains(currentUser.uid);
                return Container(
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: themeColor, width: 2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite ? Colors.red : themeColor,
                    ),
                    onPressed: () async {
                      if (currentUser == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Veuillez vous connecter pour gérer les favoris"),
                            backgroundColor: Colors.orange,
                          ),
                        );
                        return;
                      }
                      await controller.toggleFavorite(property);
                    },
                  ),
                );
              },
            ),
            // Bouton WhatsApp
            Expanded(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF25D366), // Couleur WhatsApp
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                icon: const Icon(Icons.chat, color: Colors.white),
                label: const Text(
                  "Contacter sur WhatsApp",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                onPressed: () => _contactAgentViaWhatsApp(context, property),
              ),
            ),
          ],
        ),
      ),
      body: CustomScrollView(
            slivers: [
              // Header avec image immersive
              SliverAppBar(
                expandedHeight: 350,
                pinned: true,
                backgroundColor: themeColor,
                leading: CircleAvatar(
                  backgroundColor: Colors.black,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      property.imageUrl.isNotEmpty
                          ? Image.network(property.imageUrl, fit: BoxFit.cover)
                          : Container(color: Colors.grey.shade200, child: const Icon(Icons.home, size: 100)),
                      // Dégradé pour rendre le texte lisible si besoin
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [Colors.black54, Colors.transparent],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Contenu de la page
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Titre et Prix
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              property.title,
                              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                            ),
                          ),
                          Text(
                            "${property.price} \$",
                            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: themeColor),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.location_on, size: 16, color: Colors.grey),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              property.location,
                              style: const TextStyle(color: Colors.grey, fontSize: 14),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),
                      const Divider(),
                      const SizedBox(height: 15),

                      // Caractéristiques (Icon Grid)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildFeatureIcon(Icons.bed_outlined, "${property.bedrooms} Chbres"),
                          _buildFeatureIcon(Icons.bathtub_outlined, "${property.bathrooms} SdB"),
                          _buildFeatureIcon(Icons.square_foot, "${property.area.toInt()} m²"),
                        ],
                      ),

                      const SizedBox(height: 25),
                      const Divider(),
                      const SizedBox(height: 15),

                      // Informations sur l'agent
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 25,
                            backgroundColor: themeColor.withValues(alpha: 0.1),
                            child: Icon(Icons.person, color: themeColor, size: 28),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  property.agentName,
                                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "Agent Immobilier",
                                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),
                      const Divider(),
                      const SizedBox(height: 15),

                      // Description
                      const Text(
                        "Description",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        property.description,
                        style: TextStyle(fontSize: 16, color: Colors.grey.shade800, height: 1.5),
                      ),

                      const SizedBox(height: 100), // Espace pour ne pas être caché par le bouton fixe
                    ],
                  ),
                ),
              ),
            ],
          ),
    );
  }

  Widget _buildFeatureIcon(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.blue.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.blue.shade900),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
      ],
    );
  }

  Future<void> _contactAgentViaWhatsApp(BuildContext context, Property property) async {
    if (property.agentPhone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Numéro WhatsApp de l'agent non disponible"),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // Nettoyer le numéro de téléphone (enlever les espaces, +, etc.)
    String phoneNumber = property.agentPhone.replaceAll(RegExp(r'[^\d]'), '');
    
    // Si le numéro ne commence pas par l'indicatif, ajouter +243 (RDC) par défaut
    if (!phoneNumber.startsWith('243') && phoneNumber.length < 12) {
      phoneNumber = '243$phoneNumber';
    }
    
    // Message par défaut
    final message = "Bonjour ${property.agentName}, je suis intéressé(e) par le bien : ${property.title} (${property.price} USD)";
    final encodedMessage = Uri.encodeComponent(message);
    
    // URL WhatsApp
    final whatsappUrl = "https://wa.me/$phoneNumber?text=$encodedMessage";
    
    try {
      final uri = Uri.parse(whatsappUrl);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Impossible d'ouvrir WhatsApp. Veuillez vérifier que l'application est installée."),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Erreur : $e"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}