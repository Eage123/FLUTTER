import 'package:flutter/material.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  bool _notificationsEnabled = true;
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    final themeColor = Colors.blue.shade900;

    return Scaffold(
      backgroundColor: Colors.grey.shade50, // Fond légèrement gris pour faire ressortir les tuiles
      appBar: AppBar(
        title: const Text(
          "Paramètres",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        children: [
          _buildSectionTitle("Préférences"),
          _buildSettingCard([
            _buildSwitchTile(
              icon: Icons.notifications_active_outlined,
              title: "Notifications Push",
              value: _notificationsEnabled,
              onChanged: (val) => setState(() => _notificationsEnabled = val),
            ),
            const Divider(height: 1),
            _buildSwitchTile(
              icon: Icons.dark_mode_outlined,
              title: "Mode Sombre",
              value: _darkMode,
              onChanged: (val) => setState(() => _darkMode = val),
            ),
          ]),

          const SizedBox(height: 25),
          _buildSectionTitle("Compte & Sécurité"),
          _buildSettingCard([
            _buildNavigationTile(
              icon: Icons.lock_outline,
              title: "Changer le mot de passe",
              onTap: () {},
            ),
            const Divider(height: 1),
            _buildNavigationTile(
              icon: Icons.verified_user_outlined,
              title: "Confidentialité des données",
              onTap: () {},
            ),
          ]),

          const SizedBox(height: 25),
          _buildSectionTitle("Support"),
          _buildSettingCard([
            _buildNavigationTile(
              icon: Icons.help_outline,
              title: "Centre d'aide",
              onTap: () {},
            ),
            const Divider(height: 1),
            _buildNavigationTile(
              icon: Icons.info_outline,
              title: "À propos de l'application",
              onTap: () {},
            ),
          ]),

          const SizedBox(height: 40),

          // Bouton Déconnexion
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: TextButton.icon(
              onPressed: () {
                // Logique de déconnexion ici
              },
              icon: const Icon(Icons.logout, color: Colors.redAccent),
              label: const Text(
                "Se déconnecter",
                style: TextStyle(color: Colors.redAccent, fontSize: 16, fontWeight: FontWeight.bold),
              ),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),

          const Center(
            child: Text(
              "Version 1.0.0",
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // Titre de section (ex: Préférences)
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, bottom: 8),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
          letterSpacing: 1.1,
        ),
      ),
    );
  }

  // Conteneur blanc arrondi pour grouper les réglages
  Widget _buildSettingCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  // Tuile avec un switch (on/off)
  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue.shade900),
      title: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
      trailing: Switch.adaptive(
        value: value,
        activeColor: Colors.blue.shade900,
        onChanged: onChanged,
      ),
    );
  }

  // Tuile de navigation simple
  Widget _buildNavigationTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: Colors.blue.shade900),
      title: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
    );
  }
}