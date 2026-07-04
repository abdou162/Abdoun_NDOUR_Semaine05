import 'package:flutter/material.dart';
import '../modele/redacteur.dart';
import '../services/database_manager.dart';

class RedacteurInterface extends StatefulWidget {
  const RedacteurInterface({super.key});

  @override
  State<RedacteurInterface> createState() => _RedacteurInterfaceState();
}

class _RedacteurInterfaceState extends State<RedacteurInterface> {
  final TextEditingController nomController = TextEditingController();
  final TextEditingController prenomController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  List<Redacteur> listeRedacteurs = [];
  Redacteur? redacteurSelectionne;

  @override
  void initState() {
    super.initState();
    chargerRedacteurs();
  }

  Future<void> chargerRedacteurs() async {
    final redacteurs = await DatabaseManager.getAllRedacteurs();

    setState(() {
      listeRedacteurs = redacteurs;
    });
  }

  Future<void> ajouterRedacteur() async {
    if (nomController.text.isEmpty ||
        prenomController.text.isEmpty ||
        emailController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Veuillez remplir tous les champs."),
        ),
      );
      return;
    }

    Redacteur redacteur = Redacteur.sansId(
      nom: nomController.text,
      prenom: prenomController.text,
      email: emailController.text,
    );

    await DatabaseManager.insertRedacteur(redacteur);

    nomController.clear();
    prenomController.clear();
    emailController.clear();

    await chargerRedacteurs();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Rédacteur ajouté avec succès."),
      ),
    );
  }
  
  Future<void> modifierRedacteur() async {
  if (redacteurSelectionne == null) return;

  Redacteur redacteur = Redacteur(
    id: redacteurSelectionne!.id,
    nom: nomController.text,
    prenom: prenomController.text,
    email: emailController.text,
  );

  await DatabaseManager.updateRedacteur(redacteur);

  nomController.clear();
  prenomController.clear();
  emailController.clear();

  redacteurSelectionne = null;

  await chargerRedacteurs();

  setState(() {});

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Rédacteur modifié."),
    ),
  );
}
Future<void> supprimerRedacteur(int id) async {
  await DatabaseManager.deleteRedacteur(id);

  await chargerRedacteurs();

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Rédacteur supprimé avec succès."),
    ),
  );
}
void confirmerSuppression(Redacteur redacteur) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text("Confirmation"),
        content: Text(
          "Voulez-vous vraiment supprimer ${redacteur.nom} ${redacteur.prenom} ?",
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Annuler"),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);

              await supprimerRedacteur(redacteur.id!);
            },
            child: const Text("Supprimer"),
          ),
        ],
      );
    },
  );
}

void remplirFormulaire(Redacteur redacteur) {
  nomController.text = redacteur.nom;
  prenomController.text = redacteur.prenom;
  emailController.text = redacteur.email;

  redacteurSelectionne = redacteur;

  setState(() {});
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Gestion des rédacteurs"),
        centerTitle: true,
        backgroundColor:const Color.fromARGB(177, 248, 192, 124),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nomController,
              decoration: const InputDecoration(
                labelText: "Nom",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: prenomController,
              decoration: const InputDecoration(
                labelText: "Prénom",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                    if (redacteurSelectionne == null) {
                      ajouterRedacteur();
                    } else {
                      modifierRedacteur();
                    }
                  },

                  child: Text(
                    redacteurSelectionne == null
                        ? "Ajouter"
                        : "Modifier",
                  ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: listeRedacteurs.isEmpty
                  ? const Center(
                      child: Text(
                        "Aucun rédacteur enregistré",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: listeRedacteurs.length,
                      itemBuilder: (context, index) {
                        final redacteur = listeRedacteurs[index];

                        return Card(
                          elevation: 4,
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          child: ListTile(
                            leading: const CircleAvatar(
                              backgroundColor: Colors.blue,
                              child: Icon(
                                Icons.person,
                                color: Colors.white,
                              ),
                            ),
                            title: Text(
                              "${redacteur.nom} ${redacteur.prenom}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(redacteur.email),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(
                                    Icons.edit,
                                    color: Colors.orange,
                                  ),
                                  onPressed: () {
                                                  remplirFormulaire(redacteur);
                                                },
                                ),
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  onPressed: () {
                                        confirmerSuppression(redacteur);
                                      },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
} 