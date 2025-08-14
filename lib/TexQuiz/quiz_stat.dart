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

class Statistique extends StatefulWidget {
  final TeXViewRenderingEngine renderingEngine;

  Statistique({this.renderingEngine = const TeXViewRenderingEngine.katex()});

  @override
  _StatistiqueState createState() => _StatistiqueState();
}

class _StatistiqueState extends State<Statistique> {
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
      r"""<h5>Dans une classe de 30 élèves, la moyenne des 20 filles
est 11.5 et la moyenne des 10 garçons est 8.5. Donner la moyenne de classe. </h5>""",
      options: [
        QuizOption("id_1", r"""   <h4>   \(11\) </h4>"""),
        // <div style="width: 30px; height: 30px; border-radius: 30%;  border:1px solid blue; line-height: 30px;text-align: center; color:#0000FF; background-color:white;"><span>A</span> </div>
        QuizOption(
          "id_2",
          r""" <h4>   \(10\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>   \(10,5\)  </h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement:
      r"""<h5>Si on ajoute à toutes les valeurs d’une série statistique le même nombre b, alors </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> on augmente sa moyenne  par b </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> on multiplie sa moyenne  par b</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> sa moyenne  ne change pas </h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement:
      r"""<h5>Soit la série statistique :<br><br> \(7 ; 7 ; 8 ; 9 ; 10 ; 11 ; 11 ; 14 ; 16 ; 16\)</h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> la médiane  est \(10.5\)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>la médiane  est \(10\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>la médiane  est \(11\)</h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement: r"""<h4>Si les valeurs d’une série statistique sont multipliées  par un même nombre \(a\), alors </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  sa moyenne est divisée  par \(a\). </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> sa moyenne est multipliée  par \(a\). </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  sa moyenne est augmentée  par \(a\). </h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
      r"""<h5>   Si on ajoute à toutes les valeurs d’une série statistique le même nombre \(b\), alors </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> l’écart-type reste inchangé</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>l’écart-type est multiplié par \(b\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>l’écart-type augmente de \(b\)</h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement:
      r"""<h5> Soit \(\overline{x}\) la moyenne et  \(\sigma \) l' écart-type<br>L'intervalle\([\overline{x}−2\sigma , \overline{x}+2\sigma ] \)  contient </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> peu de valeur </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>  presque toutes les   valeurs</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  la moitié des valeurs</h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
      r""" <h4> Dans la série <br><br> \(4; 1; 3; 3; 7; 2; 1; 5; 1; 11 \) </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> le mode est 1</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>le mode est 11</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>le mode est 3</h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement: r"""<h4> Lorsque deux séries ont approximativement la même moyenne, </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>on compare leurs variances</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> on compare leurs étendues</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>on compare leurs écart types</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement:
      r"""<h4>L'écart-type est égal à  zéro si toutes les valeurs de la série  </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> sont nulles </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> sont les mêmes</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> sont deux à deux opposées</h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement: r""" <h5> Soit la série  ordonnée :<br>  6, 7, 15, 36, 39, 41, 41, 43, 43, 47, 49 </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> \(Q_3=43\)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>\(Q_3=41\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>   \(Q_3=15\)</h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement: r""" <h5>  L'écart-type sert à mesurer la dispersion d'un ensemble de valeurs autour de leur moyenne.  </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  Faux </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> Vrai </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> Ni faux ni vrai </h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
      r""" <h5> Dans une série s'il y a autant de valeurs inférieures à \(m\) que de valeurs supérieures</h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  alors \(m\) est la moyenne  </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>alors \(m\) est la médiane </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> alors \(m\)  est le mode </h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
      r""" <h5>  La moyenne d'une série statistique est un paramètre  </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>   de dispersion </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>  de position </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  de position et de dispersion</h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
      r""" <h4> L'intervalle interquartile contient au moins</h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>   50\(\% \)  des données</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>     75\(\% \)  des données</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>   25\(\% \)  des données </h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement: r""" <h4>  Quel est l'intrus?<br><br> Médiane, Variance, Ecart-type, Ètendue. </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> Médiane</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>  Ecart-type</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> Ètendue</h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        shape: CustomShapeBorder(),
        title: Text("Statistique"),
        automaticallyImplyLeading:false,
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
    var score = _StatistiqueState.marks;
    var sauts = _StatistiqueState.i ;
    void Reset() {
      _StatistiqueState.marks = 0;
      _StatistiqueState.i = 0;
    }

    return WillPopScope(
        onWillPop: () async => false,
        child: Scaffold(
            appBar: AppBar(
              title: Text(
                "Quiz : Statistique",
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
                          Reset();
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) => Statistique()));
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
                          Reset();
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
  Path getOuterPath(Rect rect, {TextDirection ?textDirection}) {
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
