 import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MagazinePage(),
    );
  }
}

class MagazinePage extends StatelessWidget {
  const MagazinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: const Text("Magazine Infos"),
        centerTitle: true,
        leading: const Icon(Icons.menu),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: Icon(Icons.search),
          )
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Image principale
            // Image.network(
            //   "https://images.unsplash.com/photo-1492724441997-5dc865305da7",
            //   width: double.infinity,
            //   height: 220,
            //   fit: BoxFit.cover,
            // ),

            Image.asset(
              "assets/images/woman.jpg",
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            ),

            const Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    "Bienvenue au Magazine Infos",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 6),

                  Text(
                    "Votre magazine numérique, votre source d'inspiration",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Magazine Infos est bien plus qu'un simple magazine d'informations. "
                    "C'est votre passerelle vers le monde, une source inestimable de "
                    "connaissances et d'actualités soigneusement sélectionnées pour vous "
                    "éclairer sur les enjeux mondiaux, la culture, la science et même "
                    "le divertissement.",
                    textAlign: TextAlign.justify,
                  ),

                  SizedBox(height: 20),
                ],
              ),
            ),

            // Icônes TEL MAIL PARTAGE
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [

                Column(
                  children: [
                    Icon(Icons.phone, color: Colors.pink, size: 28),
                    SizedBox(height: 5),
                    Text("TEL")
                  ],
                ),

                Column(
                  children: [
                    Icon(Icons.email, color: Colors.pink, size: 28),
                    SizedBox(height: 5),
                    Text("MAIL")
                  ],
                ),

                Column(
                  children: [
                    Icon(Icons.share, color: Colors.pink, size: 28),
                    SizedBox(height: 5),
                    Text("PARTAGE")
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Images du bas
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [

                  Expanded(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          "https://images.unsplash.com/photo-1552664730-d307ca884978",
                          height: 120,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          "https://images.unsplash.com/photo-1504711434969-e33886168f5c",
                          height: 120,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),

                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}