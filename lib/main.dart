import 'package:flutter/material.dart';
import 'package:accueil/wave_home.dart';
import 'package:accueil/max_IT_home.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: HomePage()
    );
  }
}
  class HomePage extends StatelessWidget {
  const HomePage();
  @override
  Widget build(BuildContext context) {
  return Scaffold (
      appBar: AppBar(
        backgroundColor: Colors.yellow.shade100,
        title: Text("Mes Projets",style: TextStyle(color: Colors.grey,
          fontWeight: FontWeight.bold,fontSize: 32),
        ),
      ),
    body: Padding(
        padding:EdgeInsets.symmetric(vertical: 16,horizontal: 16),
        child: Column(
          children: [
            const Text("Choisissez un projet à explorer",style: TextStyle(
              fontSize: 22),
            ),
            const SizedBox(height: 48),
            myCard(
              context,
              title: 'Wave',
              description: 'Wave est une application de paiement mobile '
                  'qui permet d’envoyer de l’argent, payer des factures '
                  'et acheter du crédit rapidement. Elle est reconnue '
                  'pour ses frais très bas et sa simplicité d’utilisation.',
              color: Colors.blue.shade400,
              navigateTo: const WaveHomePage(),
            ),
            const SizedBox(height: 24),
            myCard(
              context,
              title: 'Max_It',
              description: 'Orange Money (via l’application Max It) '
                  'est un service mobile qui permet de gérer son argent, '
                  'acheter du crédit, payer des services et effectuer '
                  'des transferts en toute sécurité. C’est l’un '
                  'des services financiers mobiles les plus utilisés au Sénégal.',
              color: Colors.orange,
              navigateTo: const MaxItHomePage(),
            ),
          ],
        ),
    ),
    );
  }
}
Widget myCard(BuildContext context,
    {required String title,
      required String description,
      required Color color,
      required Widget navigateTo}) {
  return Card(
    shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16)
    ),
    color: color,
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 16),
          Text(description,
              style: const TextStyle(fontSize: 16, color: Colors.black)),
          const SizedBox(height: 24),
          Align(
            alignment: Alignment.centerRight,
            child:
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey.shade300,
                foregroundColor: color,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => navigateTo),
                );
              },
              child: const Text('Voir le projet',style: TextStyle(
                  color: Colors.black),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}


