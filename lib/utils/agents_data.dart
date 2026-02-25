// Liste des agents immobiliers disponibles
class Agent {
  final String name;
  final String phone;

  const Agent({required this.name, required this.phone});
}

class AgentsData {
  // Liste des agents disponibles
  static const List<Agent> availableAgents = [
    Agent(name: 'Djessy', phone: '+243851675534'),
    Agent(name: 'Jemima', phone: '+243854342322'),
    Agent(name: 'Ivette', phone: '+243848470752'),
  ];

  // Récupérer un agent par son nom
  static Agent? getAgentByName(String name) {
    try {
      return availableAgents.firstWhere((agent) => agent.name.toLowerCase() == name.toLowerCase());
    } catch (e) {
      return null;
    }
  }

  // Récupérer un agent par son numéro
  static Agent? getAgentByPhone(String phone) {
    try {
      return availableAgents.firstWhere((agent) => agent.phone == phone);
    } catch (e) {
      return null;
    }
  }
}
