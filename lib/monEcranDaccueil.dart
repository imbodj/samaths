import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'ListeChapitres.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share/share.dart';


class MonEcranDaccueil extends StatelessWidget {

  MonEcranDaccueil({Key? key}) : super(key: key){
    _initAd();
  }

  late  InterstitialAd  _interstitialAd;

  bool _isAdLoaded= false;

  void _initAd(){
    InterstitialAd.load(
      adUnitId:InterstitialAd.testAdUnitId,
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
        appBar: AppBar(
          backgroundColor: Colors.blue,
          shape: CustomShapeBorder(),
          centerTitle: true,
          title: Text(
            "Samath2S",
          ),
        ),
        drawer: Drawer(
          // Add a ListView to the drawer. This ensures the user can scroll
          // through the options in the drawer if there isn't enough vertical
          // space to fit everything.
          child: ListView(
            // Important: Remove any padding from the ListView.
            padding: EdgeInsets.zero,
            children: <Widget>[
              DrawerHeader(
                child: UserAccountsDrawerHeader(
                  accountName: Text("Bienvenue sur",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        ),),
                  accountEmail: Text("Samath2S",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                    ),),
                  currentAccountPicture: Padding(
                    padding: EdgeInsets.fromLTRB(0, 0, 0, 40),
                    child: Container(
                      height: 200,
                      width: 200,
                      child: Image.asset(
                        "assets/logoquiz.png",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  //currentAccountPicture: CircleAvatar(
                  // backgroundColor: Colors.white,
                  // backgroundImage: AssetImage("assets/logoquiz.png"),
                  // ),
                ),
                decoration: BoxDecoration(
                  color: Colors.blue,
                ),
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: Text('Les thèmes',
                    style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                        fontSize: 20.0)),
                onTap: () {
                  if(_isAdLoaded){
                    _interstitialAd.show;
                  }
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => ListeChapitres()));
                },
              ),
              ListTile(
                leading: Icon(Icons.info),
                title: Text('A propos',
                    style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                        fontSize: 20.0)),
                onTap: () {
                  if(_isAdLoaded){
                    _interstitialAd.show;
                  }
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: (BuildContext context) => Apropos("Apropos")));
                },
              ),
              ListTile(
                leading: Icon(Icons.rate_review),
                title: Text(
                  'Notez-nous',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.blue),
                ),
                onTap: () {
                  try {
                    launch(
                        "market://details?id=" + "com.ismailambodji.Samath2S");
                  } on PlatformException catch (e) {
                    launch("https://play.google.com/store/apps/details?id=" +
                        "com.ismailambodji.Samath2S");
                  } finally {
                    launch("https://play.google.com/store/apps/details?id=" +
                        "com.ismailambodji.Samath2S");
                  }
                },
              ),
              ListTile(
                leading: Icon(Icons.share),
                title: Text(
                  'Partager',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.blue),
                ),
                onTap: () {
                  Share.share("com.ismaila.Samath2S");
                },
              ),
              ListTile(
                  title: Text(
                    'Fermé',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.blue),
                  ),
                  leading: Icon(Icons.close),
                  onTap: () {
                    SystemNavigator.pop();
                  }),
           ],
          ),
        ),
        body: Center(
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/cadre.jpg'),
                fit: BoxFit.cover,
              ),
              border: Border.all(
                color: Colors.blue,
                width: 10,
              ),
            ),
            padding: EdgeInsets.only(bottom: 100),
            alignment: Alignment.center,
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  SizedBox(
                    height: 55,
                  ),
                  Center(
                    child: Text(
                      " Mathématiques",
                      style: TextStyle(
                        fontSize: 30,
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 25,
                  ),
                  Text(
                    " Seconde S",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                        color: Colors.blue),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  Container(
                      padding: EdgeInsets.only(left: 50, right: 50),
                      // ignore: deprecated_member_use
                      child: RaisedButton(
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ListeChapitres()));
                        },
                        padding: EdgeInsets.all(15),
                        color: Colors.blue,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                        child: Text(
                          "Choisir un thème",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                              color: Colors.white),
                        ),
                      )),
                ]),
          ),
        ));
  }
}

class CustomShapeBorder extends ContinuousRectangleBorder {
  @override
  Path getOuterPath(Rect rect, { TextDirection? textDirection}) {
    final double innerCircleRadius = 150.0;

    Path path = Path();
    path.lineTo(0, rect.height);
    path.quadraticBezierTo(rect.width / 2 - (innerCircleRadius / 2) - 30,
        rect.height + 15, rect.width / 2 - 75, rect.height + 50);
    path.cubicTo(
        rect.width / 2 - 40,
        rect.height + innerCircleRadius - 40,
        rect.width / 2 + 40,
        rect.height + innerCircleRadius - 40,
        rect.width / 2 + 75,
        rect.height + 50);
    path.quadraticBezierTo(rect.width / 2 + (innerCircleRadius / 2) + 30,
        rect.height, rect.width, rect.height);
    path.lineTo(rect.width, 0.0);
    path.close();

    return path;
  }
}



class Apropos extends StatelessWidget {
  final String text;
  Apropos(this.text, {Key ? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('A propos'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Center(
          child: SingleChildScrollView(
              child: Column(
        children: [
          SizedBox(height: 15),
          UnorderedList([
            " Bienvenue dans cette application consacrée aux mathématiques.",
            "Elle est destinée aux élèves des lycées sénégalais du niveau de la Seconde S.",
            "Vous trouverez des exercices et des tests interactifs conforment  au programme officiel de mathématiques de l'enseignement secondaire au Sénégal.",
            "Le contenu est encore en cours de développement, en conséquence nous vous demandons de faire souvent des mises à jour.",
            'Nous espèrons que cette appli vous plaira par ses exercices intéressants.',
            "Vous pouvez nous faire part de vos remarques sur notre adresse mail:",
          ]),
          SizedBox(height: 10),
          Container(
              child: Text(
            " ismaila.mbodji@education.sn",
            style: TextStyle(
              fontSize: 20.0,
              color: Colors.blue,
              fontWeight: FontWeight.bold,
            ),
          )),
          SizedBox(height: 20),
          UnorderedList([
            "Vos commentaires sont précieux car ils nous permettent d'améliorer le contennu à chaque fois.",
            " Bonne navigation sur Samath2S et bonne réussite scolaire à tous ! "
          ]),
          SizedBox(height: 20),
        ],
      ))),
    );
  }
}

class UnorderedList extends StatelessWidget {
  UnorderedList(this.texts);
  final List<String> texts;

  @override
  Widget build(BuildContext context) {
    var widgetList = <Widget>[];
    for (var text in texts) {
      // Add list item
      widgetList.add(UnorderedListItem(text));
      // Add space between items
      widgetList.add(SizedBox(height: 5.0));
    }

    return Column(children: widgetList);
  }
}

class UnorderedListItem extends StatelessWidget {
  UnorderedListItem(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Expanded(
            child: Container(
          margin: EdgeInsets.only(left: 40.0, bottom: 10.0, right: 10),
          child: AutoSizeText(
            "• $text",
            style: TextStyle(
              fontSize: 20.0,
              fontStyle: FontStyle.italic,
            ),
          ),
        ))
      ],
    );
  }
}
