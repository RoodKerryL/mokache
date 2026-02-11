import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GameScreen(),
    );
  }
}

class GameScreen extends StatefulWidget {
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {

  final List<Map<String, String>> listMo = [
    {"word": "BONJOU", "hint": "Se yon mo ou itilize pou salye moun."},
    {"word": "FLUTTER", "hint": "Framework Google pou kreye app mobil."},
    {"word": "PYTHON", "hint": "Langaj pwogramasyon ki gen non yon sèpan."},
    {"word": "MIZIK", "hint": "Yon fòm atistik ki itilize son ak ritm."},
    {"word": "SOLÈY", "hint": "Zetwal ki klere Latè chak jou."},
    {"word": "KAY", "hint": "Kote ou rete ak fanmi ou."},
    {"word": "CHOKOLA", "hint": "Friandiz ki fèt ak kakao."},
    {"word": "ÒDINATÈ", "hint": "Machin elektwonik pou travay ak jwe."},
    {"word": "LEKÒL", "hint": "Kote timoun ale pou aprann."},
    {"word": "MACHIN", "hint": "Veyikil ak kat wou pou deplase."},
  ];

  String motSecret = "";
  String indice = "";
  List<String> motCache = [];
  List<String> lettresUtilisees = [];
  int chancesRestantes = 5;

  final Random _random = Random();

  final List<String> ranje1 = ["Q", "W", "E", "R", "T", "Y", "U", "I", "O", "P"];
  final List<String> ranje2 = ["A", "S", "D", "F", "G", "H", "J", "K", "L"];
  final List<String> ranje3 = ["Z", "X", "C", "V", "B", "N", "M"];

  @override
  void initState() {
    super.initState();
    demarrerJeu();
  }

  void demarrerJeu() {
  
    var element = listMo[_random.nextInt(listMo.length)];
    motSecret = element["word"]!;
    indice = element["hint"]!;

   
    motCache = [];
    for (int i = 0; i < motSecret.length; i++) {
      motCache.add("*");
    }


    lettresUtilisees = [];
    chancesRestantes = 5;

    setState(() {});
  }


  void verifierLettre(String lettre) {

    if (lettresUtilisees.contains(lettre)) {
      return;
    }

    setState(() {
    
      lettresUtilisees.add(lettre);

    
      bool lettreTrouvee = false;

      for (int i = 0; i < motSecret.length; i++) {
        if (motSecret[i] == lettre) {
          motCache[i] = lettre;
          lettreTrouvee = true;
        }
      }

    
      if (lettreTrouvee == false) {
        chancesRestantes = chancesRestantes - 1;
      }
    });


    bool aGagne = true;
    for (int i = 0; i < motCache.length; i++) {
      if (motCache[i] == "*") {
        aGagne = false;
      }
    }

    bool aPerdu = false;
    if (chancesRestantes == 0) {
      aPerdu = true;
    }

    if (aGagne == true) {
      allerAuResultat(true);
    } else if (aPerdu == true) {
      allerAuResultat(false);
    }
  }

  void allerAuResultat(bool victoire) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ResultScreen(
          victoire: victoire,
          motSecret: motSecret,
        ),
      ),
    );
  }

  Color couleurBouton(String lettre) {
    if (lettresUtilisees.contains(lettre)) {
      // Verifier si la lettre est dans le mot
      if (motSecret.contains(lettre)) {
        return Colors.green;
      } else {
        return Colors.red;
      }
    }
    return Colors.blue;
  }

  Widget construireClavier() {
    return Column(
      children: [
        construireRanje(ranje1, 10),
        SizedBox(height: 6),
        construireRanje(ranje2, 9),
        SizedBox(height: 6),
        construireRanje(ranje3, 7),
      ],
    );
  }
  Widget construireRanje(List<String> lettres, int konte) {
    return GridView.count(
      crossAxisCount: konte,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      mainAxisSpacing: 6,
      crossAxisSpacing: 6,
      childAspectRatio: 1.2,
      children: construireListeBoutons(lettres),
    );
  }

  List<Widget> construireListeBoutons(List<String> lettres) {
    List<Widget> boutons = [];

    for (int i = 0; i < lettres.length; i++) {
      String lettre = lettres[i];
      bool dejaUtilisee = lettresUtilisees.contains(lettre);

      Widget bouton = ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: couleurBouton(lettre),
          foregroundColor: Colors.white,
          padding: EdgeInsets.zero,
        ),
        onPressed: dejaUtilisee ? null : () {
          verifierLettre(lettre);
        },
        child: Text(lettre),
      );

      boutons.add(bouton);
    }

    return boutons;
  }

  String afficherMotCache() {
    String resultat = "";
    for (int i = 0; i < motCache.length; i++) {
      resultat = resultat + motCache[i] + " ";
    }
    return resultat;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mo Kache"),
        actions: [
          Padding(
            padding: EdgeInsets.all(8),
            child: Center(
              child: Text(
                "Chans: " + chancesRestantes.toString(),
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(height: 10),

              Text(
                "Endis: " + indice,
                style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
              ),

              SizedBox(height: 30),

              Text(
                afficherMotCache(),
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 10),

              Text("Mo a gen " + motSecret.length.toString() + " lèt"),

              Expanded(child: SizedBox()),

              construireClavier(),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

class ResultScreen extends StatelessWidget {
  final bool victoire;
  final String motSecret;

  const ResultScreen({
    required this.victoire,
    required this.motSecret,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              victoire ? "Ou Genyen!" : "Ou Pèdi!",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),
          Text(
              "Mo a te: " + motSecret,
              style: TextStyle(fontSize: 20),
            ),

            SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => GameScreen()),
                );
              },
              child: Text("Rejwe"),
            ),

            SizedBox(height: 10),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("Kite jwèt la"),
            ),
          ],
        ),
      ),
    );
  }
}