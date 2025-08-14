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

class Vecteur extends StatefulWidget {
  final TeXViewRenderingEngine renderingEngine;

  Vecteur({this.renderingEngine = const TeXViewRenderingEngine.katex()});

  @override
  _VecteurState createState() => _VecteurState();
}

class _VecteurState extends State<Vecteur> {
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
      r"""<h5>Si ABCD est un parallélogramme alors : </h5>""",
      options: [
        QuizOption("id_1", r"""   <h4>  \(\overrightarrow{AC}=\overrightarrow{AB}+\overrightarrow{CB}\) </h4>"""),
        // <div style="width: 30px; height: 30px; border-radius: 30%;  border:1px solid blue; line-height: 30px;text-align: center; color:#0000FF; background-color:white;"><span>A</span> </div>
        QuizOption(
          "id_2",
          r""" <h4> \(\overrightarrow{AC}=\overrightarrow{AB}+\overrightarrow{AD}\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  \(\overrightarrow{AC}=\overrightarrow{DC}+\overrightarrow{CB}\)  </h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
      r"""<h5>Soit un réel \(k\) et un vecteur \(\overrightarrow{u}\).<br>  L'égalité \(k\overrightarrow{u}=\overrightarrow{0}\)  équivaut à: </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> \(k=0\;\)   et  \(\; \overrightarrow{u}=\overrightarrow{0}\)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>\(k=0\; \)   ou  \(\; \overrightarrow{u}=\overrightarrow{0}\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>\(k=0\) </h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
      r"""<h5> Si ABCD est un parallélogramme alors :</h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> \(\overrightarrow{AC}=\overrightarrow{DC}+\overrightarrow{BC}\)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>\(\overrightarrow{AC}=\overrightarrow{BA}+\overrightarrow{DA}\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>\(\overrightarrow{AC}=\overrightarrow{DB}+\overrightarrow{DC}\)</h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement: r"""<h4>\(G\)  est le barycentre de \((A , 3)\) et \((B , 2m)\) si et seulemment si</h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  \(m\neq 0\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> \(m\neq -3\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> \(m\neq -3/2\) </h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement:
      r"""<h5>   \(ABC\) est  un triangle.<br>\(I\)  milieu de \([AB]\) et \(J\) celui de \([AC]\) alors on a: </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> \(\overrightarrow{BC}=\dfrac{1}{2}\overrightarrow{IJ}\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> \(\overrightarrow{IJ}=2\overrightarrow{BC}\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> \(\overrightarrow{IJ}=\dfrac{1}{2}\overrightarrow{BC}\)</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement:
      r"""<h4>Si  \(\overrightarrow{BG}=\dfrac{1}{3}\overrightarrow{BA}\) alors </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> \(G=\text{bar}\left\{(A, 1); (B, 2)\right\}\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> \(G=\text{bar}\left\{(A, 2); (B, 1)\right\}\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  \(G=\text{bar}\left\{(A, 1); (B, 3)\right\}\)</h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement:
      r""" <h5> Si  \(G=\text{bar}\left\{(A, 3); (B, 5)\right\}\) alors  </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  \(A=\text{bar}\left\{(G, 8); (B, 5)\right\}\)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> \(A=\text{bar}\left\{(G, -8); (B, 5)\right\}\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> \(A=\text{bar}\left\{(G, 1); (B, 3)\right\}\)</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement: r"""<h4> \([AB]\) est un segment.<br> Pour tout point \(M\)  du plan, le vecteur \(3\overrightarrow{MA}-3\overrightarrow{MB}\)</h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> est nul </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>est constant</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>est égal à \(\; \overrightarrow{AB}\)</h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
      r"""<h5>\(I\) est le milieu de \([AB]\) si pour tout pour tout point  \(M\) du plan on a:  </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> \(\overrightarrow{MA}+\overrightarrow{MB}=\overrightarrow{MI}\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>\(\overrightarrow{MA}-\overrightarrow{MB}=2\overrightarrow{MI}\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>\(\overrightarrow{MA}+\overrightarrow{MB}=2\overrightarrow{MI}\)</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement: r""" <h5> \(ABC\) est un triangle.<br>L' ensemble des points \(M\) tel que <br>  \(\lVert 3\overrightarrow{MA}-2 \overrightarrow{MC}\rVert=\lVert 2\overrightarrow{MB}-3\overrightarrow{MC}\rVert\) </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> est un cercle </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>un segment </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>   une droite</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement: r""" <h5>Soit  le  \(I\) milieu de \([AB]\) et \(G=\text{bar}\left\{(A, 1); (B, 2); (C, 3)\right\}\) alors  </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  \(G=\text{bar}\left\{(A, 1); \; (I, 5)\right\}\)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> \(G=\text{bar}\left\{(A, 1);\; (I, 4); \; (C, 1)\right\}\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  \(G=\text{bar}\left\{(A, 1); (I, 2)\right\}\) </h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
      r""" <h5>Soient \(A\), \(B\),   \(C\) et  \(G\) quatre points du plan tels que :<br><br> \(2\overrightarrow{GB}=\overrightarrow{AG}-2\overrightarrow{GC}\) alors:</h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h5>  \(G=\text{bar}\left\{(A, 1); (B, 2); (C, 2)\right\}\)  </h5>""",
        ),
        QuizOption(
          "id_2",
          r""" <h5> \(G=\text{bar}\left\{(A, 1); (B, -2); (C, 2)\right\}\)  </h5>""",
        ),
        QuizOption(
          "id_3",
          r""" <h5> \(G=\text{bar}\left\{(A, -1); (B, 2); (C, 2)\right\}\)  </h5>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement:
      r""" <h4>  Si \(\overrightarrow{AR}=-\overrightarrow{LA}\) alors </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>    \(A\) est le milieu de  \([LR]\).</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>   \(R\) et  \(L\) sont confondus. </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  \(R\) est le milieu de  \([AL]\).</h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
      r""" <h5>\(A\) et \(B\) sont deux points distincts du plan. L'ensemble des points \(C\) tels que  <br>  \(\overrightarrow{AC}+\overrightarrow{CB}=\overrightarrow{AB}\) est </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>   le segment \([AB]\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>la droite \((AB)\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  le plan</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement: r""" <h5>  L'ensemble des points \(M\) du plan  tel que : <br>  \(\lVert 3\overrightarrow{MB}-2 \overrightarrow{MC}\rVert=5\)  </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> est un cercle </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>  est une droite</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> est un point</h4>""",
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
        title: Text("Calcul vectoriel"),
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
  FinQuizScreen({Key ? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var score = _VecteurState.marks;
    var sauts = _VecteurState.i ;
    void reset() {
      _VecteurState.marks = 0;
      _VecteurState.i = 0;
    }

    return WillPopScope(
        onWillPop: () async => false,
        child: Scaffold(
            appBar: AppBar(
              title: Text(
                "Quiz : Calcul vectoriel",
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
                              MaterialPageRoute(builder: (context) => Vecteur()));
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
