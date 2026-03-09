import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "QR Code",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  bool afficherFormulaire = false;
  bool afficherQR = false;

  final TextEditingController nomController = TextEditingController();
  final TextEditingController prenomController = TextEditingController();
  final TextEditingController destinationController = TextEditingController();
  final TextEditingController montantController = TextEditingController();
  

  String dataQR = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("QR Code"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            Text("Billet de voyage",
            style: TextStyle(color: Colors.amberAccent),
            ),

            const SizedBox(height: 20),

            

              TextField(
                controller: nomController,
                decoration: const InputDecoration(labelText: "Nom"),
              ),

              TextField(
                controller: prenomController,
                decoration: const InputDecoration(labelText: "Prénom"),
              ),

              TextField(
                controller: destinationController,
                decoration: const InputDecoration(labelText: "Destination"),
              ),
              TextField(
                controller: montantController,
                decoration: const InputDecoration(labelText: "Montant"),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {

                  String nom = nomController.text;
                  String prenom = prenomController.text;
                  String destination = destinationController.text;
                  String montant = montantController.text;

                  dataQR =
                      "Transco(voyager en toute securite) \n passager(e) au Nom de:$nom $prenom\n en destination de : $destination \n Coût : $montant fc \n en date du :${DateTime.now()}";

                  setState(() {
                    afficherQR = true;
                  });
                },
                child: const Text("Générer QR"),
              ),
           

            const SizedBox(height: 20),

            if (afficherQR)
              QrImageView(
                data: dataQR,
                version: QrVersions.auto,
                size: 150,
              ),
          ],
        ),
      ),
    );
  }
}