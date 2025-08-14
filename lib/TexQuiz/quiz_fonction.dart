import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import "package:flutter_tex/flutter_tex.dart";

import '../ListeChapitres.dart';

class TexQuiz {
  final String statement;
  final List<QuizOption> options;
  final String correctOptionId;

  TexQuiz({required this.statement, required this.options, required this.correctOptionId});
}

class QuizOption {
  final String id;
  final String option;
  QuizOption(this.id, this.option);
}

class Fonction extends StatefulWidget {
  final TeXViewRenderingEngine renderingEngine;

  Fonction({this.renderingEngine = const TeXViewRenderingEngine.katex()});

  @override
  _FonctionState createState() => _FonctionState();
}

class _FonctionState extends State<Fonction> {
  @override
  void initState() {
    starttimer();
    super.initState();
  }

  // overriding the setstate function to be called only if mounted
  @override
  void setState(fn) {
    if (mounted) {
      super.setState(fn);
    }
  }

  int currentQuizIndex = 0;
  late String selectedOptionId;
  bool isReset = false;
  Color colortoshow = Colors.blue;
  Color right = Colors.green;
  Color wrong = Colors.red;
  Color colortoshowb = Colors.blue;
  Color rightb = Colors.green;
  Color wrongb = Colors.red;
  Color colortoshowt = Colors.blue;
  Color rightt = Colors.green;
  Color wrongt = Colors.red;
  static int marks = 0;
  static int i = 1;
  int timer = 60;
  String showtimer = "60";

  void starttimer() async {
    const onesec = Duration(seconds: 1);
    Timer.periodic(onesec, (Timer t) {
      setState(() {
        if (timer < 1) {
          t.cancel();
          nextquestion();
        } else if (canceltimer == true) {
          t.cancel();
        } else {
          timer = timer - 1;
        }
        showtimer = timer.toString();
      });
    });
  }

  void nextquestion() {
    canceltimer = false;
    timer = 60;
    setState(() {
      if (currentQuizIndex != quizList.length - 1) {
        currentQuizIndex++;
      } else
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => FinQuizScreen()),
        );
    });
    starttimer();
  }

  bool canceltimer = false;

  List<TexQuiz> quizList = [
    TexQuiz(
      statement:
          r"""<h4> Une fonction de A vers B est une correspondance qui à tout élément \(x\) de A associe</h4>""",
      options: [
        QuizOption("id_1", r"""   <h4>  un élément y de B </h4>"""),
        // <div style="width: 30px; height: 30px; border-radius: 30%;  border:1px solid blue; line-height: 30px;text-align: center; color:#0000FF; background-color:white;"><span>A</span> </div>
        QuizOption(
          "id_2",
          r""" <h4>  au plus  un élément y de B  </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  au moins un élément y de B  </h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
          r"""<h4>Une application  de A vers B est une correspondance qui à tout élément \(x\) de A associe</h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> un élément et un seul de B </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> au plus un élément de B</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> un élément  de B</h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement:
          r"""<h4>Si une fonction \(f\)  est décroissante sur <br>\([-4, +\infty[\) alors :</h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> \(f(2)\leq f(10)\)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>\(f(-3)\leq f(0)\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>\(f(1)\leq f(-1)\)</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement: r"""<h4> Lorsque \(f\) est paire alors \(\mathscr{C}_f\) admet </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>   un centre de symétrie</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>un axe de symétrie</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> un extrémum</h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
          r"""<h4> Si pour tout : <br> \(x \in I , \;f(x) \geq  f (a)\) alors </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>\(f(a)\) est un maximum sur  \(I\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>\(f(a)\) est un minimum   sur  \(I\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>\(a\) est maximum  sur  \(I\) </h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
          r"""<h4> L'ensemble de définition de la fonction partie entière E(x) est:  </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>   \(\R\)  </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>  \(\Z\)  </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> \(\N\) </h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement:
          r""" <h4> On appelle  ensemble de définition d'une fonction de A vers B,   l'ensemble des éléments de A </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  qui ont plus une image dans B</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>qui n'ont pas une d'image </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>qui ont une image dans B</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement: r"""<h4> La  fonction de  \(\R\) vers  \(\R\) définie par : <br> \(f(x)=(x^2-1)^3\)  </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>est impaire</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>est paire </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>n'est ni paire ni impaire</h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
          r"""<h4>  Quel est l'ensemble des antécédents de 0 par la  fonction \(f\) définie sur  \(\R^{+}\)  par: \(f(x)=x^2-1\)? </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  \(-1\; \) et  \(\; 1\)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>    \(1\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> \(-1\)</h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement: r""" <h4>  Une courbe représente une fonction lorsque toute droite parallèle à l'axe des ordonnées</h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  la coupe  en plusieurs points</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>   la coupe  en un point </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>    la coupe au plus en un point</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement: r""" <h4> Si \(f\) est une fonction de  \(\R\) vers  \(\R\) définie par:<br>  \(f(x)=x+1\) alors  </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>   \((f\circ f)(x)= 2x\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>   \((f\circ f)(x)= 2x+2\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>    \((f\circ f)(x)= x+2\)</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement:
          r""" <h4>  La restriction à \(\R^{-}\)  de la fonction  définie sur   \(\R\) par:<br>  \(f(x)=|x|+1\)  est définie par: </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>   \(x \mapsto -x-1\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>   \(x \mapsto x-1\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  \(x \mapsto -x+1\)</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement:
          r""" <h4>  La fonction  <br>\( x\mapsto -2-\dfrac{3}{x-1}\)  </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>    est croissante sur  \(\;\) \(]1, \; +\infty[\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>   est décroissante sur  \(\;\) \(]1, \; +\infty[\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> n'est pas monotone sur  \(\;\) \(]1, \; +\infty[\) </h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement:
          r""" <h4>  Si \(f(3)=4\)   alors </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>   Le point (3 ; 4) appartient à  \(f\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> Le point  (3 ; 4) appartient à \(\mathscr{C}_f\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> Le point (4 ; 3) appartient à \(\mathscr{C}_f\) </h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement: r""" <h4>  Soit f une fonction impaire. Si f est décroissante sur \(\R^{-}\) alors, sur \(\R^{+}\) f est  </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  constante </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>   croissante</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> décroissante</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        shape: CustomShapeBorder(),
        title: Text("Fonctions numériques"),
        automaticallyImplyLeading: false,
      ),
      backgroundColor: Colors.white,
      body: ListView(
        // physics: ScrollPhysics(),
        physics: const NeverScrollableScrollPhysics(),
        children: <Widget>[
          Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  child: Container(
                    child: Text(
                      showtimer,
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    child: Text(
                      '${currentQuizIndex + 1}/${quizList.length}',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ),
              ]),
          TeXView(
            child: TeXViewColumn(children: [
              TeXViewDocument(
                quizList[currentQuizIndex].statement,
                style: TeXViewStyle(
                  textAlign: TeXViewTextAlign.justify,
                  contentColor: Colors.black,
                  fontStyle: TeXViewFontStyle(
                      fontSize: 20, fontWeight: TeXViewFontWeight.bold),
                  // width: 290,
                  height: 130,
                  margin: TeXViewMargin.only(
                      left: 10, top: 30, right: 10, bottom: 10),
                  padding: TeXViewPadding.only(
                      left: 10, top: 50, right: 10, bottom: 10),
                  //  borderRadius: TeXViewBorderRadius.all(10),
                  border: TeXViewBorder.all(
                    TeXViewBorderDecoration(
                        borderColor: Colors.blue,
                        borderStyle: TeXViewBorderStyle.groove,
                        borderWidth: 7),
                  ),
                  backgroundColor: Colors.lime[50],
                ),
              ),
              TeXViewInkWell(
                child: TeXViewDocument(
                    quizList[currentQuizIndex].options[0].option),
                id: 'id_1',
                onTap: (id) {
                  this.selectedOptionId = id;
                  if (selectedOptionId != null) {
                    if (quizList[currentQuizIndex].options[2].id ==
                            quizList[currentQuizIndex].correctOptionId &&
                        colortoshow != wrong) {
                      TeXViewDocument(
                        quizList[currentQuizIndex].options[2].option,
                        style: TeXViewStyle(
                            backgroundColor: colortoshowt = rightt),
                      );
                      wrong = Colors.red;
                      wrongb = Colors.blue;
                    } else if (quizList[currentQuizIndex].options[1].id ==
                            quizList[currentQuizIndex].correctOptionId &&
                        colortoshow != wrong) {
                      TeXViewDocument(
                        quizList[currentQuizIndex].options[1].option,
                        style: TeXViewStyle(
                            backgroundColor: colortoshowb = rightb),
                      );
                      wrongt = Colors.blue;
                      wrong = Colors.red;
                    } else if (quizList[currentQuizIndex].options[0].id ==
                            quizList[currentQuizIndex].correctOptionId &&
                        colortoshowb != wrong &&
                        colortoshowt != wrongt) {
                      TeXViewDocument(
                        quizList[currentQuizIndex].options[0].option,
                        style:
                            TeXViewStyle(backgroundColor: colortoshow = right),
                      );
                      wrongt = Colors.blue;
                      wrongb = Colors.blue;
                    }
                  }
                  setState(() {
                    canceltimer = true;
                    if (selectedOptionId ==
                        quizList[currentQuizIndex].correctOptionId) {
                      colortoshow = right;
                    } else
                      colortoshow = wrong;
                  });
                },
                style: TeXViewStyle(
                    height: 30,
                    margin: TeXViewMargin.all(10),
                    textAlign: TeXViewTextAlign.center,
                    borderRadius: TeXViewBorderRadius.all(10),
                    border: TeXViewBorder.all(
                        TeXViewBorderDecoration(borderWidth: 3)),
                    contentColor: Colors.white,
                    backgroundColor: colortoshow,
                    fontStyle:
                        TeXViewFontStyle(fontWeight: TeXViewFontWeight.bold),
                    padding: TeXViewPadding.all(10)),
              ),
              TeXViewInkWell(
                child: TeXViewDocument(
                    quizList[currentQuizIndex].options[1].option),
                id: 'id_2',
                onTap: (id) {
                  this.selectedOptionId = id;
                  if (selectedOptionId != null) {
                    if (quizList[currentQuizIndex].options[2].id ==
                            quizList[currentQuizIndex].correctOptionId &&
                        colortoshow != wrong) {
                      TeXViewDocument(
                        quizList[currentQuizIndex].options[2].option,
                        style: TeXViewStyle(
                            backgroundColor: colortoshowt = rightt),
                      );
                      wrong = Colors.blue;
                    } else if (quizList[currentQuizIndex].options[1].id ==
                            quizList[currentQuizIndex].correctOptionId &&
                        colortoshowt != wrongt) {
                      TeXViewDocument(
                        quizList[currentQuizIndex].options[1].option,
                        style: TeXViewStyle(
                            backgroundColor: colortoshowb = rightb),
                      );
                      wrong = Colors.blue;
                      wrongt = Colors.blue;
                    } else if (quizList[currentQuizIndex].options[0].id ==
                            quizList[currentQuizIndex].correctOptionId &&
                        colortoshowt != wrongt) {
                      TeXViewDocument(
                        quizList[currentQuizIndex].options[0].option,
                        style:
                            TeXViewStyle(backgroundColor: colortoshow = right),
                      );
                      wrongt = Colors.blue;
                    }
                  }
                  setState(() {
                    canceltimer = true;
                    if (selectedOptionId ==
                        quizList[currentQuizIndex].correctOptionId) {
                      colortoshowb = rightb;
                    } else
                      colortoshowb = wrongb;
                  });
                },
                style: TeXViewStyle(
                    height: 30,
                    margin: TeXViewMargin.all(10),
                    textAlign: TeXViewTextAlign.center,
                    borderRadius: TeXViewBorderRadius.all(10),
                    border: TeXViewBorder.all(
                        TeXViewBorderDecoration(borderWidth: 3)),
                    contentColor: Colors.white,
                    backgroundColor: colortoshowb,
                    fontStyle:
                        TeXViewFontStyle(fontWeight: TeXViewFontWeight.bold),
                    padding: TeXViewPadding.all(10)),
              ),
              TeXViewInkWell(
                child: TeXViewDocument(
                    quizList[currentQuizIndex].options[2].option),
                id: 'id_3',
                onTap: (id) {
                  this.selectedOptionId = id;
                  if (selectedOptionId != null) {
                    if (quizList[currentQuizIndex].options[2].id ==
                            quizList[currentQuizIndex].correctOptionId &&
                        colortoshow != wrong) {
                      TeXViewDocument(
                        quizList[currentQuizIndex].options[2].option,
                        style: TeXViewStyle(
                            backgroundColor: colortoshowt = rightt),
                      );
                      wrong = Colors.blue;
                      wrongb = Colors.blue;
                    } else if (quizList[currentQuizIndex].options[1].id ==
                        quizList[currentQuizIndex].correctOptionId) {
                      TeXViewDocument(
                        quizList[currentQuizIndex].options[1].option,
                        style: TeXViewStyle(
                            backgroundColor: colortoshowb = rightb),
                      );
                      wrong = Colors.blue;
                    } else if (quizList[currentQuizIndex].options[0].id ==
                            quizList[currentQuizIndex].correctOptionId &&
                        colortoshowb != wrongb) {
                      TeXViewDocument(
                        quizList[currentQuizIndex].options[0].option,
                        style:
                            TeXViewStyle(backgroundColor: colortoshow = right),
                      );
                      wrongb = Colors.blue;
                    }
                  }
                  setState(() {
                    canceltimer = true;
                    if (selectedOptionId ==
                        quizList[currentQuizIndex].correctOptionId) {
                      colortoshowt = rightt;
                    } else
                      colortoshowt = wrongt;
                  });
                },
                style: TeXViewStyle(
                    height: 30,
                    margin: TeXViewMargin.only(
                        left: 10, top: 10, right: 10, bottom: 1),
                    textAlign: TeXViewTextAlign.center,
                    borderRadius: TeXViewBorderRadius.all(10),
                    border: TeXViewBorder.all(
                        TeXViewBorderDecoration(borderWidth: 3)),
                    contentColor: Colors.white,
                    backgroundColor: colortoshowt,
                    fontStyle:
                        TeXViewFontStyle(fontWeight: TeXViewFontWeight.bold),
                    padding: TeXViewPadding.all(10)),
              ),
            ]),
            style: TeXViewStyle(
              margin: TeXViewMargin.all(5),
              padding: TeXViewPadding.all(5),
              backgroundColor: Colors.white,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: Container(
                  // ignore: deprecated_member_use
                  child: RaisedButton(
                    color: Colors.blue,
                    onPressed: () {
                      setState(() {
                        if (selectedOptionId == null &&
                            currentQuizIndex != quizList.length - 1) {
                          currentQuizIndex++;
                          i = i + 1;
                          canceltimer = false;
                          timer = 60;
                          // starttimer();
                        } else if (selectedOptionId != null &&
                            currentQuizIndex != quizList.length - 1) {
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => FinQuizScreen()),
                          );
                          canceltimer = true;
                        }
                      });
                    },
                    child: Text(
                      "Passer",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  // ignore: deprecated_member_use
                  child: RaisedButton(
                    color: Colors.blue,
                    onPressed: () {
                      setState(() {
                        if (selectedOptionId != null) {
                          if (selectedOptionId ==
                                  quizList[currentQuizIndex].correctOptionId &&
                              currentQuizIndex != quizList.length - 1) {

                            currentQuizIndex++;
                            marks += 1;
                            colortoshow = Colors.blue;
                            colortoshowb = Colors.blue;
                            colortoshowt = Colors.blue;
                            wrong = Colors.red;
                            wrongb = Colors.red;
                            wrongt = Colors.red;
                            canceltimer = false;
                            timer = 60;
                            starttimer();
                          } else if (selectedOptionId !=
                                  quizList[currentQuizIndex].correctOptionId &&
                              currentQuizIndex != quizList.length - 1) {

                            currentQuizIndex++;
                            colortoshow = Colors.blue;
                            colortoshowb = Colors.blue;
                            colortoshowt = Colors.blue;
                            wrong = Colors.red;
                            wrongb = Colors.red;
                            wrongt = Colors.red;
                            canceltimer = false;
                            timer = 60;
                            starttimer();
                          } else
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => FinQuizScreen()),
                            );
                        } else
                          isReset = false;
                      });
                    },
                    child: Row(
                      children: [
                        SizedBox(
                          width: 40,
                        ),
                        Text(
                          "Suivant",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.right,
                        ),
                        Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
  // void colorCorrectAnswer (String correctOptionId) {
  //TeXViewDocument(
  // quizList[currentQuizIndex].correctOptionId,
//  style: TeXViewStyle(backgroundColor: Colors.green),
  // );
//}
}

class FinQuizScreen extends StatelessWidget {
  FinQuizScreen({Key ? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var score = _FonctionState.marks;
    var sauts = _FonctionState.i;
    void reset() {
      _FonctionState.marks = 0;
      _FonctionState.i = 0;
    }

    return WillPopScope(
        onWillPop: () async => false,
        child: Scaffold(
            appBar: AppBar(
              title: Text(
                "Quiz : Calcul dans IR",
                textAlign: TextAlign.center,
              ),
              backgroundColor: Colors.blue,
              automaticallyImplyLeading: false,
              centerTitle: true,
              actions: <Widget>[
                IconButton(
                  icon: Icon(Icons.close),
                  onPressed: () => SystemNavigator.pop(),
                ),
              ],
            ),
            body: Center(
                child: Column(
              children: [
                Container(
                  width: 300.00,
                  margin: const EdgeInsets.all(15.0),
                  padding: const EdgeInsets.all(3.0),
                  child: Text(
                    "Résultat",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 35.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.red),
                  ),
                ),
                Container(
                  width: 300.00,
                  margin: const EdgeInsets.all(15.0),
                  padding: const EdgeInsets.all(3.0),
                  child: Text(
                    "Votre score ",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 35.0,
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  width: 300.00,
                  margin: const EdgeInsets.all(10.0),
                  padding: const EdgeInsets.all(3.0),
                  child: Text(
                    "$score/15 ",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 30.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  width: 300.00,
                  margin: const EdgeInsets.all(10.0),
                  padding: const EdgeInsets.all(3.0),
                  child: Text(
                    "Vous avez sauté  $sauts question(s) ",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20.0,
                      color: Colors.black,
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
                      reset();
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => Fonction()));
                    },
                    child: Text(
                      "Recommencer ",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 25.0),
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
                      reset();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => ListeChapitres()),
                      );
                    },
                    child: Text(
                      "Chapitres ",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 25.0),
                    ),
                  ),
                ),
              ],
            ))));
  }
}

class CustomShapeBorder extends ContinuousRectangleBorder {
  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    final double innerCircleRadius = 80.0;
    Path path = Path();
    path.lineTo(0, rect.height);
    path.quadraticBezierTo(rect.width / 2 - (innerCircleRadius / 2) - 20,
        rect.height + 10, rect.width / 2 - 50, rect.height + 30);
    path.cubicTo(
        rect.width / 2 - 30,
        rect.height + innerCircleRadius - 20,
        rect.width / 2 + 30,
        rect.height + innerCircleRadius - 20,
        rect.width / 2 + 50,
        rect.height + 20);
    path.quadraticBezierTo(rect.width / 2 + (innerCircleRadius / 2) + 20,
        rect.height, rect.width, rect.height);
    path.lineTo(rect.width, 0.0);
    path.close();

    return path;
  }
}
