

import 'package:flutter/material.dart';

import 'package:Samath2S/TexCours/produitscalaire.dart';
import 'package:Samath2S/TexCours/trigo.dart';
import 'package:Samath2S/TexExos/ex_trigo.dart';
import 'package:Samath2S/TexQuiz/quiz_pscalaire.dart';

import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'package:share/share.dart';
import 'TexCours/calcul.dart';
import 'TexCours/equation.dart';
import 'TexCours/fonction.dart';
import 'TexCours/ordre.dart';
import 'TexCours/polynome.dart';
import 'TexCours/reperage.dart';
import 'TexCours/statistique.dart';
import 'TexCours/systeme.dart';
import 'TexCours/vecteur.dart';
import 'TexExos/ex_calcul.dart';
import 'TexExos/ex_equation.dart';
import 'TexExos/ex_fonction.dart';
import 'TexExos/ex_ordre.dart';
import 'TexExos/ex_polynome.dart';
import 'TexExos/ex_prodScalaire.dart';
import 'TexExos/ex_reperage.dart';
import 'TexExos/ex_statistique.dart';
import 'TexExos/ex_systeme.dart';
import 'TexExos/ex_vecteur.dart';
import 'TexQuiz/quiz_equation.dart';
import 'TexQuiz/quiz_fonction.dart';
import 'TexQuiz/quiz_ordre.dart';
import 'TexQuiz/quiz_calcul.dart';
import 'TexQuiz/quiz_polynome.dart';
import 'TexQuiz/quiz_reperage.dart';
import 'TexQuiz/quiz_stat.dart';
import 'TexQuiz/quiz_systeme.dart';
import 'TexQuiz/quiz_trigo.dart';
import 'TexQuiz/quiz_vecteur.dart';
import 'monEcranDaccueil.dart';

//void main() {
  //WidgetsFlutterBinding.ensureInitialized();
  // Initialize without device test ids
 // Admob.initialize();
//}


class ListeChapitres extends StatefulWidget {
  @override
  _ListeChapitresState createState() => _ListeChapitresState();
}

class _ListeChapitresState extends State<ListeChapitres> {
  var text;
  var position;

  final List<String> entries = <String>[
    'Calcul dans IR',
    '''Intervalles et calcul 
           approché''',
    'Équations et inéquations',
    'Systèmes',
    '''Polynômes et fractions 
           rationnelles''',
    'Fonctions numériques',
    'Statistique',
    'Calcul vectoriel',
    'Repèrage cartésien',
    'Angles et trigonométries',
    'Produit scalaire'
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
          leading: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MonEcranDaccueil()),
                  )),
          title: Text("Les thèmes"),
          backgroundColor: Colors.blue,
          centerTitle: true,
          actions: <Widget>[
            Padding(
                padding: EdgeInsets.only(right: 20.0),
                child: GestureDetector(
                  onTap: () {
                   // loadInterstitaAld();
                    Share.share("com.ismaila.Samath2S");
                  },
                  child: Icon(
                    Icons.share,
                    size: 26.0,
                  ),
                )),
          ]),
      body: ListView.builder(
          itemCount: entries.length,
          itemBuilder: (BuildContext context, position) {
            return Container(
              width: 300.00,
              height: 79,
              margin: const EdgeInsets.all(15.0),
              padding: const EdgeInsets.all(3.0),
              child: RaisedButton(
                onPressed: () {
                  //loadInterstitaAld();
                  switch (position) {
                    case 0:
                      text = "Calcul dans IR";
                      break;
                    case 1:
                      text = "Intervalles et calcul approché";
                      break;
                    case 2:
                      text = "Équations et inéquations";
                      break;
                    case 3:
                      text = "Systèmes";
                      break;
                    case 4:
                      text = "Polynômes et fractions rationnelles";
                      break;
                    case 5:
                      text = "Fonctions numériques";
                      break;
                    case 6:
                      text = "Statistique";
                      break;
                    case 7:
                      text = "Calcul vectoriel";
                      break;
                    case 8:
                      text = "Repérage cartésien";
                      break;
                    case 9:
                      text = "Angles et trigonométries";
                      break;
                    case 10:
                      text = "Produit scalaire";
                      break;
                  }
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              NewScreen(text: text, position: position)));
                },
                padding: EdgeInsets.all(10),
                color: Colors.blue,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30)),
                child: Center(
                  child: Text(
                    text = ' ${entries[position]}',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 21,
                        color: Colors.white),
                  ),
                ),
              ),
            );
          }),
    );
  }
}

class NewScreen extends StatelessWidget {
  final int position;
final String text;



  NewScreen({Key ? key, required this.text, required this.position})
      : super(key: key){
    _initAd();
  }

  late InterstitialAd  _interstitialAd;
  bool _isAdLoaded= false;

  void _initAd(){
    InterstitialAd.load(
      adUnitId: '<ad unit id>',
      request: AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: onAdLoaded,
        onAdFailedToLoad: (error){},
      ),
    );
  }

  void onAdLoaded (InterstitialAd ad){
    _interstitialAd=ad;
    _isAdLoaded=true;

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.grey[300],
        appBar: AppBar(
          title: Text(text),
          backgroundColor: Colors.blue,
          centerTitle: true,
        ),
        body: Center(
            child: Column(children: [
          SizedBox(
            height: 80,
          ),
              Container(
                width: 300.00,
                margin: const EdgeInsets.all(15.0),
                padding: const EdgeInsets.all(3.0),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blue, width: 5),
                  borderRadius: BorderRadius.all(
                      Radius.circular(15.0)), // set rounded corner radius
                  // make rounded corner of border
                ),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                Cours(text: text, position: position)));
                  },
                  child: Text(
                    "Notes de cours ",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 28.0),
                  ),
                ),
              ),
          Container(
            width: 300.00,
            margin: const EdgeInsets.all(15.0),
            padding: const EdgeInsets.all(3.0),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blue, width: 5),
              borderRadius: BorderRadius.all(
                  Radius.circular(15.0)), // set rounded corner radius
              // make rounded corner of border
            ),
            child: InkWell(
              onTap: () {
                if(_isAdLoaded){
                  _interstitialAd.show;
                }
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) =>
                            Exercices(text: text, position: position)));
              },
              child: Text(
                "Exercices ",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 30.0),
              ),
            ),
          ),
          Container(
            width: 300.00,
            margin: const EdgeInsets.all(15.0),
            padding: const EdgeInsets.all(3.0),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blue, width: 5),
              borderRadius: BorderRadius.all(
                  Radius.circular(15.0)), // set rounded corner radius
              // make rounded corner of border
            ),
            child: InkWell(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => Quiz(text, position)));
              },
              child: Text(
                "Quiz ",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 30.0),
              ),
            ),
          ),
        ])));
  }

  Cours createCours() => Cours(text: text, position: position);

  Exercices createExercices() => Exercices(text: text, position: position);

  Quiz createQuiz() => Quiz(text, position);
}


class Cours extends StatelessWidget {
  String text;
  int position;
  Cours({Key ? key, required this.text, required this.position})
      : super(key: key);

  Widget ? getCours() {

    switch (position) {
      case 0:
        return TeXViewCalcul(position: position,);
        break;
      case 1:
        return TeXViewOrdre();
        break;
      case 2:
        return TeXViewEquation();
        break;
      case 3:
        return TeXViewSysteme();
        break;
      case 4:
        return TeXViewPolynome();
        break;
      case 5:
        return TeXViewFonction();
        break;
      case 6:
        return TeXViewStatistique();
        break;
      case 7:
        return TeXViewVecteur();
        break;
      case 8:
        return TeXViewReperage();
        break;
      case 9:
        return TeXViewTrigo();
        break;
      case 10:
        return TeXViewProduitScalaire();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(text),
          backgroundColor: Colors.blue,
          centerTitle: true,
        ),
        body: Center(
          child: getCours(),
        ));
  }
}

class Exercices extends StatelessWidget {
  String text;
  int position;
  Exercices({Key? key, required this.text, required this.position})
      : super(key: key);

  Widget ? getExos() {
    switch (position) {
      case 0:
        return TeXViewExCalcul(position:position);
        break;
      case 1:
        return TeXViewExOrdre(position: position);
        break;
      case 2:
        return TeXViewExEquation(position: position,);
        break;
      case 3:
        return TeXViewExSysteme(position: position,);
        break;
      case 4:
        return TeXViewExPolynome(position: position);
        break;
      case 5:
        return TeXViewExFonction(position: position,);
        break;
      case 6:
        return TeXViewExStatistique(position: position,);
        break;
      case 7:
        return TeXViewExVecteur(position: position,);
        break;
      case 8:
        return TeXViewExReperage(position: position);
        break;
      case 9:
        return TeXViewExTrigo(position: position,);
        break;
      case 10:
        return TeXViewExProduitScalaire(position: position,);

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(text),
          backgroundColor: Colors.blue,
          centerTitle: true,
        ),
        body: Center(
          child: getExos(),
        ));
  }
}

class Quiz extends StatelessWidget {
  final int position;
  final String text;

  Quiz(this.text, this.position, {Key? key}) : super(key: key);
  Widget ? getQuiz() {
    switch (position) {
      case 0:
        return Calcul();
        break;
      case 1:
        return Ordre();
        break;
      case 2:
        return Equation();
        break;
      case 3:
        return Systeme();
        break;
      case 4:
        return Polynome();
        break;
      case 5:
        return Fonction();
        break;
      case 6:
        return Statistique();
        break;
      case 7:
        return Vecteur();
        break;
      case 8:
        return Reperage();
        break;
      case 9:
        return Trigo();
        break;
      case 10:
        return ProduitScalaire();

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
      child: getQuiz(),
    ));
  }
}
