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

class Ordre extends StatefulWidget {
  final TeXViewRenderingEngine renderingEngine;

  Ordre({this.renderingEngine = const TeXViewRenderingEngine.katex()});

  @override
  _OrdreState createState() => _OrdreState();
}

class _OrdreState extends State<Ordre> {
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
      r"""<h4> Le nombre décimal \(c\) est une valeur approchée par défaut de \(x\) à \(\epsilon\) près signifie que : </h4>""",
      options: [
        QuizOption("id_1", r"""   <h3>   \(c \leq x\leq c+\epsilon\) </h3>"""),
        // <div style="width: 30px; height: 30px; border-radius: 30%;  border:1px solid blue; line-height: 30px;text-align: center; color:#0000FF; background-color:white;"><span>A</span> </div>
        QuizOption(
          "id_2",
          r""" <h3>   \(c-\epsilon\leq x\leq c\)</h3>""",
        ),
        QuizOption(
          "id_3",
          r""" <h3>   \(c-\epsilon\leq x\leq c +\epsilon\)  </h3>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement:
      r"""<h4>Le système d’inéquations associé à l’intervalle ]a ; b] est:</h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h3> \(x\leq b\; \)  et \(\; x\leq a \) </h3>""",
        ),
        QuizOption(
          "id_2",
          r""" <h3> \(x> a\) \(\;\)  et \(\;\) \(x\leq b\)</h3>""",
        ),
        QuizOption(
          "id_3",
          r""" <h3> \(x\geq a\) \(\;\)  et \(\;\) \(x\leq b\)</h3>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
      r"""<h4>Dans l'écriture \(|a-b|\leq c\), l'incertitude est égale à:</h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h3> \(b\)</h3>""",
        ),
        QuizOption(
          "id_2",
          r""" <h3>\(a\)</h3>""",
        ),
        QuizOption(
          "id_3",
          r""" <h3>\(c\)</h3>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement: r"""<h4> L’écriture scientifique de \(\; 945,45\;\) est  </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>   \(9,4545.10^{2} \)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> \(9,4545.10^{-2} \) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  \(0,94545.10^{3} \)</h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement:
      r"""<h4>   Si \(-8,6 \leq x< -8,5\) alors </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h3> E\((x)=-8,6\) </h3>""",
        ),
        QuizOption(
          "id_2",
          r""" <h3>E\((x)=-8\) </h3>""",
        ),
        QuizOption(
          "id_3",
          r""" <h3>E\((x)=-9\) </h3>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement:
      r"""<h4> L'ordre de grandeur de  \(\; 2534,45.10^{2} \;\) est  égal à: </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  \(3.10^{-1} \)   </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>  \(3.10^{5} \) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  \(2.10^{5} \)</h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
      r""" <h4> Si \(a\leq b\) alors   </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>\(\dfrac{1}{a}\geq\dfrac{1}{b}\)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>On ne peut pas conclure.</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>\(\dfrac{1}{a}\leq\dfrac{1}{b}\)</h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement: r"""<h4>  L'arrondi d'ordre 4 de \(\sqrt{3}=1,732050808...\) </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>\( 1,7320\)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> \( 1,7325\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>\( 1,7321\)</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement:
      r"""<h4> L'expression  \(\left|x+1\right|\leq 2\;\) est équivalente à: </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  \( x\in \left[-1\; \; ,\;\; 1\right]\;\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>  \( x\in \left[-1\; \; ,\;\; 3\right]\;\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>\( x\in \left[-3\; \; ,\;\; 1\right]\;\)</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement: r""" <h4>  \(-0,64\) est une approximation  de \( y\)  à 0,12 près signifie  que </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> \(-0,76\leq y\leq 0,52\)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> \(-0,76\leq y\leq −0,52\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>   \(-0,64\leq y\leq −0,52\)</h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement: r""" <h5>  Si \( 3< x< 12 \) et \( 4< y< 7 \) alors </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  \( -4< x-y< 8 \) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>  \( -1< x-y< 5 \)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  \( 1< x-y< 8\) </h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement:
      r""" <h4>  Si \(0,08\) est l'incertitude relative  associée à la  valeur approchée \(0,5\) de \(x\) alors</h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  \(-0,3\leq x\leq 1,6\)  </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>\(0,2\leq x\leq 1,8\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> \(0,1\leq x\leq 0,9\) </h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement:
      r""" <h4>  L'intervalle  \([a\;,\;b]\) a pour  centre \(-5\) et rayon  \(2\). Donc </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>    \(a=-3\) \(\;\) et \(\;\) \(b=7\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>   \(a=-7\) \(\;\) et \(\;\) \(b=-3\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  \(a=-5\) \(\;\) et \(\;\) \(b=5\)</h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
      r""" <h5>  Si \( 3\leq x\leq 4\) et \( -2< y< -1 \) alors  </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>   \(\; -8< xy< -3 \) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>    \( 3\leq xy\leq 8\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  \(\; -6< xy< -4 \) </h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement: r""" <h4>  Si \(\; -1< x< 1\; \) alors  </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  \(\; -1< -x< 1\; \)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>   \(\; 0<-x< 1\; \)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> \(\; -1< -x< 0\; \)</h4>""",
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
        title: Text("Intervalles et calcul approché"),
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
                        if (selectedOptionId == null &&
                            currentQuizIndex != quizList.length - 1) {
                          currentQuizIndex++;
                          i = i + 1;
                          canceltimer = false;
                          timer = 60;
                          // starttimer();
                        } else if (currentQuizIndex != quizList.length - 1) {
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
    var score = _OrdreState.marks;
    var sauts = _OrdreState.i ;
    void Reset() {
      _OrdreState.marks = 0;
      _OrdreState.i = 0;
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
                          Reset();
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) => Ordre()));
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
  Path getOuterPath(Rect rect, { TextDirection ? textDirection}) {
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
