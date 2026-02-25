import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb, debugPrint;
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../controllers/property_controller.dart';
import '../models/property_model.dart';
import '../utils/agents_data.dart';
import '../utils/locations_data.dart';

class PropertyAddPage extends StatefulWidget {
  const PropertyAddPage({super.key});

  @override
  State<PropertyAddPage> createState() => _PropertyAddPageState();
}

class _PropertyAddPageState extends State<PropertyAddPage> {
  final _formKey = GlobalKey<FormState>();
  String title = '';
  String description = '';
  double area = 0.0;
  String location = '';
  int bedrooms = 0;
  int bathrooms = 1;
  double price = 0;
  String agentName = '';
  String agentPhone = '';
  Agent? selectedAgent;
  String? selectedLocation;

  Uint8List? _imageBytes;
  final _picker = ImagePicker();
  bool _isUploading = false;

  // Fonction pour choisir l'image
  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 70);
    if (pickedFile != null) {
      // Utiliser readAsBytes() qui fonctionne sur toutes les plateformes
      final bytes = await pickedFile.readAsBytes();
      setState(() {
        _imageBytes = bytes;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<PropertyController>(context);
    final themeColor = Colors.white;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Nouvelle Annonce", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor:  Colors.blue.shade900,
        elevation: 0,
        iconTheme: IconThemeData(color: themeColor),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Photos du bien", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 15),

              // Zone d'upload d'image
              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.grey.shade300, width: 2),
                  ),
                  child: _imageBytes != null
                      ? ClipRRect(
                    borderRadius: BorderRadius.circular(13),
                    child: Image.memory(_imageBytes!, fit: BoxFit.cover),
                  )
                      : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add_a_photo_outlined, size: 50, color: Colors.grey.shade400),
                      const SizedBox(height: 10),
                      const Text("Ajouter une photo principale", style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),
              const Text("Détails du bien", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 15),

              // Champ Titre
              _buildTextField(
                label: "Titre de l'annonce",
                hint: "Ex: Villa moderne avec piscine",
                onSaved: (val) => title = val!,
              ),

              const SizedBox(height: 20),

              // Champ Prix
              _buildTextField(
                label: "Prix (USD)",
                hint: "Ex: 250000",
                isNumber: true,
                onSaved: (val) => price = double.parse(val!),
              ),

              const SizedBox(height: 20),

              // Sélection de la localisation
              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: "Localisation",
                  hintText: "Choisir une localisation",
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  prefixIcon: const Icon(Icons.location_on),
                ),
                value: selectedLocation,
                items: LocationData.availableLocations.map((loc) {
                  return DropdownMenuItem<String>(
                    value: loc,
                    child: Row(
                      children: [
                        Icon(Icons.place, size: 20, color: Colors.blue.shade900),
                        const SizedBox(width: 12),
                        Text(
                          loc,
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (String? loc) {
                  setState(() {
                    selectedLocation = loc;
                    if (loc != null) {
                      location = loc;
                    } else {
                      location = '';
                    }
                  });
                },
                validator: (val) {
                  if (val == null && location.isEmpty) {
                    return "Veuillez sélectionner une localisation ou saisir manuellement";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Option pour saisir manuellement une localisation
              ExpansionTile(
                title: const Text("Ou saisir une autre localisation", style: TextStyle(fontSize: 14)),
                children: [
                  const SizedBox(height: 10),
                  _buildTextField(
                    label: "Autre localisation",
                    hint: "Ex: Kinshasa, Gombe",
                    onSaved: (val) {
                      if (val != null && val.isNotEmpty && selectedLocation == null) {
                        location = val;
                      }
                    },
                    initialValue: selectedLocation == null ? location : '',
                    isRequired: false,
                  ),
                  const SizedBox(height: 10),
                ],
              ),

              const SizedBox(height: 20),

              // Champ Chambres
              _buildTextField(
                label: "Nombre de chambres",
                hint: "Ex: 3",
                isNumber: true,
                onSaved: (val) => bedrooms = int.parse(val!),
              ),

              const SizedBox(height: 20),

              // Champ Salles de bain
              _buildTextField(
                label: "Nombre de salles de bain",
                hint: "Ex: 2",
                isNumber: true,
                onSaved: (val) => bathrooms = int.parse(val!),
              ),

              const SizedBox(height: 20),

              // Champ Surface
              _buildTextField(
                label: "Surface (m²)",
                hint: "Ex: 150",
                isNumber: true,
                onSaved: (val) => area = double.parse(val!),
              ),

              const SizedBox(height: 20),

              // Champ Description
              _buildTextField(
                label: "Description",
                hint: "Décrivez les atouts de votre bien...",
                maxLines: 4,
                onSaved: (val) => description = val!,
              ),

              const SizedBox(height: 30),
              const Text("Informations de l'agent", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 15),

              // Sélection de l'agent
              DropdownButtonFormField<Agent>(
                decoration: InputDecoration(
                  labelText: "Sélectionner un agent",
                  hintText: "Choisir un agent",
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  prefixIcon: const Icon(Icons.person),
                ),
                value: selectedAgent,
                items: AgentsData.availableAgents.map((agent) {
                  return DropdownMenuItem<Agent>(
                    value: agent,
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: Colors.blue.shade900.withValues(alpha: 0.1),
                          child: Text(
                            agent.name[0].toUpperCase(),
                            style: TextStyle(
                              color: Colors.blue.shade900,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              agent.name,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              agent.phone,
                              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (Agent? agent) {
                  setState(() {
                    selectedAgent = agent;
                    if (agent != null) {
                      agentName = agent.name;
                      agentPhone = agent.phone;
                    } else {
                      // Réinitialiser si l'agent est désélectionné
                      agentName = '';
                      agentPhone = '';
                    }
                  });
                },
                validator: (val) {
                  // Si aucun agent n'est sélectionné et que les champs manuels sont vides
                  if (val == null && agentName.isEmpty && agentPhone.isEmpty) {
                    return "Veuillez sélectionner un agent ou saisir manuellement";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Option pour saisir manuellement un agent
              ExpansionTile(
                title: const Text("Ou saisir manuellement", style: TextStyle(fontSize: 14)),
                children: [
                  const SizedBox(height: 10),
                  // Champ Nom de l'agent
                  _buildTextField(
                    label: "Nom de l'agent",
                    hint: "Ex: Jean Dupont",
                    onSaved: (val) {
                      if (val != null && val.isNotEmpty && selectedAgent == null) {
                        agentName = val;
                      }
                    },
                    initialValue: selectedAgent == null ? agentName : '',
                    isRequired: false,
                  ),
                  const SizedBox(height: 15),
                  // Champ Téléphone WhatsApp
                  _buildTextField(
                    label: "Téléphone WhatsApp",
                    hint: "Ex: +243900000000",
                    isNumber: true,
                    onSaved: (val) {
                      if (val != null && val.isNotEmpty && selectedAgent == null) {
                        agentPhone = val;
                      }
                    },
                    initialValue: selectedAgent == null ? agentPhone : '',
                    isRequired: false,
                  ),
                  const SizedBox(height: 10),
                ],
              ),

              const SizedBox(height: 40),

              // Bouton Publier
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade900,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: _isUploading ? null : () async {
                    // Vérifier qu'un agent est sélectionné ou saisi
                    if (selectedAgent == null && agentName.isEmpty && agentPhone.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Veuillez sélectionner un agent ou saisir les informations manuellement")),
                      );
                      return;
                    }

                    // Vérifier qu'une localisation est sélectionnée ou saisie
                    if (selectedLocation == null && location.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Veuillez sélectionner une localisation ou saisir manuellement")),
                      );
                      return;
                    }

                    if (_formKey.currentState!.validate()) {
                      if (_imageBytes == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Veuillez ajouter une photo")),
                        );
                        return;
                      }

                      setState(() => _isUploading = true);
                      _formKey.currentState!.save();

                      try {
                        // 1. Logique d'upload d'image vers votre storage (ex: Firebase)
                        // String url = await controller.uploadImage(_imageFile!);
                        String url = "https://picsum.photos/800"; // Simulation URL

                        // 2. Ajout du bien
                        // Utiliser l'agent sélectionné ou les valeurs manuelles
                        final finalAgentName = selectedAgent != null 
                            ? selectedAgent!.name 
                            : (agentName.isNotEmpty ? agentName : 'Agent Immobilier');
                        final finalAgentPhone = selectedAgent != null 
                            ? selectedAgent!.phone 
                            : agentPhone;

                        // Utiliser la localisation sélectionnée ou la valeur manuelle
                        final finalLocation = selectedLocation != null 
                            ? selectedLocation! 
                            : location;

                        await controller.addProperty(
                          Property(
                            id: '',
                            title: title,
                            description: description,
                            price: price,
                            location: finalLocation,
                            area: area,
                            bedrooms: bedrooms,
                            bathrooms: bathrooms,
                            agentName: finalAgentName,
                            agentPhone: finalAgentPhone,
                            imageUrl: url,
                          ),
                        );

                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Annonce publiée avec succès !"),
                              backgroundColor: Colors.green,
                            ),
                          );
                          Navigator.pop(context);
                        }
                      } catch (e) {
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Erreur lors de la publication : $e"),
                              backgroundColor: Colors.red,
                              duration: const Duration(seconds: 5),
                            ),
                          );
                        }
                        debugPrint("Erreur publication: $e");
                      } finally {
                        if (mounted) {
                          setState(() => _isUploading = false);
                        }
                      }
                    }
                  },
                  child: _isUploading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Publier l'annonce", style: TextStyle(fontSize: 18, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget utilitaire pour les champs de texte
  Widget _buildTextField({
    required String label,
    required String hint,
    bool isNumber = false,
    int maxLines = 1,
    required Function(String?) onSaved,
    String? initialValue,
    bool isRequired = true,
  }) {
    return TextFormField(
      initialValue: initialValue,
      maxLines: maxLines,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
      ),
      validator: isRequired 
          ? (val) => val == null || val.isEmpty ? "Ce champ est requis" : null
          : null,
      onSaved: onSaved,
    );
  }
}