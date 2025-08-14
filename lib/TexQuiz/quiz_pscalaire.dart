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

class ProduitScalaire extends StatefulWidget {
  final TeXViewRenderingEngine renderingEngine;

  ProduitScalaire({this.renderingEngine = const TeXViewRenderingEngine.katex()});

  @override
  _ProduitScalaireState createState() => _ProduitScalaireState();
}

class _ProduitScalaireState extends State<ProduitScalaire> {
  @override
  void initState() {
    starttimer();
    super.initState();
  }

  @override
  void dispose() {
    marks = 0;
    i = 1;
    super.dispose(); // This will free the memory space allocated to the page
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
          r"""<h4> Si  \(ABC\)  est un triangle rectangle isocèle en  \(A\) tel que  \(BC=\sqrt{8}\)  alors </h4>""",
      options: [
        QuizOption("id_1", r"""   <h4>  \( \overrightarrow{BC}.\overrightarrow{BA}=8\) </h4>"""),
        // <div style="width: 30px; height: 30px; border-radius: 30%;  border:1px solid blue; line-height: 30px;text-align: center; color:#0000FF; background-color:white;"><span>A</span> </div>
        QuizOption(
          "id_2",
          r""" <h4>   \( \overrightarrow{BC}.\overrightarrow{BA}=4\)  </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>   \( \overrightarrow{BC}.\overrightarrow{BA}=16\)  </h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
          r"""<h5> Le plan est muni d’un repère orthonormal. Soit  \(A (2 ; 3)\) et  \(B (−5; 4)\). Lequel des vecteurs  est un vecteur normal de la droite \((AB)\)?</h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> \(\overrightarrow{n}(-7, \;1)\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4> \(\overrightarrow{n}(-1,\; 7)\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> \(\overrightarrow{n}(1,\; 7)\)</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement:
          r"""<h4>Soit \(ABC\) un triangle équilatéral de côté \(a\). On a: </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> \(\overrightarrow{BC}.\overrightarrow{BA}=a^2\)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h3>\(\overrightarrow{BC}.\overrightarrow{BA}=\frac{a^2}{2}\)</h3>""",
        ),
        QuizOption(
          "id_3",
          r""" <h3>\(\overrightarrow{BC}.\overrightarrow{BA}=\dfrac{a}{2}\)</h3>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement: r"""<h5> On considère dans un repère la droite \(ax+by+c=0\). Lequel  des vecteurs est-il un vecteur normal ?</h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  \(\overrightarrow{n}(a, \;b)\)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>  \(\overrightarrow{n}(-a,\; b)\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  \(\overrightarrow{n}(-b, \; a)\)</h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement:
          r"""<h5> L'ensemble des points  \(M(x, y)\) tels que: <br> \(x^2+y^2+x+y+\frac{1}{2}=0\) </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h3> est un cercle</h3>""",
        ),
        QuizOption(
          "id_2",
          r""" <h3> est un point</h3>""",
        ),
        QuizOption(
          "id_3",
          r""" <h3> est l'ensemble vide</h3>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
          r"""<h4>  Si deux vecteurs \(\overrightarrow{u}\) et \(\overrightarrow{v}\) sont orthogonaux  alors </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>    \((\overrightarrow{u}-\overrightarrow{v})^2<\lVert\overrightarrow{u}\rVert^2 +\lVert\overrightarrow{v}\rVert^2\)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>  \((\overrightarrow{u}-\overrightarrow{v})^2=\lVert\overrightarrow{u}\rVert^2 -\lVert\overrightarrow{v}\rVert^2\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4> \((\overrightarrow{u}-\overrightarrow{v})^2=\lVert\overrightarrow{u}\rVert^2 +\lVert\overrightarrow{v}\rVert^2\)</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement:
          r""" <h4> Si  \(ABC\)  est un triangle rectangle isocèle en  \(A\) tel que  \(BC=2\)  alors  </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>\( \overrightarrow{BC}.\overrightarrow{BA}=2\)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>\( \overrightarrow{BC}.\overrightarrow{BA}=4\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>\( \overrightarrow{BC}.\overrightarrow{BA}=\sqrt{2}\)</h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement: r"""<h5> Le plan est muni d’un repère orthonormal. Soit  \(A (1 ; 2)\) et  \(B (3; 4)\). Lequel des vecteurs  est-il un vecteur directeur de la médiatrice de  \([AB]\)?</h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>\(\overrightarrow{n}(-2,\; 2)\)</h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>\(\overrightarrow{n}(-2,\; -2)\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>\(\overrightarrow{n}(2,\; 2)\)</h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement:
          r"""<h4> Soit \(ABC\) un triangle équilatéral de côté \(4\). On a:</h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4> \(\overrightarrow{BC}.\overrightarrow{BA}=8\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>  \(\overrightarrow{BC}.\overrightarrow{BA}=16\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>\(\overrightarrow{BC}.\overrightarrow{BA}=4\)</h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement: r""" <h4> Si \(\lVert \overrightarrow{u}\rVert=6\); \(\lVert \overrightarrow{v}\rVert=4\) et \( \overrightarrow{u}.\overrightarrow{v}=24\) alors </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  \(\cos(\overrightarrow{u}; \; \overrightarrow{v})=\dfrac{1}{4}\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>  \(\cos(\overrightarrow{u}; \; \overrightarrow{v})=\dfrac{1}{2}\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  \(\cos(\overrightarrow{u}; \; \overrightarrow{v})=2\)</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement: r""" <h4> Si les points  \(A\), \(B\) et \(C\) sont alignés alors </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  \( \overrightarrow{AB}.\overrightarrow{AC}=\pm AB\times AC\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>  \( \overrightarrow{AB}.\overrightarrow{AC}=-AB\times AC\)</h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>   \( \overrightarrow{AB}.\overrightarrow{AC}=AB\times AC\) </h4>""",
        ),
      ],
      correctOptionId: "id_1",
    ),
    TexQuiz(
      statement:
          r""" <h5> Soit les points  \(A\), \(B\),\(C\) et \(D\) tel que \( \overrightarrow{AB}.\overrightarrow{AC}=5\)  et \( \overrightarrow{AB}.\overrightarrow{AD}=7\) alors </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  \( \overrightarrow{AB}.\overrightarrow{CD}=1\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>   \( \overrightarrow{AB}.\overrightarrow{CD}=2\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>    \( \overrightarrow{AB}.\overrightarrow{CD}=3\) </h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement:
          r""" <h4>  \(ABC\) est un triangle tel que  \(AB=5\), \(AC=6\) et \(\widehat{BAC}=\dfrac{\pi}{4}\), alors  </h4>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>    \( \overrightarrow{AB}.\overrightarrow{AC}=15\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>    \( \overrightarrow{AB}.\overrightarrow{AC}=15\sqrt{3}\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  \( \overrightarrow{AB}.\overrightarrow{AC}=15\sqrt{2}\)</h4>""",
        ),
      ],
      correctOptionId: "id_3",
    ),
    TexQuiz(
      statement:
          r""" <h5> Dans le plan rapporté à un repère orthonormé, les vecteurs \( \overrightarrow{u}(m+1, -1)\) et \( \overrightarrow{v}(m, 2)\) sont orthogonaux si</h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>    \(m=-2\) </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h4>    \(m=-2\; \) ou   \(\; m=1\) </h4>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>    \(m=1\)</h4>""",
        ),
      ],
      correctOptionId: "id_2",
    ),
    TexQuiz(
      statement: r""" <h5> On considère les points \( A\left(1; 2\right)\), \( B\left(0;3\right)\), \(  C\left(-2;1\right)\) et \( D\left(4;-5\right)\). </h5>""",
      options: [
        QuizOption(
          "id_1",
          r""" <h4>  \((AB)\)  et \((CD)\) sont parallèles </h4>""",
        ),
        QuizOption(
          "id_2",
          r""" <h5>    \((AB)\)  et \((CD)\) sont perpendiculaires</h5>""",
        ),
        QuizOption(
          "id_3",
          r""" <h4>  \((AB)\)  et \((CD)\) sont sécantes</h4>""",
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
        title: Text("Produit scalaire"),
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
    var score = _ProduitScalaireState.marks;
    var sauts = _ProduitScalaireState.i;
    void Reset() {
      _ProduitScalaireState.marks = 0;
      _ProduitScalaireState.i = 0;
    }

    return WillPopScope(
        onWillPop: () async => false,
        child: Scaffold(
            appBar: AppBar(
              title: Text(
                "Quiz : Produit scalaire",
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
                          MaterialPageRoute(builder: (context) => ProduitScalaire()));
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
