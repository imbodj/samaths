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

class Systeme extends StatefulWidget {
  final TeXViewRenderingEngine renderingEngine;

  Systeme({this.renderingEngine = const TeXViewRenderingEngine.katex()});

  @override
  _SystemeState createState() => _SystemeState();
}

class _SystemeState extends State<Systeme> {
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
          r"""<h4> Soit l’équation à deux inconnues:<br> \(2x+3y=5\). 
Lequel des couples suivants est-il  solution ?    </h4>""",
      options: [
        QuizOption(
            "id_1", r"""   <h4>   \((3 \; ,\; -2)\) </h4>"""),
        // <div style="width: 30px; height: 30px; border-radius: 30%;  border:1px solid blue; line-height: 30px;text-align: center; color:#0000FF; background-color:white;"><span>A</span> </div>
        QuizOption(
          "id_2",
          r""" <h4>   \((-2 \; ,\; 3)\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  \((-1 \; ,\; -1)\) </h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
          r"""<h4>Soit le système:<br> \(\small \begin{cases} 2x-y=4 \\x+6y=-11 \end{cases}\)<br>
Quel est le couple solution? </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  \((3 \; ,\; 2)\)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>  \((1 \; ,\; -2)\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  \((3 \; ,\; 4)\)</h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:r"""<h4>Le système: <br>\(\begin{cases} x+y=2 \\2x+3y=4\\ 4x-y=8\end{cases}\)</h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> a une infinité de solutions</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>n'a aucune  solution</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> a pour  solution   \((2 \; ,\; 0)\)</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement: r"""<h4>Le système:<br> \(\begin{cases} 4x+6y=1 \\2x+3y=4\end{cases}\) </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>   a une infinité de solutions</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>  n'a aucune  solution </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>   a pour  solution   \((0 \; ,\; 1/6)\)</h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
          r"""<h4>  Le système:<br> \(\begin{cases} -3x+3y=2 \\mx+4y=4\end{cases}\) a une seule solution lorsque </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> \(m\neq -4\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>\(m\neq 4\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>\(m=4\) </h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement:
          r"""<h4>  Le système:<br>\(\begin{cases} 6x+3y=k \\4x+2y=10\end{cases}\) <br>a une infinité de solutions lorsque </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  \(k=10\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>  \(k=3\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> \(k=15\)</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement:
          r""" <h4> Lequel  des couples suivants  est-il  une  solution de l'inéquation <br><br>\(5x +2y+8\leq 0\) ? </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>\((-1\; ,\;-1)\)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>\((0\; ,\;0)\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>\((-2\;  ,\; 1)\)</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement:
          r"""<h4>Soit le système:<br> \(\begin{cases} 2x-y\leq 4 \\x+6y-1<0 \end{cases}\)<br>
Quel couple est-il  solution? </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>\((0\; ,\; 0)\)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> \((1\; , \;0)\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>\((-3\; , \; 4)\)</h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement:
          r"""<h4> Combien de solution(s) peut avoir un système de deux équations  du premier degré à deux inconnues ?</h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  une seule solution </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> aucune ou une infinité ou une seule</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>une infinité de solutions</h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
          r""" <h4> Une équation à deux inconnues admet </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>une unique solution.</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> deux solutions distinctes. </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  une infinité de solutions.</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement:
      r"""<h4> Soit le système <br> \(\begin{cases} ax+by=c\\a'x+b'y=c'\end{cases}\) <br> Son déterminant  est égal :</h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> \(a'b-ab'\)  </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> \(ab'-a'b\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>\(ab'+a'b\)</h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
          r""" <h4> Le système <br> \(\small \begin{cases} kx+y=1\\x+ky=1\end{cases}\) <br> admet une unique  solution si  et seulement si</h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>   \( k\neq -1 \) et \( k\neq  1 \) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>  \( k\neq -1 \) ou \( k\neq  1 \) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>    \( k= -1 \) ou \( k= 1 \)  </h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement:
          r""" <h4>  Si le déterminant d'un système (S) de deux équations du premier degré à deux inconnues est nul alors </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>   (S) n'a pas de solution  </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>  (S)  a une infinité de solutions </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> (S) n'a pas de solution ou   a une infinité de solutions </h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement:
          r""" <h4> Laquelle des méthodes suivantes est-elle adéquate pour résoudre un système d'inéquations du premier degré à deux inconnues ?</h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  Méthode de substitution </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> Méthode  graphique</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  Méthode de Cramer</h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement: r""" <h4>L'ensemble solutions du système <br> \(\small \begin{cases} x+y=1\\x-y=-1\end{cases}\) <br> est représenté par </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  une droite</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> un point </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> un plan </h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        shape: CustomShapeBorder(),
        title: Text("Systèmes"),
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
                  height: 135,
                  margin: TeXViewMargin.only(
                      left: 10, top: 30, right: 10, bottom: 10),
                  padding: TeXViewPadding.only(
                      left: 10, top: 30, right: 10, bottom: 10),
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
                        if (
                            currentQuizIndex != quizList.length - 1) {
                          currentQuizIndex++;
                          i = i + 1;
                          canceltimer = false;
                          timer = 60;
                          // starttimer();
                        } else if (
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
  FinQuizScreen({Key ?key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var score = _SystemeState.marks;
    var sauts = _SystemeState.i;
    void reset() {
      _SystemeState.marks = 0;
      _SystemeState.i = 0;
    }

    return WillPopScope(
        onWillPop: () async => false,
        child: Scaffold(
            appBar: AppBar(
              title: Text(
                "Quiz : Équations et inéquations",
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
                          MaterialPageRoute(builder: (context) => Systeme()));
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
