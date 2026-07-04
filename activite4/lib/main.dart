import 'package:flutter/material.dart';
import 'views/redacteur_interface.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MonAppli());
}
void ouvrirRecherche(BuildContext context) {
  TextEditingController rechercheController = TextEditingController();

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text("Rechercher un article"),
        content: TextField(
          controller: rechercheController,
          decoration: const InputDecoration(
            hintText: "Entrez un mot-clé",
            prefixIcon: Icon(Icons.search),
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Annuler"),
          ),
          ElevatedButton(
            onPressed: () {
              String recherche = rechercheController.text;

              Navigator.pop(context);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    "Vous avez recherché : $recherche",
                  ),
                ),
              );
            },
            child: const Text("Rechercher"),
          ),
        ],
      );
    },
  );
}


class MonAppli extends StatelessWidget {
  const MonAppli({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "Magazine",
      debugShowCheckedModeBanner: false,
      home: PageAccueil(),
    );
  }

}

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});
 
Future<void> appeler() async {
  final Uri uri = Uri.parse("tel:+221765329600");

  if (await canLaunchUrl(uri)) {
    await launchUrl(uri);
  }
}

Future<void> envoyerEmail() async {
  final Uri uri = Uri(
    scheme: "mailto",
    path: "magazineinfos@gmail.com",
    query: "subject=Demande d'information",
  );

  if (await canLaunchUrl(uri)) {
    await launchUrl(uri);
  }
}
void partagerApplication(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Partager"),
      content: const Text(
        "Magazine Infos\n\nUne application Flutter présentant les dernières actualités.",
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Fermer"),
        ),
      ],
    ),
  );
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(177, 248, 192, 124),
        title: const Text("Magazine Infos"),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
                onPressed: () {
                  ouvrirRecherche(context);
                },
              ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.all(15),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  'assets/images/magazineInfo.jpg',
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const PartieTitre(),
            const PartieTexte(),
            PartieIcone(
             onTel: appeler,
                     onMail: envoyerEmail,
                  onPartager: () {
                                partagerApplication(context);
                              },
),
            const PartieRubrique(),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(177, 248, 192, 124),

        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const RedacteurInterface(),
            ),
          );
        },

        child: const Icon(Icons.people),
      ),
    );
  }
}

class PartieTitre extends StatelessWidget {
  const PartieTitre({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Magazine Infos",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "Le magazine numérique de l'actualité",
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}

class PartieTexte extends StatelessWidget {
  const PartieTexte({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: const Text(
        "Magazine Infos est un magazine numérique qui propose à ses lecteurs des actualités, des reportages et des contenus variés dans les domaines de la technologie, de la mode, de la culture et de la société.",
        textAlign: TextAlign.justify,
        style: TextStyle(
          fontSize: 16,
        ),
      ),
    );
  }
}

class PartieIcone extends StatelessWidget {
  final VoidCallback onTel;
  final VoidCallback onMail;
  final VoidCallback onPartager;

  const PartieIcone({
    super.key,
    required this.onTel,
    required this.onMail,
    required this.onPartager,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(15),
            onTap: onTel,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Color.fromARGB(255, 235, 60, 7),
                  child: Icon(
                    Icons.phone,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "TEL",
                  style: TextStyle(
                    color: Color.fromARGB(255, 235, 60, 7),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          InkWell(
            borderRadius: BorderRadius.circular(15),
            onTap: onMail,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.blue,
                  child: Icon(
                    Icons.email,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "MAIL",
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          InkWell(
            borderRadius: BorderRadius.circular(15),
            onTap: onPartager,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.green,
                  child: Icon(
                    Icons.share,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "PARTAGE",
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PartieRubrique extends StatelessWidget {
  const PartieRubrique({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 10,
      ),
      child: Row(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                'assets/images/presse.jpg',
                height: 220,
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(
                'assets/images/mode.jpg',
                height: 220,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }
}