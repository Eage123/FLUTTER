import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/auth_controller.dart';
import '../widgets/auth_text_field.dart';

class RegisterView extends StatelessWidget {
  RegisterView({super.key});

  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final confirmCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthController>(context);
    final themeColor = Colors.blue.shade900;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: themeColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text(
                "Créer un compte",
                style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: themeColor
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Rejoignez-nous pour découvrir des opportunités immobilières exclusives.",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 40),

              // Formulaire
              AuthTextField(
                  label: "Nom complet",
                  controller: nameCtrl,
                  icon: Icons.person_outline
              ),
              const SizedBox(height: 16),
              AuthTextField(
                  label: "Adresse Email",
                  controller: emailCtrl,
                  icon: Icons.email_outlined
              ),
              const SizedBox(height: 16),
              AuthTextField(
                  label: "Mot de passe",
                  controller: passCtrl,
                  icon: Icons.lock_outline,
                  obscure: true
              ),
              const SizedBox(height: 16),
              AuthTextField(
                  label: "Confirmer le mot de passe",
                  controller: confirmCtrl,
                  icon: Icons.lock_reset_outlined,
                  obscure: true
              ),

              const SizedBox(height: 40),

              // Bouton d'inscription
              auth.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: themeColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)
                    ),
                    elevation: 2,
                  ),
                  onPressed: () async {
                    if (passCtrl.text != confirmCtrl.text) {
                      _showSnackBar(context, "Les mots de passe ne correspondent pas");
                      return;
                    }

                    final success = await auth.register(
                      name: nameCtrl.text.trim(),
                      email: emailCtrl.text.trim(),
                      password: passCtrl.text.trim(),
                    );

                    if (success) {
                      if (context.mounted) Navigator.pop(context);
                    } else {
                      if (context.mounted) {
                        _showSnackBar(context, auth.errorMessage ?? "Erreur lors de l'inscription");
                      }
                    }
                  },
                  child: const Text(
                    "S'inscrire",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Lien de retour
              Center(
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text.rich(
                    TextSpan(
                      text: "Déjà membre ? ",
                      style: const TextStyle(color: Colors.grey),
                      children: [
                        TextSpan(
                          text: "Connectez-vous",
                          style: TextStyle(color: themeColor, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Utilitaire pour afficher les erreurs proprement
  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}